#!/usr/bin/env python3
"""Parse the June / July / August 2026 hostel Excel ledgers into seed JSON."""

from __future__ import annotations

import json
import re
from collections import defaultdict
from copy import deepcopy
from pathlib import Path

import openpyxl

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "assets" / "seed" / "hostel_ledger.json"

FILES = [
    (ROOT / "Updated June 2026.xlsx", "2026-06-01"),
    (ROOT / "1 July 2026.xlsx", "2026-07-01"),
    (ROOT / "1 August 2026.xlsx", "2026-08-01"),
]

DEFAULT_RENT = 12000.0
DEFAULT_FOOD = 5000.0
LATEST_MONTH = "2026-08-01"


def _cell(v):
    if v is None:
        return None
    if isinstance(v, str):
        v = v.strip()
        return v or None
    return v


def _is_number(v):
    return isinstance(v, (int, float)) and not isinstance(v, bool)


def _money(v):
    if v is None:
        return None
    if isinstance(v, str):
        v = v.strip().replace(",", "")
        if not v or v.upper() == "F":
            return None
        try:
            return float(v)
        except ValueError:
            return None
    if _is_number(v):
        return float(v)
    return None


def _norm_name(name: str) -> str:
    s = re.sub(r"[.]+", " ", name)
    s = re.sub(r"\s+", " ", s).strip().lower()
    return s


def _display_name(name: str) -> str:
    return re.sub(r"\s+", " ", name.strip())


def _phone(v):
    if v is None:
        return None
    if _is_number(v):
        digits = str(int(v))
    else:
        digits = re.sub(r"\D", "", str(v))
    if not digits or digits == "0":
        return None
    if len(digits) == 10 and digits.startswith("3"):
        return "0" + digits
    if len(digits) == 11 and digits.startswith("03"):
        return digits
    if len(digits) == 11 and digits.startswith("3"):
        return "0" + digits
    if not digits.startswith("0"):
        return "0" + digits
    return digits


def _cnic(v):
    if v is None:
        return None
    s = str(v).strip()
    if not s or s.lower() == "none":
        return None
    return s


def _hall_number(raw: str):
    m = re.match(
        r"^(?:h\.?\s*a\.?\s*r\.?|h\.?\s*b\.?\s*r\.?|hbr|h\.?\s*r\.?)\s*(\d+)$",
        raw,
        re.I,
    )
    if m:
        return int(m.group(1))
    return None


def _floor(room_no: str) -> str:
    if room_no.startswith("G"):
        return "Ground"
    if room_no.startswith("F"):
        return "First Floor"
    if room_no.startswith("C"):
        return "Center"
    if room_no.startswith("H.A"):
        return "Hall A"
    if room_no.startswith("H.B"):
        return "Hall B"
    return "Other"


def _canonical_room(raw, hall_b: bool) -> str | None:
    if not raw:
        return None
    s = str(raw).strip().upper().replace(" ", "")
    s = s.replace("\\\\", "")
    if s in {"F", "R"}:
        return None

    if re.fullmatch(r"[GFC]\d+", s):
        return s

    compact = s.replace(".", "")
    n = _hall_number(compact)
    if n is not None:
        prefix = "H.B." if hall_b or compact_is_hall_b(s) else "H.A."
        return f"{prefix}{n}"
    return s


def compact_is_hall_b(s: str) -> bool:
    compact = s.replace(".", "")
    return bool(re.match(r"^HB", compact))


def room_sort(r: str):
    m = re.match(r"^([GFC]|H\.[AB]\.)(\d+)$", r or "")
    if not m:
        return (9, r or "", 0)
    prefix = m.group(1)
    order = {"G": 0, "F": 1, "C": 2, "H.A.": 3, "H.B.": 4}
    return (order.get(prefix, 8), prefix, int(m.group(2)))


def _is_hall_b_marker(v) -> bool:
    if not isinstance(v, str):
        return False
    return "HALL" in v.upper() and "B" in v.upper()


