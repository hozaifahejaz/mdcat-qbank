/* Medical colleges for the college list at /medical-colleges and the guides.
   Public colleges: PMDC's "List of Medical & Dental Colleges with Attached Teaching Hospital(s)" (file dated
   7 November 2025), items 123 to 172. Private colleges and their MBBS seats: PMDC's private medical colleges page
   (pmdc.pk/Colleges/PrivateMedicalColleges), read on 1 December 2026. A college's recognition can change, so the
   guide tells the reader to confirm it on pmdc.pk. Update both lists together when PMDC republishes them. */
export const collegesChecked = "2026-12-01";

export const publicColleges: { region: string; list: [string, string][] }[] = [
  { region: "Punjab", list: [
    ["King Edward Medical University", "Lahore"], ["Allama Iqbal Medical College", "Lahore"], ["Services Institute of Medical Sciences", "Lahore"],
    ["Fatima Jinnah Medical College for Women", "Lahore"], ["Ameer-ud-Din Medical College", "Lahore"], ["Shaikh Khalifa Bin Zayed Al-Nahyan Medical and Dental College", "Lahore"],
    ["Nishtar Medical College", "Multan"], ["Rawalpindi Medical College", "Rawalpindi"], ["Punjab Medical College", "Faisalabad"],
    ["Quaid-e-Azam Medical College", "Bahawalpur"], ["Gujranwala Medical College", "Gujranwala"], ["Sahiwal Medical College", "Sahiwal"],
    ["Khawaja Muhammad Safdar Medical College", "Sialkot"], ["Nawaz Sharif Medical College", "Gujrat"], ["Sargodha Medical College", "Sargodha"],
    ["D.G. Khan Medical College", "Dera Ghazi Khan"], ["Sheikh Zayed Medical College", "Rahim Yar Khan"], ["Narowal Medical College", "Narowal"],
  ] },
  { region: "Sindh", list: [
    ["Dow Medical College", "Karachi"], ["Dow International Medical College", "Karachi"], ["Sindh Medical College", "Karachi"],
    ["Karachi Medical and Dental College", "Karachi"], ["Shaheed Mohtarma Benazir Bhutto Medical College", "Karachi"],
    ["Liaquat University of Medical and Health Sciences", "Jamshoro"], ["Bilawal Medical College", "Jamshoro"], ["Chandka Medical College", "Larkana"],
    ["Peoples University of Medical and Health Sciences for Women", "Nawabshah"], ["Ghulam Muhammad Mahar Medical College", "Sukkur"],
    ["Khairpur Medical College", "Khairpur"], ["Gambat Medical College", "Gambat"], ["Liaquat Institute of Medical and Health Sciences", "Thatta"],
  ] },
  { region: "Khyber Pakhtunkhwa", list: [
    ["Khyber Medical College", "Peshawar"], ["Khyber Girls Medical College", "Peshawar"], ["Ayub Medical College", "Abbottabad"],
    ["Saidu Medical College", "Swat"], ["Bacha Khan Medical College", "Mardan"], ["Gomal Medical College", "Dera Ismail Khan"],
    ["Bannu Medical College", "Bannu"], ["KMU Institute of Medical Sciences", "Kohat"], ["Nowshera Medical College", "Nowshera"],
    ["Gajju Khan Medical College", "Swabi"],
  ] },
  { region: "Balochistan", list: [
    ["Bolan Medical College", "Quetta"], ["Jhalawan Medical College", "Khuzdar"], ["Loralai Medical College", "Loralai"], ["Makran Medical College", "Turbat"],
  ] },
  { region: "Azad Jammu and Kashmir", list: [
    ["Azad Jammu and Kashmir Medical College", "Muzaffarabad"], ["Mohtarma Benazir Bhutto Shaheed Medical College", "Mirpur"], ["Poonch Medical College", "Rawalakot"],
  ] },
  { region: "Islamabad and the armed forces", list: [
    ["Federal Medical College", "Islamabad"], ["Army Medical College", "Rawalpindi"],
  ] },
];

