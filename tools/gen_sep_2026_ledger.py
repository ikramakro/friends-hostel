#!/usr/bin/env python3
"""Generate lib/core/services/sep_2026_ledger.dart from the Sep 2026 hostel sheets."""

from pathlib import Path

# (room, beds, section)
ROOMS = [
    *[(f"G{i}", b, "Ground") for i, b in [
        (1, 5), (2, 5), (3, 4), (4, 4), (5, 5), (6, 5), (7, 4), (8, 4),
        (9, 4), (10, 4), (11, 4), (12, 4), (13, 4),
    ]],
    *[(f"F{i}", b, "Floor F") for i, b in [
        (1, 4), (2, 4), (3, 4), (4, 4), (5, 4), (6, 4), (7, 4), (8, 4),
        (9, 4), (10, 4), (11, 5), (12, 4), (13, 4), (14, 4), (15, 5),
        (16, 6), (17, 4), (18, 4), (19, 5), (20, 5), (21, 4),
    ]],
    *[(f"C{i}", b, "Floor C") for i, b in [
        (1, 4), (2, 4), (3, 6), (4, 4), (5, 4), (6, 4), (7, 4), (8, 4),
        (9, 4), (10, 4), (11, 4), (12, 4), (13, 4), (14, 4), (15, 4),
        (16, 4), (17, 4), (18, 4), (19, 4), (20, 4), (21, 4),
    ]],
    *[(f"HA{i}", 4, "Hall A") for i in range(1, 7)],
    *[(f"HB{i}", b, "Hall B") for i, b in [
        (1, 4), (2, 4), (3, 4), (4, 5), (5, 4), (6, 4),
    ]],
]


def S(room, bed, name, *, p=None, t=None, rec=None, o=None, r=None, f=None,
      father=None, cnic=None, address=None):
    return dict(room=room, bed=str(bed), name=name, p=p, t=t, rec=rec, o=o,
                r=r, f=f, father=father, cnic=cnic, address=address)


