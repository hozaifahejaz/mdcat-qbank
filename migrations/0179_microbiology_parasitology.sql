-- PGET Paper I and FCPS Part 1: Microbiology, Parasitology, 20 questions (MIC-0101 to MIC-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0101', 'Microbiology', 'Parasitology', 'Malaria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 26-year-old man from Karachi has fever for 5 days. He is now confused, jaundiced and passing dark urine. Blood film shows ring forms in 8% of red cells, many cells with two rings and some banana-shaped gametocytes. What is the drug of choice?', '["Oral chloroquine", "Oral primaquine", "Intravenous artesunate", "Oral doxycycline alone", "Intravenous quinine is the only option"]', 2, 2, 'This is **severe falciparum malaria**: impaired consciousness (**cerebral malaria**), jaundice, **haemoglobinuria**, and **parasitaemia > 5%** (by WHO, > 10% in some settings; > 2% in non-immune travellers). **Banana-shaped (crescent) gametocytes** and **multiple rings per cell** are typical of **P. falciparum**.

**IV artesunate** is the drug of choice (lower mortality than quinine), followed by a full oral **artemisinin-based combination therapy (ACT)**.

## Why falciparum is dangerous
- Infects **red cells of all ages** (high parasitaemia)
- **PfEMP1** knobs make infected cells stick to endothelium (**cytoadherence**) in brain, kidney, placenta
- **No hypnozoites**, so no relapses

## Features of severe malaria
Cerebral malaria, severe anaemia, **hypoglycaemia** (also from quinine), acidosis, AKI, ARDS, shock, bleeding.

> Severe falciparum malaria: IV artesunate, then a full ACT course.', '{"0": "P. falciparum in Pakistan is largely chloroquine-resistant, and oral drugs are not suitable for severe disease.\n\n**Would be correct if** a patient had **uncomplicated P. vivax** malaria in an area without chloroquine resistance.", "1": "Primaquine kills hypnozoites and gametocytes but does not treat the blood-stage of severe malaria.\n\n**Would be correct if** the question asked about **radical cure of vivax** after G6PD testing, or a single low dose to block falciparum transmission.", "3": "Doxycycline is a slow-acting partner drug and never used alone for severe malaria.\n\n**Would be correct if** the question asked about **malaria chemoprophylaxis** for a traveller.", "4": "Quinine is an alternative only if artesunate is unavailable; it is inferior and causes hypoglycaemia and cinchonism.\n\n**Would be correct if** **artesunate were not available** in the hospital."}'),
  ('MIC-0102', 'Microbiology', 'Parasitology', 'Malaria', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 30-year-old woman treated with chloroquine for Plasmodium vivax malaria 3 months ago now has a recurrence of fever with vivax parasites in her blood. She had no further mosquito exposure. Which drug should have been added to prevent this, and what must be tested first?', '["Artesunate; liver function", "Mefloquine; ECG", "Atovaquone-proguanil; renal function", "Quinine; blood glucose", "Primaquine (or tafenoquine); G6PD activity"]', 0, 4, '**P. vivax** and **P. ovale** form dormant liver stages called **hypnozoites** that cause **relapses** weeks to months later. Blood-stage drugs (chloroquine, ACTs) do not kill them. **Primaquine** (14 days) or single-dose **tafenoquine** gives **radical cure**.

Both cause **haemolysis in G6PD deficiency**, so **G6PD testing** is essential first. They are avoided in **pregnancy** (fetal G6PD unknown).

## Plasmodium species
| Species | Hypnozoites | Cycle | Notes |
|---|---|---|---|
| **falciparum** | No | 48 h (irregular) | Severe, all red cells, banana gametocytes |
| **vivax** | **Yes** | 48 h (tertian) | **Young red cells**, Schüffner dots, **Duffy antigen** |
| **ovale** | **Yes** | 48 h | Oval cells, fimbriated |
| **malariae** | No | **72 h (quartan)** | **Nephrotic syndrome**, band forms |
| **knowlesi** | No | 24 h | Monkeys, SE Asia |

> Vivax/ovale relapse from hypnozoites: add primaquine after G6PD test.', '{"0": "Artesunate treats blood stages but does not kill hypnozoites.\n\n**Would be correct if** the question asked about treatment of **severe malaria**.", "1": "Mefloquine is a blood schizonticide used for prophylaxis and does not prevent relapse; it can cause neuropsychiatric effects.\n\n**Would be correct if** the question asked about **weekly prophylaxis** for a traveller to a chloroquine-resistant area.", "2": "Atovaquone-proguanil acts on blood and early liver stages but not on hypnozoites.\n\n**Would be correct if** the question asked about **short-trip prophylaxis** taken for a week after return.", "3": "Quinine treats blood stages and does not prevent relapse.\n\n**Would be correct if** the question asked about a second-line drug for **severe malaria** when artesunate is unavailable."}'),
  ('MIC-0103', 'Microbiology', 'Parasitology', 'Intestinal protozoa', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 35-year-old man has 10 days of high fever and right upper quadrant pain referred to the right shoulder. He had bloody diarrhoea 2 months ago. Ultrasound shows a single large hypoechoic lesion in the right lobe of the liver. Serology for Entamoeba histolytica is positive. What is the treatment?', '["Metronidazole followed by a luminal agent such as diloxanide furoate or paromomycin", "Metronidazole alone", "Albendazole", "Immediate open surgical drainage", "Praziquantel"]', 0, 0, 'This is an **amoebic liver abscess**. Trophozoites of **Entamoeba histolytica** invade the colon (flask-shaped ulcers) and reach the liver via the **portal vein**, usually the **right lobe**. The pus is classically **anchovy sauce**.

## Treatment
1. **Metronidazole** (or tinidazole): kills **tissue** trophozoites
2. **Luminal agent** (diloxanide furoate, paromomycin): clears **cysts in the gut** to prevent relapse and spread
3. Aspiration only if large, left lobe, about to rupture, or not responding

## E. histolytica
| Feature | Detail |
|---|---|
| Spread | **Cysts** (4 nuclei) in contaminated food/water |
| Colon | **Flask-shaped ulcers**, dysentery |
| Trophozoite | **Ingested red cells** (distinguishes from E. dispar) |
| Liver | Abscess, **right lobe** |
| Diagnosis | **Serology** (liver abscess), stool antigen/PCR |

> Amoebic liver abscess: metronidazole, then a luminal agent.', '{"1": "Metronidazole alone leaves cysts in the bowel lumen, causing relapse and ongoing transmission.\n\n**Would be correct if** the question asked only which drug kills **invasive tissue trophozoites**.", "2": "Albendazole treats helminths such as hydatid disease, not amoebae.\n\n**Would be correct if** ultrasound showed a **cyst with daughter cysts** after contact with dogs.", "3": "Amoebic abscesses usually respond to drugs; surgery is reserved for complications.\n\n**Would be correct if** the abscess had **ruptured into the peritoneum** with peritonitis.", "4": "Praziquantel treats tapeworms and schistosomes.\n\n**Would be correct if** the patient had **schistosomiasis** or **taeniasis**."}'),
  ('MIC-0104', 'Microbiology', 'Parasitology', 'Intestinal protozoa', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A child returning from a trekking trip in northern Pakistan, where he drank stream water, has 2 weeks of foul-smelling, greasy, floating stools, bloating, flatulence and weight loss but no blood in stool. Which organism is the most likely cause?', '["Entamoeba histolytica", "Shigella dysenteriae", "Cryptosporidium parvum", "Giardia lamblia", "Vibrio cholerae"]', 3, 3, '**Giardia lamblia (intestinalis)** attaches to the **duodenal and jejunal** mucosa with its **ventral sucking disc**, causing **malabsorption** with **steatorrhoea**, bloating and weight loss. There is **no invasion**, so no blood. Its cysts resist chlorination and are common in **mountain stream water**.

## Diagnosis
- Stool **antigen** test or PCR (more sensitive than microscopy)
- Microscopy: **pear-shaped, binucleate trophozoite** ("falling leaf" motility); 4-nucleate cysts
- Duodenal aspirate or **string test**

## Treatment
**Metronidazole** or **tinidazole**.

## Risk groups
Hikers, children in day care, **IgA deficiency** and **X-linked agammaglobulinaemia** (chronic giardiasis).

> Stream water + greasy foul stools + no blood = Giardia.', '{"0": "Entamoeba histolytica invades the colon and causes bloody dysentery.\n\n**Would be correct if** the child had **bloody mucoid stools** with abdominal pain.", "1": "Shigella causes acute dysentery with fever and blood, not chronic fatty stools.\n\n**Would be correct if** the child had **high fever and bloody stools** with tenesmus.", "2": "Cryptosporidium causes watery diarrhoea, which is severe and chronic in AIDS.\n\n**Would be correct if** an **HIV patient** had profuse watery diarrhoea and **acid-fast oocysts** in stool.", "4": "Cholera causes profuse rice-water diarrhoea with rapid dehydration, not steatorrhoea.\n\n**Would be correct if** the child had **painless, massive watery diarrhoea** during an outbreak."}'),
  ('MIC-0105', 'Microbiology', 'Parasitology', 'Tissue protozoa', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 25-year-old man from a village in Khyber Pakhtunkhwa has a painless nodule on his cheek that has slowly ulcerated over 3 months into a raised-edge ulcer with a crust. Smears from the edge show small oval bodies with a nucleus and a rod-shaped kinetoplast inside macrophages. What is the vector?', '["Tsetse fly", "Reduviid (triatomine) bug", "Sandfly (Phlebotomus)", "Anopheles mosquito", "Hard tick"]', 2, 2, 'This is **cutaneous leishmaniasis** ("oriental sore", locally "kaal dana"), common in **Khyber Pakhtunkhwa and Balochistan** (L. tropica, L. major). It is spread by the **female sandfly (Phlebotomus)**. The tissue form is the **amastigote** (Leishman-Donovan body) inside macrophages, with a **nucleus and kinetoplast**.

## Leishmaniasis types
| Type | Species | Features |
|---|---|---|
| **Cutaneous** | L. tropica, L. major | Painless ulcer with raised edge ("volcano") |
| Mucocutaneous | L. braziliensis | Nasal septum destruction |
| **Visceral (kala-azar)** | **L. donovani**, L. infantum | Fever, **massive splenomegaly**, pancytopenia, skin darkening |

## Treatment
- Cutaneous: **intralesional or systemic sodium stibogluconate / meglumine antimoniate**, cryotherapy
- Visceral: **liposomal amphotericin B**, miltefosine

## Vectors to remember
| Vector | Disease |
|---|---|
| **Sandfly** | Leishmaniasis |
| Tsetse fly | African sleeping sickness |
| Reduviid bug | Chagas disease |
| Anopheles | Malaria |
| Aedes | Dengue |

> Painless volcano ulcer + amastigotes in macrophages = cutaneous leishmaniasis (sandfly).', '{"0": "The tsetse fly transmits Trypanosoma brucei (African sleeping sickness).\n\n**Would be correct if** a traveller to **Africa** had a chancre, then fever and sleepiness.", "1": "Reduviid (kissing) bugs transmit Trypanosoma cruzi (Chagas disease) in Latin America.\n\n**Would be correct if** a patient from **South America** had cardiomyopathy and megacolon.", "3": "Anopheles transmits malaria, which does not cause skin ulcers.\n\n**Would be correct if** the patient had **cyclical fever** with ring forms in red cells.", "4": "Hard ticks transmit Lyme disease and Crimean-Congo haemorrhagic fever, among others.\n\n**Would be correct if** a livestock worker had **sudden fever and bleeding** around Eid (CCHF)."}'),
  ('MIC-0106', 'Microbiology', 'Parasitology', 'Tissue protozoa', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 34-year-old man with AIDS (CD4 count 60 cells/µL) not on prophylaxis presents with headache, fever, confusion and right-sided weakness. Contrast CT shows multiple ring-enhancing lesions in the basal ganglia. Serum Toxoplasma IgG is positive. What is the best initial management?', '["Immediate brain biopsy", "Pyrimethamine plus sulfadiazine with folinic acid", "Whole-brain radiotherapy", "Amphotericin B", "Albendazole with steroids"]', 1, 1, '**Cerebral toxoplasmosis** is the commonest cause of **multiple ring-enhancing brain lesions** in AIDS (**CD4 < 100**). It is **reactivation** of latent tissue cysts in a seropositive patient.

Treatment is started **empirically**: **pyrimethamine + sulfadiazine**, with **folinic acid (leucovorin)** to prevent marrow suppression. Biopsy is done only if there is **no improvement in 10 to 14 days**.

## Ring-enhancing lesions in AIDS
| Feature | **Toxoplasmosis** | **Primary CNS lymphoma** |
|---|---|---|
| Number | **Multiple** | Often **single** |
| Site | **Basal ganglia**, corticomedullary | Periventricular |
| Clue | Toxo IgG positive | **EBV DNA in CSF**, SPECT/PET "hot" |
| Response | Improves on therapy | No response |

## Toxoplasma gondii
- **Cat** is the definitive host; humans infected by oocysts (cat faeces) or **tissue cysts in undercooked meat**
- Congenital: **chorioretinitis, hydrocephalus, intracranial calcification**

> AIDS + multiple ring-enhancing basal ganglia lesions + Toxo IgG = treat for toxoplasmosis.', '{"0": "Biopsy is reserved for patients who do not respond to 2 weeks of empirical treatment.\n\n**Would be correct if** the lesion was **single** and **failed to shrink** after 2 weeks of anti-toxoplasma therapy.", "2": "Radiotherapy is used for primary CNS lymphoma, not infection.\n\n**Would be correct if** biopsy had confirmed **primary CNS lymphoma**.", "3": "Amphotericin B treats fungal infections such as cryptococcal meningitis.\n\n**Would be correct if** CSF showed **encapsulated yeasts** on India ink.", "4": "Albendazole with steroids treats neurocysticercosis.\n\n**Would be correct if** an immunocompetent patient with seizures had **cysts with a scolex** (dot) on imaging."}'),
  ('MIC-0107', 'Microbiology', 'Parasitology', 'Tissue protozoa', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 22-year-old woman has a frothy, yellow-green, foul-smelling vaginal discharge with itching and dysuria. Speculum examination shows punctate haemorrhages on the cervix. Vaginal pH is 6. Wet mount shows motile pear-shaped organisms with flagella. What is the treatment?', '["Metronidazole for her and her sexual partner", "Clotrimazole pessary", "Ceftriaxone and azithromycin", "Doxycycline for 7 days", "Metronidazole for her only"]', 0, 0, 'This is **trichomoniasis** caused by **Trichomonas vaginalis**, a flagellated protozoan spread **sexually**. Signs: **frothy yellow-green discharge**, **strawberry cervix** (punctate haemorrhages), **pH > 4.5**, and **motile trophozoites** on wet mount (NAAT is more sensitive).

## Treatment
**Metronidazole** (7 days for women, or a single 2 g dose) and **treat sexual partners at the same time** to prevent reinfection. Avoid alcohol (disulfiram-like reaction).

Trichomonas has **no cyst stage**, so it dies quickly outside the body; it is transmitted almost only by sexual contact.

> Frothy green discharge + strawberry cervix + motile flagellates = Trichomonas: metronidazole for both partners.', '{"1": "Clotrimazole treats Candida, which gives thick white curd discharge with normal pH.\n\n**Would be correct if** the discharge were **curd-like** with marked itch and pH 4.", "2": "Ceftriaxone and azithromycin treat gonorrhoea and chlamydia.\n\n**Would be correct if** NAAT detected **Neisseria gonorrhoeae** with mucopurulent cervicitis.", "3": "Doxycycline treats chlamydia, which is often silent or causes mucopurulent cervicitis.\n\n**Would be correct if** NAAT was positive for **Chlamydia trachomatis**.", "4": "Treating only the patient leads to reinfection from the untreated partner.\n\n**Would be correct if** the infection were **bacterial vaginosis**, where partner treatment is not needed."}'),
  ('MIC-0108', 'Microbiology', 'Parasitology', 'Intestinal protozoa', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A man with advanced HIV has had profuse watery diarrhoea for 6 weeks with weight loss. Modified acid-fast staining of stool shows small round pink oocysts 4 to 6 µm in size. Which organism is this?', '["Cyclospora cayetanensis", "Cystoisospora belli", "Cryptosporidium parvum", "Giardia lamblia", "Microsporidia"]', 2, 2, '**Cryptosporidium** gives **small (4 to 6 µm) acid-fast oocysts**. It causes self-limiting watery diarrhoea in healthy people but **chronic, severe diarrhoea in AIDS (CD4 < 100)**. Oocysts **resist chlorine** and cause **waterborne outbreaks**.

Treatment: the key is **restoring immunity with ART**; **nitazoxanide** helps in immunocompetent people.

## Acid-fast intestinal coccidia
| Organism | Oocyst size | Treatment |
|---|---|---|
| **Cryptosporidium** | **4 to 6 µm** | ART; nitazoxanide |
| **Cyclospora** | 8 to 10 µm (autofluoresces) | Co-trimoxazole |
| **Cystoisospora** | **Large, ellipsoid (20 to 30 µm)** | Co-trimoxazole |

> Small acid-fast oocysts in AIDS diarrhoea = Cryptosporidium.', '{"0": "Cyclospora oocysts are larger (8 to 10 µm) and autofluoresce; linked to imported berries.\n\n**Would be correct if** oocysts were **8 to 10 µm** and **autofluoresced** under UV.", "1": "Cystoisospora oocysts are large ellipsoid (20 to 30 µm) and acid-fast, often with eosinophilia.\n\n**Would be correct if** the stool showed **large elliptical oocysts** and blood eosinophilia.", "3": "Giardia is not acid-fast; it shows pear-shaped trophozoites or oval cysts.\n\n**Would be correct if** the patient had **greasy foul stools** with binucleate trophozoites.", "4": "Microsporidia spores are tiny (1 to 2 µm) and need modified trichrome stain.\n\n**Would be correct if** stool showed **tiny spores on trichrome stain** rather than acid-fast oocysts."}'),
  ('MIC-0109', 'Microbiology', 'Parasitology', 'Cestodes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 28-year-old man presents with his first generalised seizure. He eats pork from roadside stalls. CT shows several small cystic lesions in the brain, some with an eccentric dot inside, and some calcified lesions. What is the diagnosis and how was he infected?', '["Neurocysticercosis; eating undercooked pork containing larvae", "Hydatid disease; contact with dogs", "Toxoplasmosis; contact with cats", "Taeniasis; eating undercooked beef", "Neurocysticercosis; ingesting Taenia solium eggs"]', 0, 4, '**Neurocysticercosis** is the commonest cause of **acquired epilepsy** in many developing countries. The cysts are **larvae (cysticerci)** of **Taenia solium**. A **cyst with an eccentric dot (scolex)** is diagnostic.

## How infection occurs
| Ingested | Result |
|---|---|
| **Eggs** (faecal-oral, from a human tapeworm carrier, or autoinfection) | **Cysticercosis** (larvae in brain, muscle, eye) |
| **Larvae** in undercooked **pork** | **Intestinal tapeworm (taeniasis)** |

So the cysts come from **eggs**, not pork itself; eating pork gives the adult worm.

## Treatment
**Albendazole + steroids** (for viable cysts), **antiepileptics**. Calcified lesions need only seizure control.

| Tapeworm | Host | Note |
|---|---|---|
| **T. solium** | Pig | Cysticercosis, scolex has **hooks** |
| T. saginata | Cattle | No cysticercosis, no hooks |
| **Echinococcus** | Dog | Hydatid cyst |
| **Diphyllobothrium** | Fish | **B12 deficiency** |

> Cysticercosis = T. solium eggs; taeniasis = T. solium larvae in pork.', '{"0": "Eating larvae in pork produces an adult tapeworm in the gut, not brain cysts.\n\n**Would be correct if** the question asked how a person acquires **intestinal taeniasis**.", "1": "Hydatid cysts are usually large, in liver or lung, with daughter cysts.\n\n**Would be correct if** a shepherd had a **large liver cyst with daughter cysts**.", "2": "Toxoplasmosis causes ring-enhancing lesions mainly in immunosuppressed patients.\n\n**Would be correct if** an **AIDS** patient had multiple **ring-enhancing basal ganglia** lesions.", "3": "Taenia saginata from beef causes only intestinal infection, never cysticercosis.\n\n**Would be correct if** a patient passed **motile segments** after eating undercooked beef."}'),
  ('MIC-0110', 'Microbiology', 'Parasitology', 'Cestodes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 40-year-old shepherd from Balochistan has a slowly growing, painless right upper quadrant mass. Ultrasound shows a large liver cyst containing multiple daughter cysts and a floating membrane (''water lily'' sign). What is a major risk if the cyst ruptures during surgery?', '["Massive haemorrhage from the hepatic artery", "Anaphylaxis and spread of protoscolices", "Hepatic encephalopathy", "Formation of a bacterial abscess only", "Sudden hypoglycaemia"]', 1, 1, 'This is a **hydatid cyst** caused by the larval stage of **Echinococcus granulosus**. **Dogs** are the definitive host; **sheep** and humans are intermediate hosts after ingesting **eggs**. The **liver** (about 70%) and **lung** are most affected.

## Danger of rupture
The cyst fluid is highly antigenic, so rupture can cause **anaphylaxis**. Spilled **protoscolices ("hydatid sand")** seed new cysts (secondary hydatidosis).

## Management
- **Albendazole** before and after treatment
- **PAIR** (puncture, aspiration, injection of scolicidal agent, re-aspiration) or **surgery** with careful isolation of the field
- Diagnosis: **ultrasound/CT** (daughter cysts, water lily sign), serology

## E. granulosus vs E. multilocularis
| Feature | **granulosus** | **multilocularis** |
|---|---|---|
| Lesion | **Unilocular** cyst | **Alveolar**, invasive, tumour-like |
| Definitive host | Dog | Fox |

> Shepherd + liver cyst with daughter cysts = hydatid; rupture causes anaphylaxis.', '{"0": "Hydatid cysts are avascular and rupture does not usually cause major haemorrhage.\n\n**Would be correct if** the lesion were a **hepatocellular carcinoma** or haemangioma.", "2": "Encephalopathy follows liver failure, not cyst rupture.\n\n**Would be correct if** a patient with **cirrhosis** had a GI bleed and became confused.", "3": "Secondary bacterial infection can occur, but the main acute danger of rupture is anaphylaxis and seeding.\n\n**Would be correct if** the question asked about a complication of a **long-standing infected cyst**.", "4": "Cyst rupture does not cause hypoglycaemia.\n\n**Would be correct if** the question were about **insulinoma** or severe malaria treated with quinine."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MIC-0111', 'Microbiology', 'Parasitology', 'Nematodes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 6-year-old boy from a rural area has a dry cough, wheeze and low-grade fever for a week. Chest X-ray shows transient patchy infiltrates and blood shows marked eosinophilia. Two months later he passes a long, pink, earthworm-like worm in his stool. Which organism is responsible?', '["Enterobius vermicularis", "Trichuris trichiura", "Taenia saginata", "Ancylostoma duodenale", "Ascaris lumbricoides"]', 0, 4, '**Ascaris lumbricoides** is the largest intestinal roundworm (up to 30 cm). Eggs are swallowed from soil-contaminated food; larvae hatch, enter blood and pass through the **lungs**, causing **Löffler syndrome** (cough, wheeze, transient infiltrates, **eosinophilia**). They are coughed up, swallowed and mature in the small intestine.

## Complications of heavy infection
- **Intestinal obstruction** (worm bolus) in children
- **Biliary obstruction**, cholangitis, pancreatitis (worm in ampulla)
- Malnutrition

## Treatment
**Albendazole** single dose (or mebendazole); pyrantel pamoate in pregnancy.

## Löffler syndrome (lung passage)
**A**scaris, **S**trongyloides, **H**ookworms ("ASH").

> Löffler syndrome then a large earthworm-like worm in stool = Ascaris.', '{"0": "Enterobius (pinworm) causes perianal itching at night and has no lung phase.\n\n**Would be correct if** the child had **night-time perianal itch** and a positive **sticky tape test**.", "1": "Trichuris (whipworm) has no lung phase and can cause rectal prolapse in heavy infection.\n\n**Would be correct if** the child had **bloody diarrhoea and rectal prolapse** with barrel-shaped eggs.", "2": "Taenia saginata is a flat tapeworm acquired from beef; its segments are flat and motile, not round.\n\n**Would be correct if** an adult passed **flat motile segments** after eating undercooked beef.", "3": "Hookworms also pass through the lungs but are tiny (about 1 cm) and cause iron deficiency anaemia.\n\n**Would be correct if** a barefoot farmer had **iron deficiency anaemia** and ground itch."}'),
  ('MIC-0112', 'Microbiology', 'Parasitology', 'Nematodes', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A barefoot 30-year-old agricultural worker has fatigue and pallor. He recalls an itchy rash on his feet months ago. Haemoglobin is 7 g/dL with microcytic hypochromic red cells and eosinophilia. Stool shows thin-shelled oval eggs. What is the mechanism of the anaemia?', '["Vitamin B12 deficiency from competition for B12", "Haemolysis of red cells by the parasite", "Bone marrow infiltration by larvae", "Chronic blood loss from hookworms attached to the small intestinal mucosa", "Folate malabsorption from duodenal damage"]', 3, 3, '**Hookworms** (**Ancylostoma duodenale**, **Necator americanus**) penetrate the **skin of bare feet** (**ground itch**), migrate through the lungs and attach to the **small intestinal mucosa** with cutting mouthparts, sucking blood. Chronic blood loss causes **iron deficiency (microcytic) anaemia**.

## Life cycle
```flow
Filariform larvae in soil -> penetrate skin -> blood -> lungs -> swallowed -> attach in jejunum -> suck blood -> eggs in stool
```

## Treatment
**Albendazole** plus **iron supplements**. Prevention: **wearing shoes**, sanitation.

## Worms and their effects
| Worm | Notable effect |
|---|---|
| **Hookworm** | **Iron deficiency anaemia** |
| **Diphyllobothrium latum** | **B12 deficiency** |
| Ascaris | Obstruction |
| Strongyloides | Hyperinfection with steroids |

> Barefoot + ground itch + iron deficiency anaemia = hookworm.', '{"0": "B12 deficiency is caused by the fish tapeworm Diphyllobothrium latum and gives a macrocytic anaemia.\n\n**Would be correct if** a person eating **raw freshwater fish** had **macrocytic** anaemia.", "1": "Hookworms do not haemolyse red cells; malaria parasites do.\n\n**Would be correct if** the patient had **fever with haemolysis** and parasites inside red cells.", "2": "Larvae do not infiltrate the bone marrow.\n\n**Would be correct if** the question asked about **leukaemia** or marrow infiltration causing pancytopenia.", "4": "Folate malabsorption gives a macrocytic anaemia, as in coeliac disease or tropical sprue.\n\n**Would be correct if** the patient had **chronic diarrhoea with macrocytic anaemia** (tropical sprue)."}'),
  ('MIC-0113', 'Microbiology', 'Parasitology', 'Nematodes', 'hard', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 60-year-old man from a rural area is started on high-dose prednisolone for COPD exacerbations. Weeks later he develops severe abdominal pain, diarrhoea, respiratory failure and Gram-negative septicaemia with E. coli. Sputum shows filariform larvae. What is the underlying parasitic condition?', '["Disseminated toxoplasmosis", "Ascaris biliary obstruction", "Visceral larva migrans from Toxocara", "Strongyloides hyperinfection syndrome", "Trichinosis"]', 3, 3, '**Strongyloides stercoralis** is unique: it can complete its life cycle inside the host (**autoinfection**), so infection can persist **for decades**. When cell-mediated immunity is suppressed (especially by **corticosteroids** or **HTLV-1**), larvae multiply enormously (**hyperinfection**) and spread to lungs and other organs. Larvae carry **gut bacteria** into the blood, causing **Gram-negative sepsis and meningitis**.

## Clues
- Steroids or HTLV-1
- GI, pulmonary symptoms, **Gram-negative bacteraemia**
- **Larvae in sputum** or stool; eosinophilia may be **absent** in hyperinfection
- **Larva currens**: fast-moving rash in chronic infection

## Treatment and prevention
**Ivermectin**. Screen (serology) or treat empirically people from endemic areas **before starting steroids or immunosuppressants**.

> Steroids + Gram-negative sepsis + larvae in sputum = Strongyloides hyperinfection.', '{"0": "Disseminated toxoplasmosis occurs in profound immunosuppression but does not produce larvae in sputum.\n\n**Would be correct if** a **transplant recipient** had pneumonitis, myocarditis and encephalitis with **tachyzoites** in tissue.", "1": "Ascaris can block the bile duct but does not cause hyperinfection or larvae in sputum during steroid therapy.\n\n**Would be correct if** the patient had **biliary colic and cholangitis** with a worm seen in the common bile duct.", "2": "Visceral larva migrans from Toxocara occurs in young children who eat soil contaminated by dog faeces.\n\n**Would be correct if** a **toddler** had hepatomegaly, wheeze and **marked eosinophilia** after eating soil.", "4": "Trichinosis follows undercooked pork and causes myalgia, periorbital oedema and eosinophilia.\n\n**Would be correct if** a patient had **muscle pain, periorbital swelling** and **splinter haemorrhages** after eating pork."}'),
  ('MIC-0114', 'Microbiology', 'Parasitology', 'Nematodes', 'easy', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 5-year-old girl wakes at night scratching her perianal area. Her sister has the same symptoms. Which test is most useful for diagnosis?', '["Cellophane (sticky) tape test of the perianal skin in the early morning", "Stool microscopy for eggs", "Blood film for microfilariae", "Serum IgE level", "Colonoscopy"]', 0, 0, 'This is **enterobiasis (pinworm)**, caused by **Enterobius vermicularis**. At night the female worms migrate to the **perianal skin** to lay eggs, causing **nocturnal itch**. The eggs are rarely found in stool, so the **sticky (Scotch) tape test** done first thing in the morning before washing is the diagnostic method. Eggs are **flattened on one side (D-shaped)**.

## Points
- Spread: hand-to-mouth (**autoinfection** from scratching), bedding
- Whole family often infected
- Can cause **vulvovaginitis** in girls

## Treatment
**Albendazole or mebendazole**, **repeat after 2 weeks**; **treat the whole household**; hygiene (nails, washing bedding).

> Night-time perianal itch in children = pinworm: sticky tape test.', '{"1": "Pinworm eggs are laid on the perianal skin and are seldom found in stool.\n\n**Would be correct if** the question asked how to diagnose **Ascaris or hookworm**, whose eggs are passed in stool.", "2": "Blood films detect microfilariae of filarial worms, which live in lymphatics.\n\n**Would be correct if** a patient had **lymphoedema** and nocturnal microfilariae.", "3": "IgE may be raised in helminth infection but is non-specific.\n\n**Would be correct if** the question asked about a **screening marker for atopy** or tissue helminth infection.", "4": "Colonoscopy is invasive and unnecessary.\n\n**Would be correct if** an adult had **chronic bloody diarrhoea** needing evaluation for inflammatory bowel disease."}'),
  ('MIC-0115', 'Microbiology', 'Parasitology', 'Trematodes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 35-year-old man from a farming area of Egypt who often swam in irrigation canals has painless terminal haematuria. Urine microscopy shows eggs with a terminal spine. Years later he is at risk of which cancer?', '["Squamous cell carcinoma of the bladder", "Urothelial (transitional cell) carcinoma of the renal pelvis", "Adenocarcinoma of the prostate", "Cholangiocarcinoma", "Hepatocellular carcinoma"]', 0, 0, '**Schistosoma haematobium** lives in the **vesical venous plexus**. Eggs with a **terminal spine** pass through the bladder wall, causing **granulomas, fibrosis, calcification** and **haematuria**. Chronic irritation leads to **squamous metaplasia** and **squamous cell carcinoma of the bladder**.

## Schistosomes
| Species | Location | Egg spine | Disease |
|---|---|---|---|
| **haematobium** | Bladder veins | **Terminal** | Haematuria, **bladder SCC** |
| **mansoni** | Mesenteric veins | **Lateral** | **Portal hypertension** (pipe-stem fibrosis) |
| japonicum | Mesenteric veins | Small/none | Portal hypertension |

## Life cycle
Cercariae from **freshwater snails** penetrate skin (**swimmer''s itch**).

## Treatment
**Praziquantel**.

## Parasites and cancer
| Parasite | Cancer |
|---|---|
| **S. haematobium** | **Bladder SCC** |
| **Clonorchis / Opisthorchis** | **Cholangiocarcinoma** |

> Terminal-spined eggs + haematuria = S. haematobium: bladder squamous cell carcinoma.', '{"1": "Urothelial carcinoma is linked to smoking, aniline dyes and phenacetin, not schistosomiasis.\n\n**Would be correct if** a **heavy smoker** or dye worker had painless haematuria.", "2": "Prostate adenocarcinoma is not linked to schistosomiasis.\n\n**Would be correct if** an **elderly man** had raised PSA and a hard nodular prostate.", "3": "Cholangiocarcinoma is linked to liver flukes (Clonorchis, Opisthorchis) from raw fish.\n\n**Would be correct if** a patient from **East Asia** ate **raw freshwater fish** and had biliary obstruction.", "4": "HCC is linked to hepatitis B, C and aflatoxin; S. mansoni causes periportal fibrosis without much HCC risk.\n\n**Would be correct if** the patient had **chronic hepatitis B** with cirrhosis and a liver mass."}'),
  ('MIC-0116', 'Microbiology', 'Parasitology', 'Nematodes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 40-year-old man from a coastal endemic area has recurrent fever with painful red streaks along the leg, and now has firm, non-pitting swelling of the whole leg and scrotal swelling. A blood film taken at midnight shows sheathed microfilariae. What is the organism and vector?', '["Onchocerca volvulus, transmitted by blackflies", "Loa loa, transmitted by deer flies", "Dracunculus medinensis, from drinking water containing copepods", "Brugia malayi, transmitted by sandflies", "Wuchereria bancrofti, transmitted by Culex mosquitoes"]', 0, 4, '**Lymphatic filariasis** is caused mainly by **Wuchereria bancrofti**, spread by **Culex** (also Anopheles, Aedes) mosquitoes. Adult worms live in **lymphatics**, causing **lymphangitis** (retrograde, from the node downward), then **lymphoedema**, **elephantiasis** and **hydrocele**.

## Diagnosis
- **Nocturnal periodicity**: microfilariae in blood around **midnight**, matching the night-biting vector
- **Circulating filarial antigen** test (any time of day)
- Ultrasound: "filarial dance sign"

## Treatment
**DEC (diethylcarbamazine)** or **ivermectin + albendazole**; doxycycline kills **Wolbachia** endosymbionts. Hygiene and limb care for lymphoedema.

## Filarial worms
| Worm | Vector | Disease |
|---|---|---|
| **W. bancrofti / Brugia** | **Mosquitoes** | Elephantiasis |
| **Onchocerca** | **Blackfly** | **River blindness**, skin nodules |
| **Loa loa** | Deer fly | Eye worm, Calabar swellings |

Tropical pulmonary eosinophilia is an immune reaction to microfilariae in lungs.

> Elephantiasis + midnight sheathed microfilariae = Wuchereria (Culex).', '{"0": "Onchocerca causes skin nodules, itchy dermatitis and river blindness, not elephantiasis.\n\n**Would be correct if** a patient from **Africa near fast rivers** had skin nodules and **keratitis**.", "1": "Loa loa causes transient Calabar swellings and an adult worm crossing the eye.\n\n**Would be correct if** a patient from **Central Africa** saw a **worm moving across the conjunctiva**.", "2": "Dracunculus (guinea worm) emerges through a painful skin blister on the leg.\n\n**Would be correct if** a long worm was **emerging from a blister on the foot** after drinking pond water.", "3": "Brugia does cause lymphatic filariasis, but it is spread by mosquitoes (Mansonia), not sandflies.\n\n**Would be correct if** the question were about filariasis in **Southeast Asia** with the correct mosquito vector."}'),
  ('MIC-0117', 'Microbiology', 'Parasitology', 'Free-living amoebae', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 20-year-old man swam in a warm freshwater pond 5 days ago. He now has severe headache, fever, altered smell, neck stiffness and rapidly deteriorating consciousness. CSF shows neutrophils, low glucose, no bacteria on Gram stain, and motile trophozoites on wet mount. What is the organism?', '["Acanthamoeba castellanii", "Naegleria fowleri", "Entamoeba histolytica", "Neisseria meningitidis", "Toxoplasma gondii"]', 1, 1, '**Primary amoebic meningoencephalitis (PAM)** is caused by **Naegleria fowleri**, a free-living amoeba in **warm fresh water**. It enters through the **nose** while swimming or during **nasal rinsing (wudu) with contaminated tap water**, then travels along the **olfactory nerve through the cribriform plate**. Karachi has reported many cases linked to tap water.

## Features
- Rapid, **fulminant** course (death in days)
- CSF mimics bacterial meningitis but **no organisms on Gram stain**
- **Motile trophozoites** on a fresh **wet mount** of CSF
- Treatment (poor outcome): **amphotericin B**, **miltefosine**, others

## Free-living amoebae
| Organism | Disease | Course |
|---|---|---|
| **Naegleria** | **PAM** | **Acute**, healthy swimmers |
| **Acanthamoeba** | **Granulomatous amoebic encephalitis**; **keratitis** (contact lenses) | **Chronic**, immunocompromised |
| Balamuthia | Granulomatous encephalitis | Chronic |

Prevention: **chlorinate water**; use **boiled or sterile water** for nasal rinsing.

> Swimming / nasal rinsing + fulminant meningitis + motile amoebae in CSF = Naegleria.', '{"0": "Acanthamoeba causes slow granulomatous encephalitis in the immunocompromised or keratitis in contact lens users.\n\n**Would be correct if** a **contact lens wearer** had a painful ring infiltrate, or an immunosuppressed patient had a subacute course over weeks.", "2": "Entamoeba histolytica rarely reaches the brain and causes colitis and liver abscess.\n\n**Would be correct if** the patient had **bloody diarrhoea** and a liver abscess.", "3": "Meningococcal meningitis gives Gram-negative diplococci and often a petechial rash.\n\n**Would be correct if** Gram stain showed **Gram-negative diplococci** and a non-blanching rash.", "4": "Toxoplasma causes ring-enhancing lesions in immunosuppressed patients, not acute pond-related meningitis.\n\n**Would be correct if** an **AIDS** patient had multiple ring-enhancing lesions."}'),
  ('MIC-0118', 'Microbiology', 'Parasitology', 'Cestodes', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A child in an orphanage has abdominal pain and mild diarrhoea. Stool shows thin-walled eggs with polar filaments arising from the inner membrane. The tapeworm causing this can complete its entire life cycle in one human host without an intermediate host. Which is it?', '["Taenia saginata", "Diphyllobothrium latum", "Hymenolepis nana", "Echinococcus granulosus", "Taenia solium"]', 2, 2, '**Hymenolepis nana (dwarf tapeworm)** is the **commonest human tapeworm** and is common in children in crowded settings. It is the only human tapeworm that **does not need an intermediate host**: eggs swallowed by a human hatch, larvae develop in intestinal villi (cysticercoid), and adults mature in the same person. **Autoinfection** can cause heavy worm loads.

Eggs have **polar filaments** between the two membranes.

## Treatment
**Praziquantel** (single dose; repeat if needed) or niclosamide.

## Tapeworms compared
| Tapeworm | Source | Key point |
|---|---|---|
| **H. nana** | Eggs, person to person | **No intermediate host** |
| T. saginata | Beef | Large, no cysticercosis |
| T. solium | Pork (larvae); eggs | **Cysticercosis** |
| D. latum | Raw fish | **B12 deficiency** |
| Echinococcus | Dog faeces (eggs) | **Hydatid cyst** |

> Tapeworm with no intermediate host and autoinfection = Hymenolepis nana.', '{"0": "T. saginata needs cattle as intermediate host.\n\n**Would be correct if** a patient passed **flat motile segments** after eating undercooked beef.", "1": "D. latum needs two intermediate hosts (copepods and fish).\n\n**Would be correct if** a patient who ate **raw fish** had **B12 deficiency**.", "3": "Echinococcus uses dogs as definitive hosts and humans as accidental intermediate hosts.\n\n**Would be correct if** a shepherd had a **liver cyst with daughter cysts**.", "4": "T. solium uses pigs as intermediate host.\n\n**Would be correct if** a patient had **neurocysticercosis** with seizures."}'),
  ('MIC-0119', 'Microbiology', 'Parasitology', 'Antiparasitic drugs', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'Several anthelmintic drugs act on different parasite targets. Which pairing of drug and mechanism is correct?', '["Praziquantel: binds β-tubulin", "Albendazole: binds β-tubulin, blocking microtubule formation and glucose uptake", "Ivermectin: blocks nicotinic receptors causing spastic paralysis", "Pyrantel pamoate: opens glutamate-gated chloride channels", "Diethylcarbamazine: inhibits fumarate reductase"]', 1, 1, '**Benzimidazoles (albendazole, mebendazole)** bind parasite **β-tubulin**, preventing **microtubule** polymerisation. Glucose uptake fails and the worm dies slowly.

## Anthelmintic mechanisms
| Drug | Mechanism | Main uses |
|---|---|---|
| **Albendazole / mebendazole** | **β-tubulin** binding | Most nematodes, **neurocysticercosis**, **hydatid** |
| **Praziquantel** | ↑ **Ca²⁺ permeability**: spastic paralysis, tegument damage | **Schistosomes**, flukes, **tapeworms** |
| **Ivermectin** | Opens **glutamate-gated Cl⁻ channels**: flaccid paralysis | **Strongyloides**, Onchocerca, scabies |
| **Pyrantel pamoate** | **Nicotinic agonist** (depolarising): spastic paralysis | Ascaris, pinworm, hookworm (safe in pregnancy) |
| **DEC** | Sensitises microfilariae to host immune attack | Filariasis (avoid in onchocerciasis) |
| **Niclosamide** | Uncouples oxidative phosphorylation | Tapeworms |

Albendazole is **teratogenic** (avoid in first trimester).

> Benzimidazoles = tubulin; praziquantel = calcium; ivermectin = glutamate Cl⁻; pyrantel = nicotinic.', '{"0": "Praziquantel increases calcium permeability in the worm''s membrane; it does not bind tubulin.\n\n**Would be correct if** the statement said praziquantel causes **calcium influx and spastic paralysis** in schistosomes.", "2": "Ivermectin opens glutamate-gated chloride channels causing flaccid paralysis; it does not act on nicotinic receptors.\n\n**Would be correct if** the drug named were **pyrantel pamoate**.", "3": "Pyrantel is a nicotinic agonist; opening glutamate-gated chloride channels is the action of ivermectin.\n\n**Would be correct if** the drug named were **ivermectin**.", "4": "DEC works mainly by making microfilariae more vulnerable to host immunity.\n\n**Would be correct if** the question asked about older drugs said to act on worm energy metabolism; fumarate reductase is a proposed target of **thiabendazole-type** drugs, not DEC."}'),
  ('MIC-0120', 'Microbiology', 'Parasitology', 'Tissue protozoa', 'moderate', 'BRS Microbiology and Immunology; Levinson Review of Medical Microbiology and Immunology; Jawetz Medical Microbiology', 'A 10-year-old child has 3 months of irregular fever, weight loss, a massively enlarged spleen and moderate liver enlargement. Blood shows pancytopenia and very high polyclonal globulins. An rK39 rapid test is positive. Which sample gives the highest diagnostic yield for seeing the parasite?', '["Peripheral blood film", "Stool examination", "Urine microscopy", "Splenic aspirate", "Skin snip"]', 3, 3, 'This is **visceral leishmaniasis (kala-azar)** due to **Leishmania donovani** or **L. infantum**, spread by sandflies. Amastigotes multiply in **macrophages of the spleen, liver, bone marrow and lymph nodes**.

## Diagnosis
| Sample | Sensitivity for amastigotes |
|---|---|
| **Splenic aspirate** | **Highest (> 95%)**; risk of bleeding |
| Bone marrow aspirate | 60 to 85% (safer) |
| Lymph node | Lower |
| **rK39 dipstick** | Good serological screening test |

## Clinical clues
Long fever, **massive splenomegaly**, pancytopenia, **hypergammaglobulinaemia**, darkening of skin ("kala-azar" = black fever).

## Treatment
**Liposomal amphotericin B** (preferred), miltefosine, antimonials.

**Post-kala-azar dermal leishmaniasis (PKDL)** may follow treatment.

> Kala-azar: splenic aspirate gives the best yield; rK39 for screening.', '{"0": "Amastigotes are seldom seen on routine peripheral blood films.\n\n**Would be correct if** the question asked about diagnosing **malaria** or trypanosomiasis.", "1": "Leishmania does not appear in stool.\n\n**Would be correct if** the question asked about diagnosing **Giardia** or amoebiasis.", "2": "Leishmania is not passed in urine.\n\n**Would be correct if** the question asked about diagnosing **Schistosoma haematobium** (terminal-spined eggs in urine).", "4": "Skin snips are used for Onchocerca microfilariae.\n\n**Would be correct if** a patient had **river blindness** with itchy skin nodules."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Microbiology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'MIC-0101' AND 'MIC-0120';

INSERT INTO question_counters (prefix, n) VALUES ('MIC', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
