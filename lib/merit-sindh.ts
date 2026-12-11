/* Sindh MBBS merit. Sindh fills public seats by district quota, so there is no closing merit per college; what can be
   published is the score of the last student selected in each district. Sources:
   - LUMHS final merit lists for MBBS 2026-27, one PDF per district (lumhs.edu.pk/admissions/fmlist_mbbs2026-27.php),
     read 11 December 2026: seats and the total score (SSC 10% + HSC 40% + MDCAT 50%) of the last student within them.
     2025-26 figures for three districts from the same lists of that year.
   - Seats per university: the Sindh MBBS/BDS prospectus 2025-26 (admissions.duhs.edu.pk, "Prospectus 2025-26 all
     Sindh"), open merit and district seats only; reserved and self-finance seats are left out of "merit seats". */
export const sindhChecked = { date: "2026-12-11", text: "11 December 2026" };

/* [district, seats, last selected 2026-27, last selected 2025-26 or null] */
export const lumhs: [string, number, number, number | null][] = [
  ["Tharparkar", 26, 90.15252, null],
  ["Umerkot", 18, 89.85051, null],
  ["Sanghar", 37, 89.70909, null],
  ["Shaheed Benazirabad", 30, 89.30404, null],
  ["Badin", 30, 89.14041, null],
  ["Mirpurkhas", 27, 88.8991, 86.29597],
  ["Thatta", 17, 87.86969, null],
  ["Hyderabad", 41, 87.71919, 85.70606],
  ["Tando Muhammad Khan", 12, 87.71716, null],
  ["Sujawal", 14, 87.46263, null],
  ["Matiari", 13, 87.36518, 85.59198],
  ["Jamshoro", 16, 86.86565, null],
  ["Tando Allahyar", 13, 86.74141, null],
];
export const sindhRange = { top: lumhs[0]![2], low: lumhs.at(-1)![2], seats: lumhs.reduce((n, d) => n + d[1], 0) };