/* Private colleges by city, with MBBS seats a year as PMDC's page gives them. */
export const privateColleges: { city: string; list: [string, number][] }[] = [
  { city: "Lahore", list: [
    ["Abu Umara Medical and Dental College", 100], ["Akhtar Saeed Medical and Dental College", 150], ["Al Aleem Medical College", 150],
    ["Amna Inayat Medical College", 100], ["Avicenna Medical College", 150], ["Azra Naheed Medical College", 150],
    ["Central Parks Medical College", 150], ["CMH Lahore Medical College", 150], ["Continental Medical College", 100],
    ["FMH College of Medicine and Dentistry", 150], ["Lahore Medical and Dental College", 150], ["Pak Red Crescent Medical and Dental College", 100],
    ["Rahbar Medical and Dental College", 150], ["Rashid Latif Medical College", 150], ["Shalamar Medical and Dental College", 150],
    ["Sharif Medical and Dental College", 150], ["University College of Medicine and Dentistry", 150],
  ] },
  { city: "Islamabad", list: [
    ["Al-Nafees Medical College", 100], ["Bahria University College of Medicine", 100], ["Fazaia Medical College", 100],
    ["Foundation University Medical College", 150], ["HBS Medical and Dental College", 150], ["Islamabad Medical and Dental College", 100],
    ["NUST School of Health Sciences", 100], ["Rawal Institute of Health Sciences", 100], ["Shifa College of Medicine", 100],
  ] },
  { city: "Rawalpindi, Wah and Taxila", list: [
    ["Akhtar Saeed Medical and Dental College, Rawalpindi", 100], ["Islamic International Medical College, Rawalpindi", 100],
    ["Watim Medical College, Rawalpindi", 100], ["Wah Medical College, Wah Cantt", 150], ["HITEC Institute of Medical Sciences, Taxila", 150],
  ] },
  { city: "Faisalabad", list: [
    ["Abwa Medical College", 150], ["Aziz Fatimah Medical and Dental College", 150], ["Independent Medical College", 100], ["University Medical and Dental College", 150],
  ] },
  { city: "Multan", list: [
    ["Bakhtawar Amin Medical and Dental College", 150], ["CMH Multan Institute of Medical Sciences", 150], ["Multan Medical and Dental College", 150],
  ] },
  { city: "Other cities of Punjab", list: [
    ["CMH Kharian Medical College, Kharian", 150], ["CMH Institute of Medical Sciences, Bahawalpur", 100], ["Islam Medical College, Sialkot", 150],
    ["Sialkot Medical College, Sialkot", 100], ["M. Islam Medical College, Gujranwala", 150], ["Niazi Medical and Dental College, Sargodha", 150],
    ["Rai Medical College, Sargodha", 100], ["Sahara Medical College, Narowal", 150], ["Shahida Islam Medical College, Lodhran", 150],
    ["RYK Medical and Dental College, Rahim Yar Khan", 100],
  ] },
  { city: "Karachi", list: [
    ["Aga Khan University Medical College", 150], ["Al-Tibri Medical College", 100], ["Bahria University Medical College", 150],
    ["Baqai Medical College", 100], ["Hamdard College of Medicine and Dentistry", 100], ["Jinnah Medical and Dental College", 100],
    ["Karachi Institute of Medical Sciences", 100], ["Liaquat College of Medicine and Dentistry", 150], ["Liaquat National Medical College", 100],
    ["Sir Syed College of Medical Sciences for Girls", 100], ["United Medical and Dental College", 100], ["Ziauddin Medical College", 150],
  ] },
  { city: "Other cities of Sindh", list: [
    ["Isra University, Hyderabad", 150], ["Indus Medical College, Tando Muhammad Khan", 150], ["Muhammad Medical College, Mirpurkhas", 100],
    ["Suleman Roshan Medical College, Tando Adam", 100],
  ] },
  { city: "Peshawar", list: [
    ["Jinnah Medical College", 100], ["Kabir Medical College", 100], ["Muhammad College of Medicine", 100], ["Northwest School of Medicine", 150],
    ["Pak International Medical College", 150], ["Peshawar Medical College", 150], ["Rehman Medical College", 150],
  ] },
  { city: "Abbottabad and Swat", list: [
    ["Abbottabad International Medical College", 100], ["Frontier Medical College, Abbottabad", 100], ["Women Medical College, Abbottabad", 100], ["Swat Medical College", 100],
  ] },
  { city: "Quetta and Mirpur", list: [
    ["Quetta Institute of Medical Sciences, Quetta", 150], ["Mohiuddin Islamic Medical College, Mirpur", 100],
  ] },
];

