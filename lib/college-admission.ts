/* How to apply, by the body that admits: the portal, the form fee and the steps, from each body's own notice. Shown on
   every college page (components/public/CollegeView.tsx) so "<college> admission portal / admission form / how to
   apply" searches land on an answer.
   - UHS public colleges: "Admissions MBBS & BDS Public Sector, Session 2025-2026" (uhs.edu.pk/downloads/
     AdmissionsMBBS&BDSPublicSector.pdf): public-mbbs.uhs.edu.pk and public-bds.uhs.edu.pk, Rs 2,000 processing fee
     (Bank of Punjab, NBP or 1Bill), every college ranked, documents uploaded under 1 MB each.
   - UHS private colleges, session 2026-27: privatembbs.uhs.edu.pk, open 23 October to 6 November 2026; BDS on
     privatebds.uhs.edu.pk, 18 December 2026 to 1 January 2027 (UHS notice, as ProPakistani reported it 23 Oct 2026).
   - KMU public colleges: Centralized Admission System, cas.kmu.edu.pk, 2026 form 1 to 21 October 2026, Rs 3,000 for
     MBBS and Rs 3,000 for BDS, paid at Khyber Bank; KP and merged-district domicile.
   Checked 14 December 2026. */
export const admissionChecked = "14 December 2026";

export type Apply = { portal: string; bds?: string; session: string; fee?: string; window?: string; bdsWindow?: string; steps: string[]; source: string };

export const applyBy: Record<"UHS" | "UHS private" | "KMU", Apply> = {
  UHS: {
    portal: "public-mbbs.uhs.edu.pk",
    bds: "public-bds.uhs.edu.pk",
    session: "2025-26",
    fee: "Rs 2,000",
    steps: [
      "Register on the portal with your CNIC or B-Form number and email.",
      "Pick the seat categories you qualify for and enter your matric, FSc and MDCAT marks.",
      "Rank every college in your order of preference: the choice is final after the closing date.",
      "Upload scans of your certificates, Punjab domicile and CNIC (each under 1 MB).",
      "Pay the Rs 2,000 fee at Bank of Punjab or NBP (or 1Bill), upload the paid challan, then submit and print the form.",
    ],
    source: "https://www.uhs.edu.pk/downloads/AdmissionsMBBS&BDSPublicSector.pdf",
  },
  "UHS private": {
    portal: "privatembbs.uhs.edu.pk",
    bds: "privatebds.uhs.edu.pk",
    session: "2026-27",
    window: "23 October to 6 November 2026",
    bdsWindow: "18 December 2026 to 1 January 2027",
    steps: [
      "Apply once on UHS's private portal: one form covers every private college in Punjab.",
      "Rank the colleges you want; UHS places you on merit (MDCAT 50%, FSc 40%, matric 10%).",
      "Once selected, deposit the fee and join within the time on the list, or the seat moves on.",
    ],
    source: "https://propakistani.pk/2026/10/23/punjab-opens-mbbs-admissions-for-private-medical-colleges/",
  },
  KMU: {
    portal: "cas.kmu.edu.pk",
    session: "2026",
    fee: "Rs 3,000 for MBBS and Rs 3,000 for BDS",
    window: "1 to 21 October 2026",
    steps: [
      "Create an account on KMU's Centralized Admission System (Khyber Pakhtunkhwa or merged-district domicile).",
      "Fill in your profile and college choices, then preview and submit: it cannot be changed after that.",
      "Download the challan and pay at any Bank of Khyber branch; log in after 72 hours to see the payment verified.",
      "Only candidates whose payment is verified are placed on the merit lists.",
    ],
    source: "https://cas.kmu.edu.pk",
  },
};

/* UHS first selection list for BDS in Punjab's four public dental colleges, session 2025-26, released 16 January 2026:
   235 open merit seats (24 News and Pakistan Observer, 16 January 2026). The two that sit inside a medical college
   name that college, so its page shows the BDS figure too. */
export const bdsUhs = { label: "UHS BDS first list, 16 January 2026", seats: 235 };
export const bdsMerit: [string, string, number, string?][] = [
  ["de'Montmorency College of Dentistry", "Lahore", 94.5808],
  ["Nishtar Institute of Dentistry", "Multan", 94.4394, "Nishtar Medical College"],
  ["Fatima Jinnah Institute of Dental Sciences", "Lahore", 94.3758],
  ["Dental Institute, Punjab Medical College", "Faisalabad", 94.3273, "Punjab Medical College"],
];