STUDENTS = [
    # Ground
    S("G1", 1, "Abdul Latif", t=17000),
    S("G1", 2, "Zia Ur Rehman", p="3319839906", t=17000),
    S("G1", 3, "Shah Mehran", p="3175386805", t=17000),
    S("G1", 4, "Akif", t=17000),
    S("G2", 1, "Umar", t=17000),
    S("G2", 2, "M Haris", p="3460971413", t=17000),
    S("G2", 3, "Abu Salih", t=17000),
    S("G2", 4, "Asim Muneer", p="3192260886", t=17000),
    S("G3", 1, "Awais Gul", p="3003370066", t=17000),
    S("G3", 2, "Salahuddin", p="3029164704", t=17000),
    S("G3", 3, "Izhar Khan", p="3299114252", t=17000),
    S("G4", 1, "Zulfiqar", p="3450973662", t=17000),
    S("G4", 2, "Kamran", p="3328579413", t=17000, rec=17000),
    S("G4", 3, "Mehmood"),
    S("G5", 1, "naveed", p="3349906486", t=17000, rec=17000),
    S("G5", 2, "Junaid", p="3306735802", t=17000, rec=17000),
    S("G5", 3, "Haroon Rashid", p="3318783593", t=10000, rec=10000),
    S("G5", 4, "Umar", t=17000, rec=17000),
    S("G5", 5, "aftab", t=17000, rec=17000),
    S("G6", 1, "Abbas", p="3369996493", t=15600),
    S("G6", 2, "Adnan", p="3367391195", t=15600),
    S("G6", 3, "Awais", t=15600),
    S("G6", 4, "Kaunain", t=10000),
    S("G6", 5, "sohail", t=15600),
    S("G7", 1, "zaifullah", t=17000),
    S("G7", 2, "M Kashif", p="3428468748", t=17000),
    S("G9", 1, "Adnan", p="3175588982", t=17000),
    S("G9", 2, "Ibrahim", p="3337232120", t=17000),
    S("G9", 3, "Jawad", p="3337232120", t=17000),
    S("G9", 4, "Saif Ullah", t=17000),
    S("G10", 1, "Abu zar", t=17000, rec=9000),
    S("G10", 2, "Wajid", t=17000, rec=15000),
    S("G10", 3, "Abdullah", p="3475578410", t=17000),
    S("G10", 4, "Maaz", t=17000),
    S("G11", 1, "M Umar", p="3120949997", t=17000),
    S("G11", 2, "M Amir", p="3265024167", t=17000),
    S("G11", 3, "M Arsalan", p="3454288563", t=17000),
    S("G11", 4, "Rahat", p="3225501382", t=17000),
    S("G12", 1, "Ihtesham", p="3354253552", t=17000, rec=17000),
    S("G12", 2, "Ahmad Umar", p="3018831825", t=17000),
    S("G12", 3, "Munais khan", t=17000),
    S("G12", 4, "Atta Ul Haq", t=17000, rec=17000),
    S("G13", 1, "Masaood Khan", p="3009357915", father="Pir Muhammad",
      cnic="16202-0944931-9", address="Swabi", t=17000),
    S("G13", 2, "Zaid", p="3223788084", father="Sher Zaman", address="Swabi", t=17000),
    S("G13", 3, "Murtaza Khan", p="3275563146", father="Gul Farez",
      cnic="16202-0944931-9", address="Swabi", t=17000),

    # Floor F
    S("F1", 1, "Sher Azam", t=17000),
    S("F1", 2, "Abu Bakkar", t=17000, rec=17000),
    S("F2", 1, "Basit", t=17000),
    S("F2", 2, "Junaid Nasir", t=17000),
    S("F2", 3, "ashfaq", t=17000),
    S("F2", 4, "sabor", p="3048555325", t=17000),
    S("F3", 1, "Nasir", t=17000),
    S("F3", 2, "Sahil", p="3348523722", t=17000),
    S("F3", 3, "Tahir", t=17000),
    S("F3", 4, "Naqeeb", p="3365262315", t=17000, rec=17000),
    S("F4", 1, "Saad Khan", p="3449383981", t=17000),
    S("F4", 2, "M Saad", p="3413929301", t=17000),
    S("F4", 3, "Hasnain", t=17000),
    S("F4", 4, "Salman Khan", p="3439025827", t=17000),
    S("F5", 1, "Waris", t=17000),
    S("F5", 2, "Najeeb", t=17000, rec=17000),
    S("F5", 3, "Ajmal", t=17000),
    S("F5", 4, "Ghufran", t=17000),
    S("F6", 1, "Sikandar Hayat", p="3451190974", t=17000),
    S("F6", 2, "Hamza", t=17000),
    S("F6", 3, "hammad", t=17000),
    S("F6", 4, "Fuwaid", t=17000),
    S("F7", 1, "Naik Zada", p="3039282559", t=17000),
    S("F7", 2, "Saif Ullah", p="3190901862", t=17000),
    S("F7", 3, "Ihtesham", p="3095452820", t=17000),
    S("F7", 4, "Umar", p="3095452820", t=17000),
    S("F8", 1, "Amin", p="3115254555", t=17000),
    S("F8", 2, "M Waqas", p="3429472724", t=17000),
    S("F8", 3, "Zaryab", p="3496565166", t=17000),
    S("F8", 4, "Saad", t=17000),
    S("F9", 1, "Nisar", t=17000),
    S("F9", 2, "Faisal", t=17000),
    S("F9", 3, "Mubashir", t=17000),
    S("F10", 1, "Usman", p="3459228551", t=17000, rec=17000),
    S("F10", 2, "Yasir", t=17000, rec=17000),
    S("F10", 3, "Naimat", t=17000, rec=17000),
    S("F10", 4, "Naqeeb Ullah", t=17000),
    S("F11", 1, "Saif ur rehman"),
    S("F11", 2, "Zakir", p="3365631902", t=17000),
    S("F11", 3, "M Anas", p="3339029242", t=17000),
    S("F11", 4, "M Yaseen", p="3349308708", t=17000),
    S("F11", 5, "Zabih Ullah", t=10000),
    S("F12", 1, "Munawar", p="3186966691", t=17000),
    S("F12", 2, "Mubashir", p="3319419355", t=17000),
    S("F12", 3, "Sadiq", o=1500, t=18500, rec=18500),
    S("F13", 1, "Amir", p="3055597778", o=1500, t=18500),
    S("F13", 2, "Shakir", p="3055597778", o=1500, t=18500),
    S("F13", 3, "Noor Islam", p="3209669287", o=1500, t=18500),
    S("F13", 4, "Sudais", p="3195106313", o=1500, t=18500),
    S("F14", 1, "Zia Ur Rehman", p="3119549112", t=17000),
    S("F14", 2, "Shahid Ullah", t=17000),
    S("F14", 3, "Aryan", p="3101916845", t=17000, rec=17000),
    S("F14", 4, "Abdullah", p="3119549112", t=18500),
    S("F15", 1, "M. Junaid", t=18500),
    S("F15", 2, "M. Anas", t=18500),
    S("F15", 3, "M. Kashif", t=17000, rec=17000),
    S("F15", 4, "Nasir", t=18500),
    S("F15", 5, "Abdullah", t=18500),
    S("F16", 1, "Din Darullah", t=13999),
    S("F16", 2, "Rehman Ullah", t=13999),
    S("F16", 3, "Yaqoob", p="3239121937", t=13999),
    S("F16", 4, "Noman", p="3239121937", t=13999),
    S("F18", 1, "Mubashir Ahmad", p="3317438868", o=1500, t=13400),
    S("F18", 2, "Javid", p="3330648345", o=1500, t=13400),
    S("F18", 3, "Haleem Ullah", p="3326264370", o=1500, t=13400),
    S("F18", 4, "Awais", p="3309771213", o=1500, t=8000),
    S("F19", 1, "Ikram", t=17000),
    S("F19", 2, "Kamil", t=17500),
    S("F19", 3, "Atif", t=17500),
    S("F20", 1, "shaheen", p="3413989855", t=17000),
    S("F20", 2, "Asad", p="3499647828", t=17000),
    S("F20", 3, "adnan", t=17000),
    S("F20", 4, "Mehmood", t=17000),
    S("F20", 5, "Asad", t=17000),
    S("F21", 1, "Ibrahim", p="3140964351", t=17000, rec=17000),
    S("F21", 2, "Nouman", p="3192177974", t=17000, rec=17000),
    S("F21", 3, "Nasir", p="3348280383", t=17000, rec=17000),

    # Floor C
    S("C1", 1, "Junaid", p="3279137608", t=17000),
    S("C1", 2, "Ikram", p="3331976271", t=17000, rec=17000),
    S("C1", 3, "Murtaza", p="3339077183", t=18500),
    S("C1", 4, "Muqtadir", p="3306141231", t=18500),
    S("C2", 1, "Ismail", p="3355384829", t=17000),
    S("C2", 2, "Shadman", p="3494425506", t=17000),
    S("C2", 3, "Sohail"),
    S("C3", 1, "M Sulaiman", p="3315244186", t=18500),
    S("C3", 2, "Arif"),
    S("C3", 3, "Salman", p="3469641429", t=18500),
    S("C3", 4, "Zia", t=18500),
    S("C3", 5, "Zubair"),
    S("C3", 6, "Wadood"),
    S("C4", 1, "Hammad khan", t=17000, rec=17000),
    S("C4", 2, "Umair", t=18500),
    S("C4", 3, "Irfan", t=14000),
    S("C4", 4, "Wajahat", p="3185357307", t=18500),
    S("C5", 1, "Saidman", p="3375877532", t=17000, rec=17000),
    S("C5", 2, "Waheed", p="3375877532", t=17000, rec=17000),
    S("C6", 1, "Zaheer Khan", t=17000, rec=17000),
    S("C6", 2, "Saboor", p="3361926855", o=1500, t=18500),
    S("C6", 3, "Asad", p="3481103374", o=1500, t=18500),
    S("C7", 1, "Ali Haider", t=17000, rec=17000),
    S("C7", 2, "Hafeez", t=17000),
    S("C7", 3, "Adil", t=17000, rec=17000),
    S("C8", 1, "Yasir", t=18500),
    S("C8", 2, "Masroor", t=18500),
    S("C8", 3, "Sameer", t=18500),
    S("C8", 4, "Ahmad", t=17000, rec=17000),
    S("C9", 1, "Awais", t=14500),
    S("C9", 2, "Kamran", t=16250),
    S("C9", 3, "Afiq", t=16250),
    S("C9", 4, "Awais 2", t=16250),
    S("C10", 1, "zakir", t=18500),
    S("C10", 2, "Abdullah", t=18500),
    S("C10", 3, "Aizaz", t=18500),
    S("C10", 4, "Hubaib", t=18500),
    S("C11", 1, "Jameel Ur Rehman", p="3302091103", t=18500),
    S("C11", 2, "Shah Ahmad", p="3174147831", t=17000, rec=17000),
    S("C11", 3, "Muhammad", p="3401045856", t=18500),
    S("C11", 4, "Zubair", t=17000, rec=17000),
    S("C12", 1, "Rashid", t=8000),
    S("C12", 2, "Kamal", t=17000, rec=17000),
    S("C12", 3, "Rafi", t=17000, rec=17000),
    S("C13", 1, "Iqrar", p="3354269256", t=18500),
    S("C13", 2, "Younas", p="3354269256", t=18500),
    S("C13", 3, "Mudasir", p="3354269256", t=18500),
    S("C14", 1, "Sami"),
    S("C15", 1, "Bilal", t=17000, rec=17000),
    S("C15", 2, "Aziz", t=17000, rec=17000),
    S("C15", 3, "Akhtar", t=17000),
    S("C16", 1, "Nasir", p="3369792698", o=1500, t=17000),
    S("C16", 2, "Hamza", p="3375825831", o=1500, t=17000, rec=16000),
    S("C16", 3, "Noor Muhammad", p="3446117939", o=1500, t=17000),
    S("C16", 4, "Fazal Naeem", t=17000),
    S("C17", 1, "Allah Noor", p="3039410950", t=18500),
    S("C17", 2, "Surab Khan", t=18000),
    S("C17", 3, "Binyamin", p="3030427000", t=18500),
    S("C17", 4, "Bashar Ahmad", t=18500),
    S("C18", 1, "Alyan", p="3038376669", t=17000),
    S("C18", 2, "Atif", p="3299115315", t=17000),
    S("C18", 3, "Uzair", p="3299115315", t=17000),
    S("C19", 1, "Hashir Ahmad", t=17000),
    S("C19", 2, "Abbas", t=17000),
    S("C19", 3, "Asim", t=17000),
    S("C20", 1, "M Hussain", p="3273952782", t=18500),
    S("C20", 2, "M Bilal", p="3450965286", t=18500),
    S("C21", 1, "Sameer"),

    # Hall A (H.R.1–6)
    S("HA1", 1, "Shahzaib Afridi", p="3379917166", t=17000),
    S("HA1", 2, "Kahif"),
    S("HA2", 1, "Idress", t=17000),
    S("HA2", 2, "Aziz Ur Rehman", t=17000),
    S("HA3", 1, "Farhan", p="3368553903", t=18000),
    S("HA3", 2, "Zewran", t=18000),
    S("HA3", 3, "Said Manoor", t=18500),
    S("HA4", 1, "Aslam", t=17000),
    S("HA4", 2, "Umar", t=17000),
    S("HA5", 1, "Yaman", t=17000, rec=17000),
    S("HA5", 2, "Zohaib", t=17000, rec=17000),
    S("HA6", 1, "Said Mansoor", t=17000),
    S("HA6", 2, "Farhan", p="3040491116", t=17000),
    S("HA6", 3, "Zawran", p="3264566001", t=17000),

    # Hall B (H.R.1–6)
    S("HB1", 1, "Yasir", p="3419400051", t=17000, rec=17000),
    S("HB1", 2, "Samid", t=17000),
    S("HB2", 1, "awais", t=17000),
    S("HB3", 1, "Tayyab Ullah", t=17000),
    S("HB3", 2, "talha", t=17000),
    S("HB4", 1, "Rehmat"),
    S("HB4", 2, "Rafi", r=12000, f=800, t=12800, rec=12800),
    S("HB4", 3, "Umar", t=5000),
    S("HB4", 4, "zain", t=5000),
    S("HB4", 5, "Sherman", t=5000),
    S("HB6", 1, "Ashraf", t=18500),
    S("HB6", 2, "Umaid", t=17000, rec=500),
]