def parse_workbook(path: Path, month: str):
    wb = openpyxl.load_workbook(path, data_only=True)
    ws = wb["Sheet1"]

    comments = {}
    for row in ws.iter_rows(min_row=1, max_row=ws.max_row, max_col=20):
        for cell in row:
            if cell.comment and cell.comment.text:
                text = cell.comment.text.strip()
                text = re.sub(r"^Author:.*\n?", "", text).strip()
                if text:
                    comments[cell.row] = text

    occupancy_rows = []
    leftover_rows = []
    slot_counts = defaultdict(int)

    hall_b = False
    highest_hall_seen = 0
    last_room = None
    last_room_row = 0

    for r in range(8, 508):
        room_raw = _cell(ws.cell(r, 1).value)
        name = _cell(ws.cell(r, 2).value)
        father = _cell(ws.cell(r, 3).value)
        cnic = _cnic(ws.cell(r, 4).value)
        phone = _phone(ws.cell(r, 5).value)
        address = _cell(ws.cell(r, 7).value)
        rent = _money(ws.cell(r, 9).value)
        food = _money(ws.cell(r, 10).value)
        others = _money(ws.cell(r, 11).value)
        total = _money(ws.cell(r, 12).value)
        received = _money(ws.cell(r, 13).value)
        remaining = _money(ws.cell(r, 14).value)

        if _is_hall_b_marker(father):
            hall_b = True
            father = None

        if name and isinstance(name, str) and name.lower() in {"name", "name "}:
            continue

        hall_n = None
        if room_raw:
            hall_n = _hall_number(
                str(room_raw).strip().upper().replace(" ", "").replace(".", "")
            )
        if hall_n is not None:
            # Second H.R.1 after Hall A has already listed rooms 5/6 is Hall B.
            if hall_n == 1 and highest_hall_seen >= 5:
                hall_b = True
            highest_hall_seen = max(highest_hall_seen, hall_n)

        room = _canonical_room(room_raw, hall_b)
        in_leftover_zone = hall_b and r >= 350 and (
            not room or not str(room).startswith("H.")
        )

        if room and not in_leftover_zone:
            last_room = room
            last_room_row = r
            slot_counts[room] += 1
        elif name and last_room and not in_leftover_zone and (r - last_room_row) <= 2:
            # Continuation row that omitted the room number.
            room = last_room
            last_room_row = r

        if not name:
            continue
        if not isinstance(name, str):
            name = str(name)

        received = received or 0.0
        if total is None:
            base = (rent or 0) + (food or 0) + (others or 0)
            total = base if base else None
        if total is None:
            continue

        if remaining is None:
            remaining = max(total - received, 0.0)

        rent_v = rent if rent is not None else (DEFAULT_RENT if total >= DEFAULT_RENT else 0.0)
        food_v = food if food is not None else (DEFAULT_FOOD if total >= DEFAULT_RENT + DEFAULT_FOOD else 0.0)
        others_v = others if others is not None else 0.0

        # Fold unexplained difference into others / discount so sheet total is preserved.
        composed = rent_v + food_v + others_v
        discount = 0.0
        if total > composed:
            others_v += total - composed
        elif total < composed:
            discount = composed - total

        record = {
            "month": month,
            "row": r,
            "roomNo": room,
            "name": _display_name(name),
            "norm": _norm_name(name),
            "fatherName": father,
            "cnic": cnic,
            "contact": phone,
            "address": address,
            "rent": rent_v,
            "food": food_v,
            "others": others_v,
            "discount": discount,
            "totalBill": total,
            "received": received,
            "remaining": max(remaining, 0.0),
            "remarks": comments.get(r),
            "leftover": bool(in_leftover_zone),
        }

        if record["leftover"]:
            leftover_rows.append(record)
        else:
            occupancy_rows.append(record)

    return occupancy_rows, leftover_rows, dict(slot_counts)


def can_merge(a, b) -> bool:
    """True if two occupancy records (different months) are the same person."""
    if a["month"] == b["month"]:
        return False
    if a["norm"] != b["norm"]:
        return False
    if a["contact"] and b["contact"] and a["contact"] == b["contact"]:
        return True
    if a["roomNo"] and b["roomNo"] and a["roomNo"] == b["roomNo"]:
        return True
    return False