export const publicCount = publicColleges.reduce((n, r) => n + r.list.length, 0);
export const privateCount = privateColleges.reduce((n, c) => n + c.list.length, 0);
export const privateSeats = privateColleges.reduce((n, c) => n + c.list.reduce((m, x) => m + x[1], 0), 0);

/* One page per city or province (/medical-colleges/lahore, /medical-colleges/punjab ...). A city page lists the
   colleges in `cities`; a province page every college in that province. Colleges come from lib/college-directory.ts. */
export const places: { slug: string; name: string; cities: string[]; province?: "Punjab" | "Sindh" | "Khyber Pakhtunkhwa" | "Balochistan" | "Islamabad" | "Azad Kashmir" }[] = [
  { slug: "lahore", name: "Lahore", cities: ["Lahore"] },
  { slug: "karachi", name: "Karachi", cities: ["Karachi"] },
  { slug: "islamabad", name: "Islamabad and Rawalpindi", cities: ["Islamabad", "Rawalpindi", "Wah Cantt", "Taxila"] },
  { slug: "faisalabad", name: "Faisalabad", cities: ["Faisalabad"] },
  { slug: "multan", name: "Multan", cities: ["Multan"] },
  { slug: "peshawar", name: "Peshawar", cities: ["Peshawar"] },
  { slug: "hyderabad", name: "Hyderabad and Jamshoro", cities: ["Hyderabad", "Jamshoro", "Tando Muhammad Khan", "Tando Adam"] },
  { slug: "abbottabad", name: "Abbottabad", cities: ["Abbottabad"] },
  { slug: "sialkot", name: "Sialkot", cities: ["Sialkot"] },
  { slug: "gujranwala", name: "Gujranwala", cities: ["Gujranwala"] },
  { slug: "sargodha", name: "Sargodha", cities: ["Sargodha"] },
  { slug: "bahawalpur", name: "Bahawalpur", cities: ["Bahawalpur"] },
  { slug: "punjab", name: "Punjab", cities: [], province: "Punjab" },
  { slug: "sindh", name: "Sindh", cities: [], province: "Sindh" },
  { slug: "kpk", name: "Khyber Pakhtunkhwa", cities: [], province: "Khyber Pakhtunkhwa" },
  { slug: "balochistan", name: "Balochistan", cities: [], province: "Balochistan" },
  { slug: "azad-kashmir", name: "Azad Kashmir", cities: [], province: "Azad Kashmir" },
];

/* Colleges that admit through NUMS on its own test, as named in NUMS's 2026-27 MBBS selection lists and its central
   admission policy for affiliated colleges (2025-26). Seats: PMDC's private college list above, where it has the
   college. Army Medical College is NUMS's own college. The Navy and Air Force colleges fill their designated seats
   through NUMS too. */
export const numsColleges: { name: string; city: string; seats?: number }[] = [
  { name: "Army Medical College", city: "Rawalpindi" },
  { name: "CMH Lahore Medical College", city: "Lahore", seats: 150 },
  { name: "CMH Multan Institute of Medical Sciences", city: "Multan", seats: 150 },
  { name: "CMH Kharian Medical College", city: "Kharian", seats: 150 },
  { name: "CMH Institute of Medical Sciences", city: "Bahawalpur", seats: 100 },
  { name: "HITEC Institute of Medical Sciences", city: "Taxila", seats: 150 },
  { name: "Wah Medical College", city: "Wah Cantt", seats: 150 },
  { name: "Karachi Institute of Medical Sciences", city: "Karachi", seats: 100 },
  { name: "Quetta Institute of Medical Sciences", city: "Quetta", seats: 150 },
];
export const numsDesignated = ["Bahria University Medical and Dental College, Karachi", "Fazaia Medical College, Islamabad", "Fazaia Ruth Pfau Medical College, Karachi"];
/* NUMS admission confirmation fee for 2026-27, paid to NUMS within two days of selection; the rest is paid to the
   college (NUMS fee notice 2026-27; the 2025-26 central admission policy gives the same amounts). */
export const numsFee = { open: 250000, foreign: 400000 };
