/* AKU Medical College fees and admission facts, from AKU's own documents, read 15 December 2026:
   - "Fee Structure - Academics Year 2027 for Medical College" (aku.edu/admissions/Documents/fee-structure-MBBS.pdf).
     AKU marks every fee except tuition and university fee as tentative.
   - "Admission Information 2026-2027" (aku.edu/admissions/Documents/admission-information-MBBS.pdf). */
export const akuFeeChecked = { date: "2026-12-15", text: "15 December 2026" };
export const akuFeeSource = "https://www.aku.edu/admissions/Documents/fee-structure-MBBS.pdf";
export const akuInfoSource = "https://www.aku.edu/admissions/Documents/admission-information-MBBS.pdf";

/* [item, how often, Pakistani students Rs by year 2027..2031] */
export const akuYears = [2027, 2028, 2029, 2030, 2031];
export const akuFee: [string, string, number[]][] = [
  ["Tuition fee", "Yearly", [1704000, 1875000, 2064000, 2270000, 2499000]],
  ["University fee", "Yearly", [1872000, 2061000, 2268000, 2494000, 2745000]],
  ["Student health", "Yearly", [32000, 35000, 39000, 43000, 47000]],
  ["Student activity", "Yearly", [5000, 6000, 7000, 8000, 9000]],
  ["Admission fee", "Once", [255000, 281000, 309000, 340000, 374000]],
  ["Security deposit (refundable)", "Once", [19000, 21000, 23000, 25000, 28000]],
  ["Physical examination", "Once", [23000, 25000, 28000, 31000, 34000]],
  ["Immunisation", "Once", [11000, 12000, 13000, 14000, 15000]],
  ["Graduation", "Once", [34000, 37000, 41000, 45000, 50000]],
];
export const akuForeign2027 = { tuition: 38120, university: 8800 };
export const akuHostel = { month: 45000, ac: 19000 };
export const akuAdmission = {
  apply: "8 March to 13 May 2026", test: "5 July 2026", hssc: 70, fee: 9000, attempts: 2, classes: "January 2027",
  centres: ["Chitral", "Faisalabad", "Gilgit", "Hyderabad", "Karachi", "Lahore", "Multan", "Peshawar", "Quetta", "Rawalpindi", "Sukkur"],
};