def build_students(all_occupancy, leftovers):
    # Group occupancy by month, then match across months.
    by_month = defaultdict(list)
    for rec in all_occupancy:
        by_month[rec["month"]].append(rec)

    people = []  # each: {records: [], leftover_bills: []}

    months = sorted(by_month.keys())
    # Start with earliest month as new people.
    for rec in by_month[months[0]]:
        people.append({"records": [rec], "leftover_bills": []})

    for month in months[1:]:
        used_people = set()
        for rec in by_month[month]:
            match_idx = None
            # Prefer phone match, then room+name, then unique-name among unused.
            phone_hits = []
            room_hits = []
            name_hits = []
            for i, person in enumerate(people):
                if i in used_people:
                    continue
                last = person["records"][-1]
                if rec["norm"] != last["norm"] and rec["norm"] != _norm_name(person["records"][0]["name"]):
                    # allow matching any prior record of this person
                    if not any(rec["norm"] == r["norm"] for r in person["records"]):
                        continue
                same_name = any(rec["norm"] == r["norm"] for r in person["records"])
                if not same_name:
                    continue
                contacts = {r["contact"] for r in person["records"] if r["contact"]}
                rooms = {r["roomNo"] for r in person["records"] if r["roomNo"]}
                if rec["contact"] and rec["contact"] in contacts:
                    phone_hits.append(i)
                elif rec["roomNo"] and rec["roomNo"] in rooms:
                    room_hits.append(i)
                else:
                    name_hits.append(i)

            if len(phone_hits) == 1:
                match_idx = phone_hits[0]
            elif len(room_hits) == 1:
                match_idx = room_hits[0]
            elif len(name_hits) == 1 and not phone_hits and not room_hits:
                # Only merge by name if that name isn't duplicated this month
                # among unmatched records with no room/phone distinction.
                same_month_name = sum(1 for x in by_month[month] if x["norm"] == rec["norm"])
                existing_name = 0
                for i in name_hits:
                    if any(r["norm"] == rec["norm"] for r in people[i]["records"]):
                        existing_name += 1
                if same_month_name == 1 and existing_name == 1:
                    match_idx = name_hits[0]

            if match_idx is not None:
                people[match_idx]["records"].append(rec)
                used_people.add(match_idx)
            else:
                people.append({"records": [rec], "leftover_bills": []})

    # Attach leftover bills: match by name(+phone) to an existing person.
    unmatched_leftovers = []
    for rec in leftovers:
        hits = []
        for i, person in enumerate(people):
            if not any(r["norm"] == rec["norm"] for r in person["records"]):
                continue
            contacts = {r["contact"] for r in person["records"] if r["contact"]}
            if rec["contact"] and contacts and rec["contact"] not in contacts:
                continue
            hits.append(i)
        if len(hits) == 1:
            people[hits[0]]["leftover_bills"].append(rec)
        elif rec["roomNo"]:
            room_hits = [
                i
                for i in hits
                if any(r["roomNo"] == rec["roomNo"] for r in people[i]["records"])
            ]
            if len(room_hits) == 1:
                people[room_hits[0]]["leftover_bills"].append(rec)
            else:
                unmatched_leftovers.append(rec)
        else:
            unmatched_leftovers.append(rec)

    # Unmatched leftovers become their own (usually left) students.
    for rec in unmatched_leftovers:
        people.append({"records": [rec], "leftover_bills": []})

    return people