def dart_num(n):
    if n is None:
        return None
    if float(n).is_integer():
        return str(int(n))
    return str(n)


def dart_str(s):
    return "'" + s.replace("\\", "\\\\").replace("'", "\\'") + "'"


def emit_student(row):
    args = [dart_str(row["room"]), dart_str(row["bed"]), dart_str(row["name"])]
    kw = []
    if row["p"]:
        kw.append(f"phone: {dart_str(row['p'])}")
    if row["father"]:
        kw.append(f"fatherName: {dart_str(row['father'])}")
    if row["cnic"]:
        kw.append(f"cnic: {dart_str(row['cnic'])}")
    if row["address"]:
        kw.append(f"address: {dart_str(row['address'])}")
    if row["r"] is not None:
        kw.append(f"rent: {dart_num(row['r'])}")
    if row["f"] is not None:
        kw.append(f"food: {dart_num(row['f'])}")
    if row["o"] is not None:
        kw.append(f"others: {dart_num(row['o'])}")
    if row["t"] is not None:
        kw.append(f"total: {dart_num(row['t'])}")
    if row["rec"] is not None:
        kw.append(f"received: {dart_num(row['rec'])}")
    inside = ", ".join(args + kw)
    return f"    Sep2026StudentSeed({inside}),"


# occupancy vs beds
from collections import Counter
occ = Counter(s["room"] for s in STUDENTS)
for room, beds, _ in ROOMS:
    n = occ.get(room, 0)
    if n > beds:
        raise SystemExit(f"{room} has {n} students but {beds} beds")

