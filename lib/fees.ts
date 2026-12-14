/* What a government MBBS seat costs, by province, for the fee guide and the college place pages. Only provinces with a
   published figure are listed. Punjab: about Rs 18,000 a year, reported with the UHS merit list of December 2025.
   Khyber Pakhtunkhwa: KMU admission policy 2025-26 (public colleges), Annual Fee Schedule, open merit 1st year:
   Rs 87,000 in all (tuition Rs 36,500), Rs 102,000 at Khyber Medical College, Khyber Girls Medical College and Ayub
   Medical College (tuition Rs 51,500). Checked 11 December 2026. */
export type GovFee = { province: string; region: string; mdcat: string; first: string };
export const govFees: GovFee[] = [
  { province: "Punjab", region: "Punjab", mdcat: "/mdcat/punjab", first: "About Rs 18,000" },
  { province: "Khyber Pakhtunkhwa", region: "Khyber Pakhtunkhwa", mdcat: "/mdcat/kpk", first: "Rs 87,000 to Rs 102,000" },
  /* Sindh: joint MBBS and BDS prospectus 2025-26 of Sindh's public universities (DUHS, 5 December 2025), open or
     district merit, first year: JSMU and LUMHS Rs 68,000, SMBBMU Rs 77,800, Dow Medical College Rs 119,500, KMDC
     Rs 167,000 (lib/college-fees.ts). Checked 14 December 2026. */
  { province: "Sindh", region: "Sindh", mdcat: "/mdcat/sindh", first: "Rs 68,000 to Rs 167,000" },
];
/* PMDC's tuition cap for private colleges, 2025-26, and the higher fee PMDC has approved for some (35 by August 2026). */
export const privateFee = { cap: "Rs 1.89 million", approved: "Rs 2.1 million", approvedCount: 35 };