def person_profile(person, idx: int, slot_counts):
    recs = sorted(person["records"] + person["leftover_bills"], key=lambda r: r["month"])
    occupancy = [r for r in recs if not r.get("leftover")]
    latest_occ = occupancy[-1] if occupancy else recs[-1]
    first = occupancy[0] if occupancy else recs[0]
    months = {r["month"] for r in occupancy}
    in_august = LATEST_MONTH in months and not latest_occ.get("leftover")

    # If August occupancy exists, active; leftover-only August means they left.
    august_occ = [r for r in occupancy if r["month"] == LATEST_MONTH]
    status = "active" if august_occ else "left"

    latest_for_fees = august_occ[-1] if august_occ else latest_occ

    # Prefer the richest profile fields from any record.
    father = next((r["fatherName"] for r in recs if r.get("fatherName")), None)
    cnic = next((r["cnic"] for r in recs if r.get("cnic")), None)
    contact = next((r["contact"] for r in recs if r.get("contact")), None)
    address = next((r["address"] for r in recs if r.get("address")), None)

    room = latest_for_fees.get("roomNo")
    joining = first["month"]
    leaving = None if status == "active" else latest_for_fees["month"][:8] + "28"

    rent = latest_for_fees["rent"] or DEFAULT_RENT
    food = latest_for_fees["food"] or DEFAULT_FOOD

    notes_parts = []
    for r in recs:
        if r.get("remarks"):
            notes_parts.append(f"{r['month'][:7]}: {r['remarks']}")

    return {
        "studentId": f"STU-{idx:04d}",
        "name": latest_for_fees["name"],
        "fatherName": father,
        "cnic": cnic,
        "contact": contact,
        "address": address,
        "roomNo": room,
        "status": status,
        "monthlyRent": rent,
        "foodFee": food,
        "joiningDate": joining,
        "leavingDate": leaving if status == "left" else None,
        "notes": "; ".join(notes_parts) if notes_parts else None,
        "_recs": recs,
        "_occupancy": occupancy,
    }


def assign_beds_and_rooms(profiles, slot_max):
    month_occ = defaultdict(lambda: defaultdict(list))
    for p in profiles:
        for rec in p["_occupancy"]:
            room = rec.get("roomNo")
            if room:
                month_occ[rec["month"]][room].append((rec["row"], p))

    rooms_meta = {}
    for room, n in slot_max.items():
        rooms_meta[room] = {
            "roomNo": room,
            "floorSection": _floor(room),
            "totalBeds": max(int(n), 2),
        }

    for month_rooms in month_occ.values():
        for room, items in month_rooms.items():
            if room not in rooms_meta:
                rooms_meta[room] = {
                    "roomNo": room,
                    "floorSection": _floor(room),
                    "totalBeds": 2,
                }
            rooms_meta[room]["totalBeds"] = max(
                rooms_meta[room]["totalBeds"], len(items), 2
            )

    for p in profiles:
        occ = p["_occupancy"]
        if not occ:
            p["bedNo"] = None
            continue
        rec = occ[-1]
        room = rec.get("roomNo")
        if not room:
            p["bedNo"] = None
            continue
        peers = sorted(month_occ[rec["month"]][room], key=lambda t: t[0])
        for i, (_, peer) in enumerate(peers, start=1):
            if peer is p:
                p["bedNo"] = str(i)
                break

    return rooms_meta


