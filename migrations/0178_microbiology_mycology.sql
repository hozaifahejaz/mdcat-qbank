-- PGET Paper I and FCPS Part 1: Microbiology, Mycology, 20 questions (MIC-0081 to MIC-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0081', 'Microbiology', 'Mycology', 'Cryptococcus', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 32-year-old man with untreated HIV (CD4 count 45 cells/µL) has 3 weeks of headache, fever and confusion. Opening pressure on lumbar puncture is very high. India ink staining of CSF shows round budding yeasts with wide clear halos. What is the recommended induction treatment?', '["Fluconazole alone at low dose", "Caspofungin", "Ceftriaxone plus vancomycin", "Co-trimoxazole", "Amphotericin B plus flucytosine"]', 0, 4, 'This is **cryptococcal meningitis** due to **Cryptococcus neoformans**, an encapsulated yeast found in **pigeon droppings**. It affects people with **CD4 < 100**. The **polysaccharide capsule** shows as a halo on **India ink** and is detected by the **cryptococcal antigen (CrAg)** test, the most sensitive test.

## Treatment phases
| Phase | Drugs |
|---|---|
| **Induction** | **Amphotericin B (liposomal) + flucytosine** |
| Consolidation | High-dose fluconazole |
| Maintenance | Fluconazole until immune recovery |

- **Repeated lumbar punctures** to lower raised pressure
- Start ART after **4 to 6 weeks** (early ART raises IRIS deaths)

## Lab features
| Test | Finding |
|---|---|
| India ink | Halo around yeast |
| **Mucicarmine** | Capsule stains red |
| Culture | Urease positive, grows at 37 °C |
| **CrAg (lateral flow)** | Most sensitive |

> HIV + CD4 < 100 + chronic meningitis + India ink halo = cryptococcus: amphotericin B + flucytosine.', '{"0": "Low-dose fluconazole alone is too weak for induction and leads to relapse and resistance.\n\n**Would be correct if** the question asked about **maintenance (secondary prophylaxis)** after induction.", "1": "Echinocandins do not work against Cryptococcus.\n\n**Would be correct if** the question asked about **invasive candidiasis** in an ICU patient.", "2": "Ceftriaxone with vancomycin is empirical cover for bacterial meningitis.\n\n**Would be correct if** CSF showed **neutrophils, very low glucose** and Gram-positive diplococci.", "3": "Co-trimoxazole treats and prevents Pneumocystis pneumonia and toxoplasmosis.\n\n**Would be correct if** the question asked about **prophylaxis** in HIV when CD4 is below 200."}'),
  ('MIC-0082', 'Microbiology', 'Mycology', 'Aspergillus', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 25-year-old woman with long-standing asthma has worsening wheeze, brown mucus plugs, eosinophilia of 1,500/µL and a very high total IgE. CT shows central (proximal) bronchiectasis. What is the diagnosis?', '["Aspergilloma", "Invasive pulmonary aspergillosis", "Chronic necrotising aspergillosis", "Allergic bronchopulmonary aspergillosis", "Mucormycosis"]', 3, 3, '**ABPA** is a **hypersensitivity (type I and III)** reaction to **Aspergillus fumigatus** colonising the airways of people with **asthma or cystic fibrosis**. It is not tissue invasion.

## Diagnostic clues
- Asthma or CF
- **Raised total IgE** (often > 1,000 IU/mL), **Aspergillus-specific IgE/IgG**
- **Eosinophilia**
- **Central (proximal) bronchiectasis**, fleeting infiltrates
- Brown mucus plugs

Treatment: **oral steroids**, with **itraconazole** to reduce fungal load.

## Spectrum of Aspergillus disease
| Disease | Host | Key feature |
|---|---|---|
| **ABPA** | Asthma, CF | Allergy, IgE, central bronchiectasis |
| **Aspergilloma** | **Old cavity** (TB) | **Fungal ball**, haemoptysis, air crescent sign |
| **Invasive** | **Neutropenia**, transplant | **Halo sign**, angioinvasion; **voriconazole** |

Microscopy: **septate hyphae, acute-angle (45°) branching**.

> Asthma + high IgE + eosinophilia + central bronchiectasis = ABPA.', '{"0": "An aspergilloma is a fungal ball in a pre-existing cavity, often presenting with haemoptysis.\n\n**Would be correct if** a patient with **old healed TB** had haemoptysis and a **mobile mass with an air crescent** in an upper lobe cavity.", "1": "Invasive aspergillosis occurs in profound immunosuppression with nodules and halo signs.\n\n**Would be correct if** a patient with **prolonged neutropenia after chemotherapy** had fever, pleuritic pain and **nodules with a halo** on CT.", "2": "Chronic necrotising aspergillosis is slow local invasion in mildly immunosuppressed people (diabetes, COPD, steroids).\n\n**Would be correct if** a **COPD patient on steroids** had a slowly enlarging cavity over months.", "4": "Mucormycosis affects diabetics in ketoacidosis and the immunosuppressed with rhino-orbital-cerebral disease.\n\n**Would be correct if** a patient in **DKA** had black necrotic eschar on the palate."}'),
  ('MIC-0083', 'Microbiology', 'Mycology', 'Mucormycosis', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 55-year-old man with poorly controlled diabetes is admitted in ketoacidosis. He has facial swelling, proptosis and a black necrotic eschar on the hard palate. Biopsy shows broad, ribbon-like, aseptate hyphae branching at right angles. What is the treatment?', '["Oral fluconazole", "Voriconazole alone", "Intravenous co-amoxiclav", "Urgent surgical debridement plus liposomal amphotericin B", "Topical clotrimazole"]', 3, 3, 'This is **rhino-orbital-cerebral mucormycosis** (Mucor, Rhizopus). The fungi thrive in **acidosis and high glucose** and use **iron** (risk also with **deferoxamine**). They **invade blood vessels**, causing **thrombosis and black necrosis**.

## Management
1. **Urgent surgical debridement** of necrotic tissue
2. **Liposomal amphotericin B** (posaconazole or isavuconazole as step-down)
3. **Correct ketoacidosis** and immunosuppression

## Mucor vs Aspergillus
| Feature | **Mucor/Rhizopus** | **Aspergillus** |
|---|---|---|
| Hyphae | **Broad, ribbon-like** | Narrow, uniform |
| Septa | **Aseptate** (pauciseptate) | **Septate** |
| Branching | **Right angle (90°)** | **Acute (45°)** |
| Risk | **DKA**, iron overload | Neutropenia |
| Voriconazole | **Not active** | Drug of choice (invasive) |

> DKA + black palate eschar + broad aseptate right-angle hyphae = mucormycosis: debride + amphotericin B.', '{"0": "Fluconazole has no activity against Mucorales.\n\n**Would be correct if** the patient had **oral or oesophageal candidiasis**.", "1": "Voriconazole does not cover Mucorales; mucormycosis has even emerged in patients taking voriconazole.\n\n**Would be correct if** biopsy showed **narrow septate hyphae with acute-angle branching** (invasive aspergillosis).", "2": "Antibiotics do not treat fungal infection.\n\n**Would be correct if** the facial swelling were **bacterial cellulitis or sinusitis** without necrotic eschar.", "4": "Topical antifungals cannot reach invasive, angioinvasive disease.\n\n**Would be correct if** the patient had superficial **cutaneous candidiasis** in skin folds."}'),
  ('MIC-0084', 'Microbiology', 'Mycology', 'Pneumocystis', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 38-year-old man newly diagnosed with HIV has 3 weeks of dry cough, fever and breathlessness on exertion. He desaturates on walking. Chest X-ray shows bilateral perihilar ground-glass shadowing. His CD4 count is 90 cells/µL. Which treatment is first line?', '["Fluconazole", "High-dose co-trimoxazole, with prednisolone if hypoxic", "Amphotericin B", "Isoniazid, rifampicin, pyrazinamide and ethambutol", "Azithromycin alone"]', 1, 1, 'This is **Pneumocystis jirovecii pneumonia (PCP)**, an AIDS-defining infection at **CD4 < 200**. Pneumocystis is a **fungus** lacking **ergosterol**, so azoles and amphotericin do not work.

## Diagnosis
- Subacute dry cough, **exertional desaturation**
- CXR: **bilateral interstitial / ground-glass**; may be normal
- **Raised LDH**, **β-D-glucan**
- Induced sputum or BAL: **silver stain** (cysts) or immunofluorescence, PCR

## Treatment
| Situation | Drug |
|---|---|
| First line | **High-dose co-trimoxazole** for 21 days |
| **PaO2 < 70 mmHg** | Add **prednisolone** (reduces mortality) |
| Sulfa allergy | Primaquine + clindamycin, pentamidine, atovaquone |
| **Prophylaxis** | Co-trimoxazole when **CD4 < 200** |

> HIV + CD4 < 200 + dry cough + exertional desaturation + bilateral ground glass = PCP: co-trimoxazole ± steroids.', '{"0": "Fluconazole acts on ergosterol synthesis; Pneumocystis lacks ergosterol.\n\n**Would be correct if** he had **oral or oesophageal candidiasis**.", "2": "Amphotericin B also binds ergosterol and does not treat Pneumocystis.\n\n**Would be correct if** CSF India ink showed **cryptococcal** meningitis.", "3": "Four-drug therapy treats tuberculosis, which can coexist but would usually show consolidation, cavities or effusion.\n\n**Would be correct if** sputum showed **acid-fast bacilli** or GeneXpert detected M. tuberculosis.", "4": "Azithromycin is used for MAC prophylaxis and atypical pneumonia, not PCP.\n\n**Would be correct if** CD4 were **below 50** and the question asked about MAC prevention (in settings that still use it)."}'),
  ('MIC-0085', 'Microbiology', 'Mycology', 'Antifungal drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient receiving intravenous amphotericin B for a systemic fungal infection develops rising creatinine, low potassium and low magnesium. What is the mechanism of action of this drug?', '["Inhibits lanosterol 14α-demethylase", "Binds ergosterol and forms pores in the fungal cell membrane", "Inhibits β-(1,3)-D-glucan synthase", "Inhibits squalene epoxidase", "Inhibits fungal microtubule function"]', 1, 1, '**Amphotericin B** (a polyene) binds **ergosterol** in fungal membranes and forms **pores**, so ions leak and the cell dies. It binds human **cholesterol** less well, but enough to cause toxicity, especially in the **kidney**.

## Toxicity ("amphoterrible")
- **Nephrotoxicity**: raised creatinine, **hypokalaemia, hypomagnesaemia**, distal RTA
- Infusion reactions: **fever, rigors**
- Anaemia (low erythropoietin), thrombophlebitis
- Reduce with **saline loading** and **liposomal** forms

## Antifungal targets
| Drug | Target |
|---|---|
| **Amphotericin B, nystatin** | **Ergosterol** (pores) |
| **Azoles** | **14α-demethylase** (ergosterol synthesis) |
| **Terbinafine** | **Squalene epoxidase** |
| **Echinocandins** | **β-(1,3)-glucan synthase** (cell wall) |
| **Flucytosine** | Converted to 5-FU; DNA/RNA synthesis |
| **Griseofulvin** | **Microtubules** (mitosis) |

> Amphotericin B binds ergosterol and makes pores; watch kidneys, potassium and magnesium.', '{"0": "14α-demethylase is the target of azoles such as fluconazole and voriconazole.\n\n**Would be correct if** the drug were **fluconazole**, which can raise liver enzymes and prolong QT.", "2": "β-glucan synthase is inhibited by echinocandins such as caspofungin.\n\n**Would be correct if** the drug were **caspofungin** used for invasive candidiasis.", "3": "Squalene epoxidase is the target of terbinafine.\n\n**Would be correct if** the drug were **terbinafine** for nail onychomycosis.", "4": "Disruption of microtubules is how griseofulvin works.\n\n**Would be correct if** the drug were **griseofulvin** for tinea capitis in a child."}'),
  ('MIC-0086', 'Microbiology', 'Mycology', 'Candida', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A yeast isolated from a blood culture is incubated in human serum at 37 °C for 2 hours. Short filaments without constriction at their origin grow out from the cells. Which organism is identified by this test?', '["Cryptococcus neoformans", "Candida glabrata", "Candida albicans", "Malassezia furfur", "Histoplasma capsulatum"]', 2, 2, 'The **germ tube test** identifies **Candida albicans** (and the closely related C. dubliniensis): in serum at 37 °C it forms **germ tubes** within 2 to 3 hours.

## Candida albicans
- Yeast, **pseudohyphae** and true hyphae
- **Chlamydospores** on cornmeal agar
- Normal flora of mouth, gut and vagina

| Disease | Setting |
|---|---|
| **Oral thrush** | Infants, **inhaled steroids**, HIV, antibiotics |
| **Oesophagitis** | HIV (AIDS-defining) |
| **Vulvovaginitis** | Pregnancy, diabetes, antibiotics; thick white discharge |
| **Candidaemia** | **Central lines**, TPN, ICU, neutropenia |
| Endocarditis | IV drug users, prosthetic valves |

## Treatment
Topical azoles or nystatin (mucosal), **fluconazole**, **echinocandins** for candidaemia (remove the line).

**C. glabrata** and **C. krusei** are often **fluconazole-resistant**; **C. auris** is multidrug-resistant.

> Germ tube positive yeast = Candida albicans.', '{"0": "Cryptococcus is an encapsulated yeast that does not form germ tubes; it is urease positive.\n\n**Would be correct if** India ink showed **haloed yeasts** in CSF from an AIDS patient.", "1": "Candida glabrata does not form germ tubes or pseudohyphae and is often fluconazole-resistant.\n\n**Would be correct if** the question asked which **germ-tube-negative** Candida shows reduced azole susceptibility.", "3": "Malassezia causes pityriasis versicolor and needs lipid to grow.\n\n**Would be correct if** skin scrapings showed **short hyphae and round yeasts** (spaghetti and meatballs).", "4": "Histoplasma is a dimorphic fungus that is a yeast inside macrophages in tissue.\n\n**Would be correct if** a patient exposed to **bat or bird droppings** had pneumonia with small intracellular yeasts."}'),
  ('MIC-0087', 'Microbiology', 'Mycology', 'Dermatophytes', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 7-year-old boy has a scaly, itchy patch of hair loss on the scalp with broken hairs. Under Wood''s lamp the infected hairs fluoresce green. What is the appropriate treatment?', '["Topical clotrimazole cream alone", "Oral griseofulvin or terbinafine for several weeks", "Oral nystatin", "Topical corticosteroid", "Oral fluconazole for 1 day"]', 1, 1, 'This is **tinea capitis**, a dermatophyte infection of the **hair shaft**. Topical treatment cannot reach the hair follicle, so **systemic** therapy is required: **griseofulvin** (6 to 8 weeks) or **terbinafine** (4 weeks).

## Dermatophytes
| Genus | Infects |
|---|---|
| **Trichophyton** | Skin, hair, nails |
| **Microsporum** | Skin, **hair** (Wood''s lamp **green** fluorescence) |
| **Epidermophyton** | Skin, nails (**not hair**) |

They digest **keratin** and stay in the dead outer layer.

## Diagnosis
**KOH mount** of scrapings: branching septate hyphae. Culture on **Sabouraud agar**.

## Treatment
| Site | Treatment |
|---|---|
| Body, groin, feet (limited) | **Topical** azoles or terbinafine |
| **Scalp (capitis)** | **Oral** griseofulvin or terbinafine |
| **Nails** | **Oral terbinafine** for months |

> Tinea capitis always needs oral treatment.', '{"0": "Topical creams do not penetrate the hair follicle and fail in tinea capitis.\n\n**Would be correct if** the child had a small patch of **tinea corporis** on the arm.", "2": "Nystatin is not absorbed from the gut and has no use against dermatophytes.\n\n**Would be correct if** an infant had **oral thrush** (nystatin suspension).", "3": "Steroids worsen fungal infection and can cause a kerion or tinea incognito.\n\n**Would be correct if** the patch were **seborrhoeic dermatitis** or psoriasis rather than fungal.", "4": "A single dose of fluconazole treats uncomplicated vaginal candidiasis, not tinea capitis.\n\n**Would be correct if** an adult woman had **uncomplicated vulvovaginal candidiasis**."}'),
  ('MIC-0088', 'Microbiology', 'Mycology', 'Superficial mycoses', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 20-year-old man in summer has multiple light-coloured, finely scaly patches on the upper back and chest that do not tan. KOH mount of skin scrapings shows short curved hyphae with clusters of round yeast cells. What is the cause?', '["Malassezia furfur", "Trichophyton rubrum", "Candida albicans", "Sporothrix schenckii", "Hortaea werneckii"]', 0, 0, 'This is **pityriasis (tinea) versicolor**, a superficial infection by the lipophilic yeast **Malassezia furfur** (M. globosa). It produces **azelaic acid**, which inhibits melanin production, giving **hypopigmented** patches, especially after sun exposure; hyperpigmented forms also occur.

## Key points
- **Hot, humid** weather, sweating, oily skin
- **KOH**: **spaghetti and meatballs** (short hyphae + yeasts)
- **Wood''s lamp**: yellow-green fluorescence
- Treatment: **selenium sulfide** or **ketoconazole shampoo**, topical azoles; oral itraconazole/fluconazole if extensive

Malassezia also causes **seborrhoeic dermatitis** and line sepsis in neonates on **lipid infusions**.

> Spaghetti and meatballs on KOH = pityriasis versicolor (Malassezia).', '{"1": "Trichophyton rubrum causes tinea corporis, pedis and nail infection with scaly annular red plaques.\n\n**Would be correct if** the lesions were **ring-shaped, red and itchy** with an active edge.", "2": "Candida causes red moist lesions in skin folds with satellite pustules.\n\n**Would be correct if** an obese diabetic had **red macerated patches in the groin** with satellite lesions.", "3": "Sporothrix causes nodules spreading along lymphatics after a thorn injury.\n\n**Would be correct if** a gardener had **ulcerating nodules ascending the arm**.", "4": "Hortaea werneckii causes tinea nigra: painless brown-black patches on palms.\n\n**Would be correct if** the patient had a **dark patch on the palm** mistaken for melanoma."}'),
  ('MIC-0089', 'Microbiology', 'Mycology', 'Subcutaneous mycoses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 45-year-old barefoot farmer from rural Sindh has a painless swollen foot that has slowly enlarged over 3 years, with multiple sinuses discharging black granules. X-ray shows bone destruction. What is the diagnosis?', '["Chronic pyogenic osteomyelitis", "Chromoblastomycosis", "Sporotrichosis", "Eumycetoma (Madura foot)", "Lymphatic filariasis"]', 3, 3, '**Mycetoma** is a chronic subcutaneous infection that follows **thorn or soil inoculation** of the foot. Its triad is **painless swelling, multiple sinuses, and grains (granules)** in the discharge. It spreads to **bone**.

## Two types
| Feature | **Eumycetoma** (fungal) | **Actinomycetoma** (bacterial) |
|---|---|---|
| Cause | Madurella mycetomatis and others | Nocardia, Actinomadura, Streptomyces |
| Grains | Often **black** | **White, yellow or red** |
| Progress | Slower | Faster, more bone involvement |
| Treatment | **Itraconazole** + surgery | **Co-trimoxazole**, amikacin |

Diagnosis: **grain microscopy, culture, histology**; deep biopsy.

> Painless swollen foot + sinuses + black grains = eumycetoma.', '{"0": "Pyogenic osteomyelitis is usually painful with pus but no grains.\n\n**Would be correct if** a patient had a **painful, hot** limb with pus and Staph aureus on culture.", "1": "Chromoblastomycosis causes warty, cauliflower-like plaques with copper-coloured sclerotic (Medlar) bodies.\n\n**Would be correct if** the lesion were a **verrucous plaque** without sinuses, showing **muriform cells**.", "2": "Sporotrichosis causes nodules along lymphatics after a rose thorn injury.\n\n**Would be correct if** a **gardener** had a hand ulcer with a **chain of nodules** up the arm.", "4": "Filariasis causes lymphoedema and elephantiasis without sinuses or grains.\n\n**Would be correct if** both legs were **swollen and thickened** with nocturnal microfilariae in blood."}'),
  ('MIC-0090', 'Microbiology', 'Mycology', 'Antifungal drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 50-year-old man has thickened, yellow, crumbly toenails. Nail clippings grow Trichophyton rubrum. Which drug is first line, and what does it inhibit?', '["Griseofulvin, which inhibits squalene epoxidase", "Fluconazole, which binds ergosterol to form pores", "Nystatin, which inhibits β-glucan synthase", "Caspofungin, which inhibits 14α-demethylase", "Terbinafine, which inhibits squalene epoxidase"]', 0, 4, '**Onychomycosis** due to dermatophytes is best treated with **oral terbinafine** (6 weeks for fingernails, 12 weeks for toenails). It is **fungicidal** and concentrates in **keratin**.

## Mechanism
```flow
Squalene -> (squalene epoxidase: blocked by terbinafine) -> lanosterol -> (14α-demethylase: blocked by azoles) -> ergosterol
```
Blocking squalene epoxidase causes **toxic squalene build-up** and ergosterol deficiency.

## Side effects of terbinafine
Hepatotoxicity (check LFTs), taste disturbance, rash.

## Drug-target matches
| Drug | Target |
|---|---|
| **Terbinafine** | **Squalene epoxidase** |
| Azoles | 14α-demethylase |
| Amphotericin, nystatin | Bind ergosterol (pores) |
| Echinocandins | β-glucan synthase |
| Griseofulvin | Microtubules |

> Nail dermatophyte = oral terbinafine (squalene epoxidase).', '{"0": "Griseofulvin acts on microtubules, not squalene epoxidase, and is less effective for nails.\n\n**Would be correct if** the question asked about first-line treatment of **Microsporum tinea capitis** in a child.", "1": "Fluconazole inhibits 14α-demethylase; it does not bind ergosterol to form pores.\n\n**Would be correct if** the drug described were **amphotericin B**, which binds ergosterol.", "2": "Nystatin binds ergosterol; it does not inhibit glucan synthase and is not absorbed orally.\n\n**Would be correct if** the question asked about a **topical or swish-and-swallow** drug for oral thrush.", "3": "Caspofungin inhibits β-glucan synthase, not 14α-demethylase, and is not used for nails.\n\n**Would be correct if** the question asked about an IV drug for **candidaemia** in an ICU patient."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0091', 'Microbiology', 'Mycology', 'Dimorphic fungi', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A man who cleaned out an old bird roost and a bat-infested cave develops fever, cough and hilar lymphadenopathy. Biopsy shows tiny oval yeasts packed inside macrophages. The fungus grows as a mould at 25 °C and a yeast at 37 °C. What is the organism?', '["Blastomyces dermatitidis", "Coccidioides immitis", "Histoplasma capsulatum", "Cryptococcus neoformans", "Aspergillus fumigatus"]', 2, 2, '**Histoplasma capsulatum** is a **dimorphic fungus** found in soil enriched by **bird and bat droppings**. Inhaled spores convert to small (2 to 4 µm) **yeasts that live inside macrophages**.

## Dimorphism
**"Mould in the cold, yeast in the heat"**: mould in the environment (25 °C), yeast in tissue (37 °C).

## Dimorphic fungi compared
| Fungus | Exposure | Tissue form |
|---|---|---|
| **Histoplasma** | **Bird/bat droppings, caves** | Tiny **intracellular** yeasts |
| **Blastomyces** | Soil, rotting wood | Large yeast, **broad-based budding** |
| **Coccidioides** | Desert dust (SW USA) | **Spherules** with endospores |
| **Paracoccidioides** | Latin America | **Ship''s wheel** budding |
| **Sporothrix** | Rose thorns | Cigar-shaped yeast |
| **Talaromyces marneffei** | SE Asia, HIV | Yeast with central septum |

## Histoplasmosis
Usually mild; disseminated disease in **AIDS** (hepatosplenomegaly, pancytopenia, oral ulcers). Treatment: **itraconazole**; **amphotericin B** for severe disease. **Urine antigen** is useful.

> Bird/bat droppings + intracellular yeasts in macrophages = Histoplasma.', '{"0": "Blastomyces is a large yeast with broad-based budding, linked to soil and rotting wood.\n\n**Would be correct if** biopsy showed **large thick-walled yeasts with broad-based buds** and verrucous skin lesions.", "1": "Coccidioides forms spherules with endospores and is linked to desert dust.\n\n**Would be correct if** the patient had visited a **desert region** and tissue showed **spherules**.", "3": "Cryptococcus is a monomorphic encapsulated yeast, not dimorphic, linked to pigeon droppings.\n\n**Would be correct if** an AIDS patient had **meningitis** with haloed yeasts on India ink.", "4": "Aspergillus grows only as hyphae in tissue and is not dimorphic.\n\n**Would be correct if** biopsy showed **septate hyphae branching at acute angles**."}'),
  ('MIC-0092', 'Microbiology', 'Mycology', 'Candida', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A patient in the ICU on total parenteral nutrition through a central venous catheter and broad-spectrum antibiotics develops fever. Blood cultures grow Candida albicans. Apart from removing the catheter, which treatment is first line?', '["Oral nystatin", "Topical clotrimazole", "Griseofulvin", "No treatment if the patient improves after line removal", "An echinocandin such as caspofungin"]', 0, 4, '**Candidaemia** is linked to **central lines, TPN, broad-spectrum antibiotics, abdominal surgery and neutropenia**. Current guidelines give an **echinocandin** (caspofungin, micafungin, anidulafungin) first, then step down to **fluconazole** if the isolate is susceptible and the patient is stable.

## Essentials of candidaemia care
- **Remove the central line**
- **Ophthalmology review** (Candida endophthalmitis)
- **Echocardiography** if persistent candidaemia
- Treat for **14 days after the first negative blood culture**
- **Never ignore** Candida in a blood culture; it is never a contaminant

## Echinocandins
- Inhibit **β-(1,3)-D-glucan synthase** (cell wall)
- IV only; few side effects
- **No activity against Cryptococcus or Mucorales**

> Candida in blood: remove the line + echinocandin + eye check.', '{"0": "Oral nystatin is not absorbed and treats only gut or oral mucosal Candida.\n\n**Would be correct if** an infant had **oral thrush**.", "1": "Topical agents cannot treat bloodstream infection.\n\n**Would be correct if** the patient had **intertrigo** (Candida in skin folds).", "2": "Griseofulvin is for dermatophytes and has no activity against Candida.\n\n**Would be correct if** a child had **tinea capitis**.", "3": "Candidaemia always needs systemic antifungal treatment because of the risk of metastatic infection such as endophthalmitis.\n\n**Would be correct if** the question asked about a **coagulase-negative staphylococcus** in a single culture bottle, which may be a contaminant."}'),
  ('MIC-0093', 'Microbiology', 'Mycology', 'Superficial mycoses', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A farmer was scratched in the eye by a plant stalk while harvesting wheat. Ten days later he has a painful red eye with a dry-looking corneal ulcer with feathery edges and satellite lesions. What is the most likely cause and first-line topical drug?', '["Bacterial keratitis due to Pseudomonas; ciprofloxacin drops", "Herpes simplex keratitis; aciclovir ointment", "Filamentous fungal keratitis (Fusarium or Aspergillus); natamycin eye drops", "Acanthamoeba keratitis; chlorhexidine drops", "Adenoviral conjunctivitis; artificial tears"]', 2, 2, '**Fungal keratitis** follows **vegetable matter injury** in agricultural workers in hot climates such as Pakistan. Filamentous fungi (**Fusarium**, **Aspergillus**) are most common. Typical signs: **dry, raised ulcer with feathery (serrated) margins, satellite lesions** and sometimes an endothelial plaque or hypopyon.

## Diagnosis
Corneal scraping: **KOH or calcofluor white**, culture on Sabouraud agar.

## Treatment
| Agent | Use |
|---|---|
| **Natamycin 5%** | **First line for filamentous fungi** |
| Voriconazole | Alternative / deep infection |
| Amphotericin B drops | **Candida** (yeast) keratitis |
| **Avoid steroids** | Worsen fungal keratitis |

## Keratitis comparison
| Cause | Clue |
|---|---|
| **Fungal** | Plant injury, feathery edges, satellites |
| **Pseudomonas** | **Contact lens**, rapid, suppurative |
| **HSV** | **Dendritic** ulcer |
| **Acanthamoeba** | Contact lens + **tap water**, **ring infiltrate**, severe pain |

> Plant injury + feathery ulcer + satellites = fungal keratitis: natamycin.', '{"0": "Pseudomonas keratitis is typically in contact lens wearers and progresses rapidly with copious discharge.\n\n**Would be correct if** a **soft contact lens wearer** had a rapidly enlarging ulcer with heavy mucopurulent discharge.", "1": "HSV keratitis produces a branching dendritic ulcer stained with fluorescein.\n\n**Would be correct if** the ulcer was **dendritic** with reduced corneal sensation.", "3": "Acanthamoeba keratitis occurs in contact lens wearers exposed to tap or pool water, with pain out of proportion and a ring infiltrate.\n\n**Would be correct if** the patient **rinsed lenses in tap water** and had a **ring-shaped** infiltrate.", "4": "Adenoviral conjunctivitis causes a watery red eye without a corneal ulcer after trauma.\n\n**Would be correct if** both eyes were **watery** with preauricular nodes during an outbreak."}'),
  ('MIC-0094', 'Microbiology', 'Mycology', 'Aspergillus', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 60-year-old man with old, healed pulmonary tuberculosis presents with recurrent haemoptysis. CT shows a mobile, round mass inside a right upper lobe cavity with a crescent of air around it. Serum Aspergillus IgG is strongly positive. What is the definitive treatment if haemoptysis is massive?', '["Surgical resection (or bronchial artery embolisation as a bridge)", "Oral prednisolone", "Intravenous co-trimoxazole", "Restart anti-tuberculosis therapy", "Inhaled salbutamol"]', 0, 0, 'This is an **aspergilloma (fungus ball)**, a mass of Aspergillus hyphae growing in a **pre-existing cavity**, most often from **old TB**. The fungus does not invade tissue but erodes vessels in the cavity wall, causing **haemoptysis**, which can be **massive and fatal**.

## Imaging
**Air crescent (Monod) sign**: mobile ball that shifts with posture.

## Treatment
| Situation | Treatment |
|---|---|
| No symptoms | Observe |
| **Massive haemoptysis** | **Bronchial artery embolisation**, then **surgical resection** (definitive) |
| Unfit for surgery | Itraconazole / voriconazole; intracavitary amphotericin |

Systemic antifungals penetrate the ball poorly.

> Old TB cavity + fungal ball + haemoptysis = aspergilloma: embolise and resect.', '{"1": "Steroids treat ABPA, not an aspergilloma, and may encourage invasion.\n\n**Would be correct if** an **asthmatic** had high IgE, eosinophilia and central bronchiectasis (ABPA).", "2": "Co-trimoxazole treats Pneumocystis and Nocardia, not Aspergillus.\n\n**Would be correct if** an **immunosuppressed** patient had a **Nocardia** lung abscess with brain lesions.", "3": "The TB is healed; the haemoptysis is from the fungus ball in the residual cavity.\n\n**Would be correct if** sputum showed **acid-fast bacilli** or GeneXpert was positive, indicating active TB.", "4": "Bronchodilators do not stop bleeding from a fungal ball.\n\n**Would be correct if** the patient had an **acute asthma** attack with wheeze."}'),
  ('MIC-0095', 'Microbiology', 'Mycology', 'Antifungal drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A kidney transplant recipient taking tacrolimus is started on oral voriconazole for invasive aspergillosis. A few days later his tacrolimus level is very high and creatinine is rising. What explains this?', '["Voriconazole induces CYP3A4", "Voriconazole displaces tacrolimus from albumin", "Voriconazole blocks tacrolimus absorption", "Voriconazole inhibits CYP3A4, reducing tacrolimus metabolism", "Voriconazole directly causes acute tubular necrosis"]', 3, 3, '**Azoles inhibit fungal 14α-demethylase (a CYP450 enzyme)** and also inhibit **human CYP450 enzymes**, especially **CYP3A4**. Drugs metabolised by CYP3A4, such as **tacrolimus, ciclosporin, sirolimus, warfarin, statins, some antiretrovirals**, accumulate. Levels must be monitored and doses reduced.

## Azole comparison
| Azole | Use | Note |
|---|---|---|
| **Fluconazole** | Candida, Cryptococcus | Good CSF penetration, renal excretion |
| **Itraconazole** | Dimorphic fungi, nails, ABPA | Negative inotrope (avoid in heart failure) |
| **Voriconazole** | **Invasive aspergillosis** (first line) | **Visual disturbance**, photosensitivity, hepatotoxicity |
| **Posaconazole / isavuconazole** | Broad, including **Mucorales** | |
| **Ketoconazole** | Mostly topical now | Blocks steroid synthesis (**gynaecomastia**), hepatotoxic |

> Azoles inhibit CYP3A4: watch calcineurin inhibitors, warfarin and statins.', '{"0": "Voriconazole inhibits, not induces, CYP3A4; induction would lower tacrolimus levels.\n\n**Would be correct if** the drug were **rifampicin**, which induces CYP3A4 and causes transplant rejection.", "1": "Protein-binding displacement causes only brief changes and is not the main azole interaction.\n\n**Would be correct if** the question asked about a short-lived rise in **free phenytoin** with valproate.", "2": "Reduced absorption would lower, not raise, tacrolimus levels.\n\n**Would be correct if** the question asked why **antacids** reduce **itraconazole capsule** absorption (needs acid).", "4": "The rise in creatinine is from tacrolimus toxicity, not direct voriconazole nephrotoxicity.\n\n**Would be correct if** the drug were **amphotericin B**, which is directly nephrotoxic."}'),
  ('MIC-0096', 'Microbiology', 'Mycology', 'Candida', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 40-year-old woman with asthma uses a high-dose inhaled corticosteroid without a spacer. She has soreness of the mouth with white plaques on the tongue and palate that can be scraped off, leaving a red base. What advice best prevents recurrence?', '["Rinse the mouth with water after each inhaler use and use a spacer", "Stop the inhaled corticosteroid permanently", "Take long-term oral fluconazole", "Use antibacterial mouthwash only", "Switch to oral prednisolone"]', 0, 0, 'This is **oral candidiasis (thrush)**. Inhaled steroids deposited in the mouth reduce local immunity. Plaques that **scrape off leaving a red base** are typical (unlike leukoplakia, which does not scrape off).

## Prevention and treatment
- **Rinse and spit** after each dose
- **Spacer device** reduces oral deposition
- Treat with **nystatin suspension** or **miconazole gel**; fluconazole if severe

## Risk factors for oral thrush
Infants, dentures, **inhaled steroids**, **antibiotics**, **diabetes**, **HIV**, chemotherapy, xerostomia.

## Oral white lesions
| Lesion | Scrapes off? | Cause |
|---|---|---|
| **Pseudomembranous candidiasis** | **Yes** | Candida |
| **Oral hairy leukoplakia** | **No**, lateral tongue | **EBV** in HIV |
| Leukoplakia | No | Premalignant (tobacco) |

> Inhaled steroid thrush: rinse, spacer, topical antifungal.', '{"1": "Her asthma needs the inhaled steroid; thrush is preventable and does not require stopping it.\n\n**Would be correct if** the question asked about a drug with **no clear indication** causing side effects.", "2": "Long-term systemic antifungals cause resistance and interactions and are unnecessary.\n\n**Would be correct if** an **HIV patient** had frequent severe recurrences awaiting immune recovery.", "3": "Antibacterial mouthwash does not treat fungal infection and can upset normal flora.\n\n**Would be correct if** the problem were **gingivitis** with plaque bacteria.", "4": "Oral steroids have far more systemic side effects and also predispose to infection.\n\n**Would be correct if** she had an **acute severe asthma exacerbation** needing a short oral course."}'),
  ('MIC-0097', 'Microbiology', 'Mycology', 'Candida', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 28-year-old woman at 30 weeks of pregnancy has vulval itching and a thick, white, curd-like vaginal discharge without odour. Vaginal pH is 4.2. Which treatment is appropriate?', '["Oral fluconazole", "Oral metronidazole", "Topical clotrimazole pessary for 7 days", "Oral doxycycline", "No treatment; it is normal in pregnancy"]', 2, 2, 'This is **vulvovaginal candidiasis**, common in **pregnancy** (high oestrogen, glycogen), diabetes and after antibiotics. **Normal pH (≤ 4.5)** and **curd-like discharge** without odour are typical.

In pregnancy, **topical azoles** (clotrimazole or miconazole) for **7 days** are used. **Oral fluconazole is avoided** because of possible fetal harm.

## Vaginal discharge compared
| Feature | **Candida** | **Bacterial vaginosis** | **Trichomonas** |
|---|---|---|---|
| Discharge | Thick white **curd** | Thin grey, **fishy** | Frothy **yellow-green** |
| pH | **≤ 4.5** | > 4.5 | > 4.5 |
| Itch | **Marked** | Little | Yes, strawberry cervix |
| Microscopy | Hyphae, budding yeast | **Clue cells** | **Motile trichomonads** |
| Treatment | **Azoles** | Metronidazole | Metronidazole (treat partner) |

> Curd discharge + itch + normal pH = Candida; in pregnancy use topical azoles.', '{"0": "Oral fluconazole is avoided in pregnancy because of possible fetal effects.\n\n**Would be correct if** she were **not pregnant**: a single 150 mg dose of fluconazole is standard.", "1": "Metronidazole treats bacterial vaginosis and trichomoniasis, not Candida.\n\n**Would be correct if** the discharge were **thin, grey and fishy** with clue cells.", "3": "Doxycycline treats chlamydia and is contraindicated in pregnancy.\n\n**Would be correct if** a non-pregnant woman had **chlamydial cervicitis**.", "4": "Symptomatic candidiasis should be treated even in pregnancy.\n\n**Would be correct if** she had only **normal physiological discharge** without itch or curd."}'),
  ('MIC-0098', 'Microbiology', 'Mycology', 'General mycology', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A laboratory wants a medium that favours fungal growth while suppressing most bacteria. Which feature of Sabouraud dextrose agar makes it suitable?', '["Low pH (around 5.6) with high glucose concentration", "High pH with bile salts", "Added tellurite", "Blood and NAD supplements", "Thiosulfate citrate bile salts sucrose"]', 0, 0, '**Sabouraud dextrose agar (SDA)** has a **low pH (about 5.6)** and **high glucose (dextrose)**, which favours fungi and inhibits many bacteria. Antibiotics (**chloramphenicol, gentamicin**) and **cycloheximide** can be added to suppress bacteria and saprophytic moulds.

## Fungal structure vs bacteria
| Feature | Fungi | Bacteria |
|---|---|---|
| Cell type | **Eukaryotic** | Prokaryotic |
| Membrane sterol | **Ergosterol** | None |
| Cell wall | **Chitin, glucan, mannan** | Peptidoglycan |

## Lab methods
| Test | Use |
|---|---|
| **KOH mount** | Dissolves keratin to show hyphae |
| **Calcofluor white** | Fluorescent stain of chitin |
| **India ink** | Cryptococcal capsule |
| **Lactophenol cotton blue** | Mount for mould morphology |
| **GMS (silver) and PAS** | Fungi in tissue |

> SDA: acidic pH + high sugar = selects fungi.', '{"1": "High pH with bile salts describes media for enteric bacteria such as Vibrio or MacConkey-type agars.\n\n**Would be correct if** the question asked about media favouring **alkaline-tolerant Vibrio**.", "2": "Tellurite is used to select Corynebacterium diphtheriae (black colonies).\n\n**Would be correct if** the question asked about culturing **diphtheria** from a throat swab.", "3": "Blood and NAD (factors X and V) are needed for Haemophilus influenzae.\n\n**Would be correct if** the question asked about culturing **Haemophilus** on chocolate agar.", "4": "TCBS is selective for Vibrio cholerae (yellow colonies).\n\n**Would be correct if** the question asked about isolating **cholera** from rice-water stool."}'),
  ('MIC-0099', 'Microbiology', 'Mycology', 'Antifungal drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Flucytosine is never given alone for cryptococcal meningitis and is combined with amphotericin B. Which statement explains how it works and why it is combined?', '["It binds ergosterol; it is too toxic alone", "It inhibits β-glucan synthase; it cannot enter the CSF", "It inhibits squalene epoxidase; it is fungistatic", "It inhibits microtubules; it is poorly absorbed", "It is converted by fungal cytosine deaminase to 5-fluorouracil; resistance develops rapidly when used alone"]', 0, 4, '**Flucytosine (5-FC)** enters fungal cells via **cytosine permease** and is converted by **cytosine deaminase** (absent in human cells) into **5-fluorouracil**, which inhibits **thymidylate synthase** and disrupts RNA. Resistance appears quickly with monotherapy, so it is combined with **amphotericin B** (which also helps entry by damaging membranes). It penetrates **CSF** well.

## Toxicity
**Bone marrow suppression** (especially with renal impairment), hepatotoxicity, GI upset. Monitor levels and blood counts.

```flow
Flucytosine -> cytosine permease -> cytosine deaminase -> 5-FU -> inhibits thymidylate synthase -> no DNA/RNA synthesis
```

> Flucytosine becomes 5-FU inside fungi; combine to prevent resistance; watch marrow.', '{"0": "Binding ergosterol is the action of amphotericin B and nystatin.\n\n**Would be correct if** the question asked about **amphotericin B** mechanism.", "1": "β-glucan synthase inhibition is the action of echinocandins, which also have no anti-cryptococcal activity.\n\n**Would be correct if** the question asked about **caspofungin** and why it fails in cryptococcal disease.", "2": "Squalene epoxidase inhibition is how terbinafine works.\n\n**Would be correct if** the question asked about **terbinafine** for nail infections.", "3": "Microtubule inhibition is how griseofulvin works.\n\n**Would be correct if** the question asked about **griseofulvin** for tinea capitis."}'),
  ('MIC-0100', 'Microbiology', 'Mycology', 'Pneumocystis', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old woman with HIV has a CD4 count of 150 cells/µL and starts antiretroviral therapy. She has no symptoms. Which prophylaxis is indicated, and against which organisms?', '["Fluconazole, against Cryptococcus and Candida", "Co-trimoxazole, against Pneumocystis and Toxoplasma", "Azithromycin, against Mycobacterium avium complex", "Isoniazid, against Toxoplasma", "Ganciclovir, against CMV"]', 1, 1, 'At **CD4 < 200**, HIV patients need **co-trimoxazole** prophylaxis against **Pneumocystis jirovecii**. The same drug also protects against **Toxoplasma** (needed when CD4 < 100 and Toxoplasma IgG positive) and some bacterial infections.

## Opportunistic infections by CD4 count
| CD4 (cells/µL) | Infections | Prophylaxis |
|---|---|---|
| **< 200** | **Pneumocystis** | **Co-trimoxazole** |
| **< 100** | **Toxoplasma**, Cryptococcus | Co-trimoxazole; CrAg screening |
| **< 50** | **MAC, CMV retinitis** | Azithromycin in some settings; CMV checks |
| Any | **TB** | **Isoniazid preventive therapy** |

Prophylaxis stops when CD4 stays **> 200 for 3 months** on ART.

> CD4 < 200: start co-trimoxazole (PCP ± toxoplasma).', '{"0": "Routine fluconazole prophylaxis is not recommended; CrAg screening at low CD4 counts is used instead.\n\n**Would be correct if** she had a **positive serum CrAg** without meningitis (pre-emptive fluconazole).", "2": "MAC prophylaxis is only considered at CD4 < 50, and many guidelines skip it if ART is started.\n\n**Would be correct if** her CD4 count were **below 50** and ART could not be started promptly.", "3": "Isoniazid prevents tuberculosis, not toxoplasmosis.\n\n**Would be correct if** the question asked about **TB preventive therapy**, which is offered to people with HIV regardless of CD4.", "4": "Ganciclovir is not given as routine CMV prophylaxis in HIV.\n\n**Would be correct if** she had active **CMV retinitis** (treatment) or was a **transplant** recipient at high CMV risk."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0081' AND 'MIC-0100';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
