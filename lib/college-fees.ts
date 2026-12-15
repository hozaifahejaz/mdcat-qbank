/* MBBS fees that a college publishes itself (its fee notice, prospectus or admission page), keyed by the college's slug
   in lib/college-pages.ts. Only figures read from the college's own or its admitting university's published document go
   here, with the link and the day it was read; a college that publishes nothing has no entry, and its page keeps the
   PMDC cap. `year` is the first-year total the college lists for MBBS (tuition plus the yearly charges it names);
   `items` are its own line items, in its own words. */
export type CollegeFee = {
  session: string;
  year: number;
  items?: [string, number][];
  note?: string;
  source: string;
  checked: string;
};

const R = "14 December 2026";
const SINDH = "https://admissions.duhs.edu.pk/doc/Prospectus%202025-26%20all%20Sindh%20Final-20251205.pdf";

export const collegeFees: Record<string, CollegeFee> = {
  "shalamar-medical-and-dental-college": { session: "2026-27", year: 2688511, checked: R,
    items: [["Admission fee", 49094], ["Tuition fee", 2454707], ["UHS 5.5%", 137709], ["PMDC registration", 15000], ["UHS registration", 24000], ["Admission registration", 2000], ["Medical treatment", 6000]],
    note: "Hostel is extra (Rs 286,800 rent a year).", source: "https://smdc.edu.pk/annual-fee-structure-academic-year-2026-27/" },
  "lahore-medical-and-dental-college": { session: "2026-27", year: 2697567, checked: R,
    items: [["Admission fee", 50000], ["Tuition fee", 2120091], ["Other charges", 438476], ["UHS and PMDC registration", 39000], ["Security (refundable)", 50000]],
    source: "https://lmdc.edu.pk/academics/mbbs-degree/fees-structure/" },
  "sharif-medical-and-dental-college": { session: "2025-26", year: 1981800, checked: R,
    items: [["Tuition fee", 1890000], ["Admission fee", 37800], ["UHS registration", 24000], ["UHS examination", 15000], ["PMDC registration", 15000]],
    note: "Non-filers pay 5% FBR tax on tuition on top (Rs 2,078,190 in all).", source: "https://sharifmedicalcity.org/web/?p=1215" },
  "cmh-lahore-medical-college": { session: "2025-26", year: 2625000, checked: R,
    items: [["Admission fee", 100000], ["Annual tuition and allied charges", 2525000]],
    note: "Rises each year as PMDC allows.", source: "https://cmhlahore.edu.pk/wp-content/uploads/2026/03/FS.pdf" },
  "army-medical-college": { session: "2025-26", year: 1210000, checked: R,
    items: [["Tuition fee, open merit", 1210000]], source: "https://amcollege.edu.pk/fee-structure" },
  "shifa-college-of-medicine": { session: "2025-26", year: 2170000, checked: R,
    items: [["Annual tuition fee", 2020000], ["Admission fee", 40000], ["Security (refundable)", 70000], ["University fee", 40000]],
    source: "https://stmu.edu.pk/wp-content/uploads/2025/11/Admission-Information-Booklet-Session-2025-2026.pdf" },
  "foundation-university-medical-college": { session: "2025-26", year: 2072000, checked: R,
    items: [["Tuition fee", 2022000], ["Admission fee", 50000]],
    note: "PMDC registration (Rs 15,000) and refundable security (Rs 20,000) are paid separately. Tuition rises 7% a year.", source: "https://fush.fui.edu.pk/node/560" },
  "hitec-institute-of-medical-sciences": { session: "2026-27", year: 2250500, checked: R,
    items: [["Tuition fee (with admission charges)", 2100000], ["PMDC registration", 15000], ["University registration", 10000], ["Exam fee", 10000], ["University affiliation 5.5%", 115500]],
    source: "https://hitec-ims.edu.pk/?p=2107" },
  "bahria-university-medical-and-dental-college": { session: "2025-26", year: 2191482, checked: R,
    items: [["Tuition fee", 2016000], ["Admission fee", 38400], ["Caution money (refundable)", 60000], ["Registration fee", 15000], ["Sindh sales tax 3%", 62082]],
    source: "https://bahria.edu.pk/content/Downloads/98869b60-34d9-4b62-a3c3-cd2117bb70c8.pdf" },
  "liaquat-national-medical-college": { session: "2025-26", year: 2300000, checked: R,
    items: [["Annual fee (tuition and admin charges)", 2300000]],
    note: "JSMU charges 5.5% and one-time admission charges are added.", source: "https://lnmc.lnh.edu.pk/Admission/LNMC-MBBS-Fee-Structure-2025-26.pdf" },
  "sir-syed-college-of-medical-sciences-for-girls": { session: "2025-26", year: 1800000, checked: R,
    items: [["Tuition fee", 1750000], ["Admission fee", 50000]],
    note: "University charges (5.5%), PMDC registration and 3% Sindh tax are added.", source: "https://sscms.edu.pk/wp-content/uploads/2025/10/MBBS_Fee-Structure-for-2025-26.pdf" },
  "kabir-medical-college": { session: "2025-26", year: 2200000, checked: R,
    items: [["Tuition fee", 1890000], ["Admission fee", 30000], ["University registration", 30000], ["University examination", 100000], ["Security (refundable)", 150000]],
    source: "https://gandhara.edu.pk/wp-content/uploads/2025/11/Fee-Structure-MBBS-and-BDS-Session-2025-2026.pdf" },
  "pak-international-medical-college": { session: "2025-26", year: 2027800, checked: R,
    items: [["Tuition fee", 1890000], ["Admission fee", 37800], ["Security (refundable)", 100000]],
    source: "https://pimc.edu.pk/wp-content/uploads/2025/12/PIMC-Fee-Structure-Session-2025-26.pdf" },
  "niazi-medical-and-dental-college": { session: "2025-26", year: 2400000, checked: R,
    items: [["Tuition fee", 2100000], ["Fixed annual charges", 300000]],
    note: "Non-filers pay 5% tax on top.", source: "https://nmdc.edu.pk/downloads/26-25/MBBS%20FEE%20STRUCTURE%202025-26%20(NMDC).pdf" },
  /* AKU: its own fee structure for the 2027 class (lib/aku-fee.ts): tuition, university fee, health, activity,
     admission, security, physical exam and immunisation. */
  "aga-khan-university-medical-college": { session: "2027", year: 3921000, checked: "15 December 2026",
    items: [["Tuition fee", 1704000], ["University fee", 1872000], ["Student health and activity", 37000], ["Admission fee (one time)", 255000], ["Security deposit (refundable)", 19000], ["Physical exam and immunisation", 34000]],
    note: "AKU marks all but tuition and university fee as tentative. Hostel Rs 45,000 a month.", source: "https://www.aku.edu/admissions/Documents/fee-structure-MBBS.pdf" },
  /* Sindh's public colleges: the joint MBBS and BDS prospectus 2025-26 for all Sindh's public universities, published
     by DUHS (5 December 2025). Open merit (district merit) seats; self-finance and overseas seats in `note`. */
  "dow-medical-college": { session: "2025-26", year: 119500, checked: R,
    items: [["Admission fee", 25000], ["Tuition fee", 48000], ["University development charges", 20000], ["Student activity", 10000], ["Library", 10000], ["Document verification", 6500]],
    note: "Open merit. A self-finance seat costs Rs 768,895 in the first year (tuition Rs 650,000, with Sindh sales tax); overseas Pakistani USD 18,911. Transport is optional. DUHS raises fees 10% a year.", source: SINDH },
  "sindh-medical-college": { session: "2025-26", year: 68000, checked: R,
    items: [["Admission fee", 20000], ["Tuition fee", 48000]],
    note: "Open merit, JSMU. Tuition rises 10% a year.", source: SINDH },
  "liaquat-university-of-medical-and-health-sciences": { session: "2025-26", year: 68000, checked: R,
    items: [["Admission fee", 20000], ["Tuition fee", 48000]],
    note: "District merit seats. Rs 48,000 a year after the first year.", source: SINDH },
  "chandka-medical-college": { session: "2025-26", year: 77800, checked: R,
    note: "District merit seats, SMBBMU Larkana. Rs 52,800 a year after the first year.", source: SINDH },
  "karachi-medical-and-dental-college": { session: "2025-26", year: 167000, checked: R,
    items: [["Admission fee (one time)", 50000], ["Tuition fee", 117000]],
    note: "Merit seats, Karachi Metropolitan University. Self-finance: Rs 100,000 admission and Rs 1,200,000 tuition a year. Transport (Rs 36,000) is optional.", source: SINDH },
};