def main():
    all_occupancy = []
    all_leftover = []
    slot_by_month = defaultdict(lambda: defaultdict(int))

    for path, month in FILES:
        occ, left, slots = parse_workbook(path, month)
        print(f"{path.name}: occupancy={len(occ)} leftover={len(left)} rooms={len(slots)}")
        all_occupancy.extend(occ)
        all_leftover.extend(left)
        for room, n in slots.items():
            slot_by_month[month][room] = n

    # Merge slot counts: max across months.
    slot_max = defaultdict(int)
    for month_slots in slot_by_month.values():
        for room, n in month_slots.items():
            slot_max[room] = max(slot_max[room], n)

    people = build_students(all_occupancy, all_leftover)
    print(f"merged people: {len(people)}")

    # Sort for stable IDs: first-seen month, room, name.
    def sort_key(person):
        first = person["records"][0]
        room = first.get("roomNo") or "ZZZ"
        return (first["month"], room_sort(room), first["norm"])

    people.sort(key=sort_key)

    profiles = [person_profile(p, i + 1, slot_max) for i, p in enumerate(people)]

    # Drop duplicate CNICs after the first.
    seen_cnic = set()
    for p in profiles:
        if p["cnic"]:
            if p["cnic"] in seen_cnic:
                p["cnic"] = None
            else:
                seen_cnic.add(p["cnic"])

    rooms_meta = assign_beds_and_rooms(profiles, slot_max)
    # Apply slot_max as a floor for beds.
    for room, n in slot_max.items():
        if room not in rooms_meta:
            rooms_meta[room] = {
                "roomNo": room,
                "floorSection": _floor(room),
                "totalBeds": max(n, 2),
            }
        else:
            rooms_meta[room]["totalBeds"] = max(rooms_meta[room]["totalBeds"], n, 2)

    rooms = [rooms_meta[k] for k in sorted(rooms_meta.keys(), key=room_sort)]

    bills = []
    for p in profiles:
        # One bill per student per month. If leftover + occupancy same month, prefer occupancy
        # and add leftover amount as extra others? Keep occupancy bill; leftover as extra others
        # only when leftover is the only August record.
        by_month = defaultdict(list)
        for rec in p["_recs"]:
            by_month[rec["month"]].append(rec)
        for month, recs in by_month.items():
            occ = [r for r in recs if not r.get("leftover")]
            left = [r for r in recs if r.get("leftover")]
            chosen = occ[-1] if occ else left[-1]
            extra = 0.0
            extra_received = 0.0
            remarks = chosen.get("remarks")
            if occ and left:
                extra = sum(r["totalBill"] for r in left)
                extra_received = sum(r["received"] for r in left)
                chosen = deepcopy(chosen)
                chosen["others"] = chosen["others"] + extra
                chosen["totalBill"] = chosen["totalBill"] + extra
                chosen["received"] = chosen["received"] + extra_received
                chosen["remaining"] = max(chosen["totalBill"] - chosen["received"], 0.0)
                extra_notes = "; ".join(r["remarks"] for r in left if r.get("remarks"))
                if extra_notes:
                    remarks = f"{remarks}; {extra_notes}" if remarks else extra_notes
            bills.append(
                {
                    "studentId": p["studentId"],
                    "studentName": p["name"],
                    "month": month,
                    "roomNo": chosen.get("roomNo") or p.get("roomNo"),
                    "rent": chosen["rent"],
                    "food": chosen["food"],
                    "others": chosen["others"],
                    "discount": chosen["discount"],
                    "totalBill": chosen["totalBill"],
                    "received": chosen["received"],
                    "remaining": chosen["remaining"],
                    "remarks": remarks,
                }
            )

    students_out = []
    for p in profiles:
        students_out.append(
            {
                "studentId": p["studentId"],
                "name": p["name"],
                "fatherName": p["fatherName"],
                "cnic": p["cnic"],
                "contact": p["contact"],
                "address": p["address"],
                "roomNo": p.get("roomNo"),
                "bedNo": p.get("bedNo"),
                "status": p["status"],
                "monthlyRent": p["monthlyRent"],
                "foodFee": p["foodFee"],
                "joiningDate": p["joiningDate"],
                "leavingDate": p["leavingDate"],
                "notes": p["notes"],
            }
        )

    active = sum(1 for s in students_out if s["status"] == "active")
    left_n = sum(1 for s in students_out if s["status"] == "left")
    print(f"students={len(students_out)} active={active} left={left_n}")
    print(f"rooms={len(rooms)} bills={len(bills)}")
    print(f"payments (received>0)={sum(1 for b in bills if b['received'] > 0)}")

    # Sanity: unique student IDs, unique active beds.
    beds = defaultdict(list)
    for s in students_out:
        if s["status"] == "active" and s.get("roomNo") and s.get("bedNo"):
            beds[(s["roomNo"], s["bedNo"])].append(s["name"])
    dups = {k: v for k, v in beds.items() if len(v) > 1}
    if dups:
        print("DUPLICATE ACTIVE BEDS:", dups)

    name_rooms = defaultdict(list)
    for s in students_out:
        if s["status"] == "active":
            name_rooms[s["name"]].append(s.get("roomNo"))
    # just a sample of duplicate names
    dup_names = {n: rms for n, rms in name_rooms.items() if len(rms) > 1}
    print(f"active duplicate display-names: {len(dup_names)}")

    payload = {
        "settings": {
            "hostelName": "Friends 3 Hostel",
            "defaultRent": DEFAULT_RENT,
            "defaultFoodFee": DEFAULT_FOOD,
            "receiptPrefix": "FR3",
            "currencySymbol": "PKR",
        },
        "rooms": rooms,
        "students": students_out,
        "bills": bills,
    }

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(json.dumps(payload, indent=2, ensure_ascii=False), encoding="utf-8")
    print("wrote", OUT, "bytes", OUT.stat().st_size)


if __name__ == "__main__":
    main()