billed = [s for s in STUDENTS if s["t"] is not None]
received = sum(s["rec"] or 0 for s in STUDENTS)
expected = sum(s["t"] for s in billed)
print("students", len(STUDENTS), "billed", len(billed), "rooms", len(ROOMS),
      "expected", expected, "received", received, "dues", expected - received)

lines = [
    "/// September 2026 occupancy from the Friends Boys Hostel ledger.",
    "/// Hall A / Hall B rooms are stored as HA1–HA6 and HB1–HB6 because both",
    "/// halls reuse H.R.1–H.R.6 on the sheet.",
    "class Sep2026RoomSeed {",
    "  const Sep2026RoomSeed(this.roomNo, this.totalBeds, this.floorSection);",
    "",
    "  final String roomNo;",
    "  final int totalBeds;",
    "  final String floorSection;",
    "}",
    "",
    "class Sep2026StudentSeed {",
    "  const Sep2026StudentSeed(",
    "    this.roomNo,",
    "    this.bedNo,",
    "    this.name, {",
    "    this.phone,",
    "    this.fatherName,",
    "    this.cnic,",
    "    this.address,",
    "    this.rent,",
    "    this.food,",
    "    this.others,",
    "    this.total,",
    "    this.received,",
    "  });",
    "",
    "  final String roomNo;",
    "  final String bedNo;",
    "  final String name;",
    "  final String? phone;",
    "  final String? fatherName;",
    "  final String? cnic;",
    "  final String? address;",
    "  final double? rent;",
    "  final double? food;",
    "  final double? others;",
    "  final double? total;",
    "  final double? received;",
    "}",
    "",
    "class Sep2026Ledger {",
    "  Sep2026Ledger._();",
    "",
    "  static final DateTime month = DateTime(2026, 9);",
    "",
    "  static const rooms = <Sep2026RoomSeed>[",
]
for room, beds, section in ROOMS:
    lines.append(f"    Sep2026RoomSeed('{room}', {beds}, '{section}'),")
lines += [
    "  ];",
    "",
    "  static const students = <Sep2026StudentSeed>[",
]
for row in STUDENTS:
    lines.append(emit_student(row))
lines += [
    "  ];",
    "",
    "  static int get occupiedBeds => students.length;",
    "",
    "  static int get totalBeds =>",
    "      rooms.fold<int>(0, (sum, room) => sum + room.totalBeds);",
    "",
    "  static double get billedTotal => students.fold<double>(",
    "      0, (sum, row) => sum + (row.total ?? 0));",
    "",
    "  static double get receivedTotal => students.fold<double>(",
    "      0, (sum, row) => sum + (row.received ?? 0));",
    "}",
    "",
]

out = Path(__file__).resolve().parents[1] / "lib/core/services/sep_2026_ledger.dart"
out.write_text("\n".join(lines), encoding="utf-8")
print("wrote", out)
