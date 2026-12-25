/* NUMS closing merit, read from NUMS's own college-wise selection lists (numspak.edu.pk, news pages "Merit lists of
   candidates for admission in MBBS session 2026-27" and the 2025-26 lists for its affiliated medical and dental
   colleges), 15 December 2026. Closing merit is the aggregate of the last candidate on each college's open merit list.
   Each 2026-27 list names every selected candidate (599) and replaces the one before. NUMS's aggregate counts its own
   test, so these figures are not comparable with UHS or KMU. */
/* Lists 5 to 7 (15, 18 and 22 December 2026): the 7th list read from NUMS's own college-wise PDF on 25 December 2026;
   the 5th and 6th figures as ePrepare read them from NUMS's PDFs (eprepare.org, 23 December 2026), which match
   NUMS's 4th and 7th lists exactly. */
export const numsMeritChecked = { date: "2026-12-25", text: "25 December 2026" };

export const numsLists2026 = [
  { name: "1st", date: "1 December 2026" },
  { name: "2nd", date: "4 December 2026" },
  { name: "3rd", date: "8 December 2026" },
  { name: "4th", date: "11 December 2026" },
  { name: "5th", date: "15 December 2026" },
  { name: "6th", date: "18 December 2026" },
  { name: "7th", date: "22 December 2026" },
];

/* [college, city, open merit seats 2026-27, closing by list 1..7, top aggregate on list 1, closing 2025-26 final (6th) list] */
export const numsMbbs: { name: string; city: string; seats: number; closing: number[]; top: number; final2025: number }[] = [
  { name: "CMH Lahore Medical College", city: "Lahore", seats: 86, closing: [91.971, 89.4062, 88.3104, 88.2082, 88.1998, 88.0417, 88.021], top: 96.7108, final2025: 85.3227 },
  { name: "CMH Multan Institute of Medical Sciences", city: "Multan", seats: 81, closing: [90.8332, 89.4862, 88.7456, 88.7456, 88.7456, 88.2417, 88.2417], top: 94.3332, final2025: 86.538 },
  { name: "Quetta Institute of Medical Sciences", city: "Quetta", seats: 15, closing: [90.4729, 89.2667, 88.3136, 88.0468, 88.0468, 86.1582, 85.7487], top: 92.0801, final2025: 86.7318 },
  { name: "CMH Kharian Medical College", city: "Kharian", seats: 86, closing: [90.6165, 88.8083, 87.8502, 87.1727, 86.6517, 86.1417, 85.6833], top: 93.9835, final2025: 84.479 },
  { name: "CMH Institute of Medical Sciences", city: "Bahawalpur", seats: 56, closing: [90.35, 88.8911, 88.0138, 87.3697, 87.312, 86.329, 86.329], top: 93.7483, final2025: 84.8045 },
  { name: "Wah Medical College", city: "Wah Cantt", seats: 127, closing: [90.138, 88.4832, 87.475, 86.868, 86.3585, 85.9165, 85.4652], top: 95.0562, final2025: 84.1045 },
  { name: "HITEC Institute of Medical Sciences", city: "Taxila", seats: 94, closing: [90.2801, 88.5083, 87.45, 86.7498, 86.2438, 85.7915, 85.2847], top: 95.2227, final2025: 83.9712 },
  { name: "Karachi Institute of Medical Sciences", city: "Karachi", seats: 54, closing: [89.988, 88.3585, 87.3955, 86.7093, 86.212, 85.7364, 85.2426], top: 94.871, final2025: 83.8453 },
];
export const numsFinal2025 = { label: "sixth (final) selection list, 27 January 2026" };

/* Quetta Institute of Medical Sciences, Balochistan domicile seats: each 2026-27 list adds new candidates only;
   the lowest aggregate added in each list. */
export const numsQimsBalochistan = { closing: [86.2653, 85.25, 84.6392, 84.2182, 83.8415, 83.4409, 83.2301], final2025: 81.5864 };

/* Overseas, dual national and foreign seats, 2026-27: lowest aggregate selected per college in the 1st (7 December)
   and 2nd (11 December) lists; null where the college had none on that list. */
export const numsOverseas: [string, number, number | null][] = [
  ["CMH Lahore Medical College", 82.0608, 74.1956], ["Wah Medical College", 73.0244, 67.1983], ["CMH Multan Institute of Medical Sciences", 70.2529, 69.7091],
  ["HITEC Institute of Medical Sciences", 69.6318, 70.3045], ["Karachi Institute of Medical Sciences", 68.8727, 73.5138], ["CMH Kharian Medical College", 67.6985, 61.4335],
  ["CMH Institute of Medical Sciences", 66.6892, null], ["Quetta Institute of Medical Sciences", 59.7936, 65.2426],
];

/* BDS, session 2025-26 (4th open merit list, 13 February 2026). No 2026-27 BDS list yet. */
export const numsBds: { label: string; colleges: [string, number][] } = {
  label: "NUMS 4th open merit list for BDS, session 2025-26, 13 February 2026",
  colleges: [
    ["Quetta College of Dentistry", 85.2273],
    ["HITEC Dental College, Taxila", 85.0636],
    ["CIMS Dental Section, Multan", 84.8805],
    ["CMH Institute of Dentistry, Lahore", 84.7529],
  ],
};
