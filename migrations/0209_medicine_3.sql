-- PGET Paper II and FCPS Part 1: Medicine, Gastroenterology and hepatology, 20 questions (MED-0041 to MED-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0041', 'Medicine', 'Gastroenterology and hepatology', 'Variceal haemorrhage', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old man with known hepatitis C cirrhosis vomits a large amount of fresh blood. His pulse is 118, his blood pressure is 92/60 mmHg and his haemoglobin is 7.8 g/dL. He has ascites and spider naevi. After securing IV access and starting resuscitation, which drug treatment should be given before endoscopy?', '["Intravenous omeprazole infusion alone", "Propranolol 40 mg orally", "Terlipressin and a prophylactic antibiotic such as ceftriaxone", "Tranexamic acid infusion", "Vitamin K and fresh frozen plasma to normalise the INR"]', 2, 2, '## Suspected variceal bleed: the bundle

```flow
Cirrhosis + upper GI bleed -> assume VARICES until proven otherwise
   -> resuscitate: two large cannulae, cross-match
   -> RESTRICTIVE transfusion: give blood if Hb under 7 g/dL, target 7 to 8
      (over-transfusion raises portal pressure and rebleeding)
   -> TERLIPRESSIN (vasopressin analogue): splanchnic VASOCONSTRICTION
      -> lowers portal pressure, reduces death
   -> PROPHYLACTIC ANTIBIOTIC (ceftriaxone): infection triggers bleeding
      and kills cirrhotics; antibiotics reduce rebleeding and death
   -> ENDOSCOPY within 12 hours: BAND LIGATION (oesophageal),
      cyanoacrylate glue (gastric varices)
   -> uncontrolled: Sengstaken-Blakemore / Danis stent as a bridge -> TIPS
   => after the bleed: non-selective beta-blocker (propranolol, carvedilol)
      + repeated banding to eradicate varices
```

> Key point: in a suspected variceal bleed, give terlipressin and antibiotics before endoscopy, transfuse to a haemoglobin of 7 to 8, then band the varices.', '{"0": "PPIs help peptic ulcer bleeding, not varices. Giving a PPI alone leaves out the two drugs that lower mortality in variceal bleeding.\n\n**Would be correct if** this were a bleeding peptic ulcer, given after endoscopic haemostasis to prevent rebleeding.", "1": "Beta-blockers lower the blood pressure further in a patient in shock. They are used for PREVENTION (primary or secondary), not during an active bleed.\n\n**Would be correct if** the question asked about preventing a first bleed from large varices, or preventing a second bleed after recovery.", "3": "The HALT-IT trial showed tranexamic acid does not reduce death from GI bleeding and increases venous thromboembolism.\n\n**Would be correct if** the bleeding were from major trauma within 3 hours (CRASH-2) or postpartum haemorrhage.", "4": "In cirrhosis the INR is a poor guide to bleeding risk, and FFP adds volume that raises portal pressure. It is not given just to correct the number.\n\n**Would be correct if** the patient were on warfarin with major bleeding, when prothrombin complex concentrate plus IV vitamin K reverse it."}'),
  ('MED-0042', 'Medicine', 'Gastroenterology and hepatology', 'Spontaneous bacterial peritonitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old woman with alcohol-related cirrhosis and ascites has had mild abdominal pain and new confusion for two days. She has a low-grade fever. Diagnostic paracentesis shows ascitic neutrophils of 480 cells/mm3, and the Gram stain is negative. Her creatinine is 150 umol/L (baseline 80) and bilirubin 70 umol/L. What is the most appropriate treatment?', '["Wait for ascitic culture results before treating", "Urgent laparotomy", "Large-volume paracentesis with no antibiotics", "IV cefotaxime (or ceftriaxone) plus IV human albumin on days 1 and 3", "Oral ciprofloxacin only, as an outpatient"]', 3, 3, '## Diagnose on the cell count, not the culture

```flow
Cirrhosis + ascites + ANY deterioration (fever, pain, encephalopathy, AKI)
   -> diagnostic paracentesis
   -> ascitic NEUTROPHILS over 250 cells/mm3 = SBP
      (culture is often negative: usually ONE gut Gram-negative organism, E. coli, Klebsiella)
   => IV third-generation CEPHALOSPORIN (cefotaxime / ceftriaxone) straight away
   => IV ALBUMIN 1.5 g/kg on day 1 and 1 g/kg on day 3
      if creatinine over 88 umol/L, urea over 10.7 mmol/L or bilirubin over 68 umol/L
      -> prevents hepatorenal syndrome, lowers death
   => after recovery: long-term prophylaxis (ciprofloxacin or co-trimoxazole)
```

| Ascitic finding | Points to |
|---|---|
| Neutrophils over 250, one organism | SBP |
| Several organisms, very low glucose, high LDH, free air | SECONDARY peritonitis (perforation): needs surgery |
| SAAG 11 g/L or more | Portal hypertension (cirrhosis, heart failure) |
| SAAG under 11 g/L | Peritoneal disease (TB, malignancy), nephrotic |

> Key point: ascitic neutrophils over 250 = SBP. Treat at once with a third-generation cephalosporin, plus albumin if renal function or bilirubin is abnormal.', '{"0": "Cultures take days and are often negative in SBP. Waiting lets the infection progress to sepsis and hepatorenal syndrome.\n\n**Would be correct if** the ascitic neutrophil count were under 250 cells/mm3 and the patient were well (then culture results guide further action).", "1": "SBP has no surgical source. An operation in decompensated cirrhosis carries a very high mortality.\n\n**Would be correct if** the fluid suggested SECONDARY peritonitis: several organisms on Gram stain, free air on imaging, or very low glucose with high protein and LDH.", "2": "Large-volume paracentesis without treating the infection leaves SBP untreated. Without albumin it also risks circulatory collapse and kidney injury.\n\n**Would be correct if** she had tense ascites with NO infection (neutrophils under 250), with 8 g of albumin per litre drained above 5 L.", "4": "Oral outpatient treatment is not right for a patient with encephalopathy and acute kidney injury. Quinolones are used for prophylaxis, not for complicated SBP.\n\n**Would be correct if** the question asked about long-term PROPHYLAXIS after an episode of SBP."}'),
  ('MED-0043', 'Medicine', 'Gastroenterology and hepatology', 'Hepatic encephalopathy', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man with cirrhosis is brought in drowsy and confused, with a flapping tremor. He has been constipated for five days. His blood glucose is normal and a CT head is normal. What is the first-line treatment?', '["A strict protein-free diet", "Intravenous diazepam to settle his agitation", "Oral neomycin as first-line", "Intravenous flumazenil", "Lactulose titrated to two or three soft stools a day, and look for precipitants"]', 0, 4, '## Ammonia from the gut, unfiltered by the liver

```flow
Gut bacteria break down protein -> AMMONIA
   -> failing liver + portosystemic shunts -> ammonia reaches the BRAIN
   -> astrocyte swelling, altered neurotransmission
   -> confusion, day-night reversal, ASTERIXIS (flap), fetor hepaticus, coma
   => LACTULOSE: acidifies the colon (NH3 -> NH4+, trapped) and speeds transit
   => add RIFAXIMIN to prevent recurrence
   => FIND THE TRIGGER:
```

| Precipitants: think of ''CONSTIPATED'' causes | |
|---|---|
| CONSTIPATION | Most common, as here |
| Infection, especially SBP | Do a paracentesis |
| GI bleeding | Protein load in the gut |
| Electrolytes: low K, low Na; dehydration, diuretics | Alkalosis increases NH3 |
| Sedatives, opioids | Avoid them |
| TIPS, hepatocellular carcinoma, portal vein thrombosis | Worsening shunting |

> Key point: hepatic encephalopathy = lactulose, then treat the precipitant. Constipation, infection, bleeding and sedatives are the usual triggers.', '{"0": "Protein restriction causes muscle wasting and malnutrition, which worsen outcomes. Muscle also helps clear ammonia.\n\n**Would be correct if** the question asked about older practice: modern guidance recommends normal protein intake (1.2 to 1.5 g/kg a day).", "1": "Benzodiazepines are a classic PRECIPITANT of encephalopathy, and they deepen coma.\n\n**Would be correct if** he had ALCOHOL WITHDRAWAL with seizures or delirium tremens (with a short-acting agent such as lorazepam if the liver is impaired).", "2": "Neomycin is ototoxic and nephrotoxic. It has been replaced by rifaximin, which is poorly absorbed and safer.\n\n**Would be correct if** rifaximin was unavailable and lactulose alone had failed, for short-term use only, in a patient with normal renal function.", "3": "Flumazenil reverses benzodiazepines. It can wake some patients transiently but is not a treatment for hepatic encephalopathy and risks seizures.\n\n**Would be correct if** the encephalopathy were triggered by a known benzodiazepine dose in a patient without a seizure risk."}'),
  ('MED-0044', 'Medicine', 'Gastroenterology and hepatology', 'Hepatitis B serology', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old medical student has these results before starting clinical work: HBsAg negative, anti-HBs 140 mIU/mL, anti-HBc total negative. What do they show?', '["Immunity from past natural infection", "Immunity from vaccination", "Acute hepatitis B infection", "Chronic hepatitis B carrier", "The window period of acute infection"]', 1, 1, '## Reading hepatitis B markers

| HBsAg | anti-HBc | IgM anti-HBc | anti-HBs | Meaning |
|---|---|---|---|---|
| - | - | - | - | Susceptible, never infected or vaccinated |
| - | - | - | **+** | **VACCINATED** (only surface antigen given) |
| - | + | - | + | Past infection, recovered, immune |
| + | + | **+** | - | ACUTE infection |
| + | + | - | - | CHRONIC infection (HBsAg over 6 months) |
| - | + | + | - | WINDOW period |
| - | + | - | - | Old infection, low-level carrier or false positive |

```flow
Vaccine = recombinant HBsAg only
   -> makes ANTI-HBs only
   -> anti-HBc stays NEGATIVE (no core protein in the vaccine)
Natural infection -> whole virus
   -> ANTI-HBc always develops (IgM early, IgG lifelong)
   => anti-HBc is the marker of EXPOSURE to the virus
   => anti-HBs above 10 mIU/mL = protective
```

> Key point: anti-HBs alone, with negative anti-HBc, means vaccinated. Anti-HBc tells you the person met the real virus.', '{"0": "Natural infection always produces antibody to the core antigen. A negative anti-HBc rules out past infection.\n\n**Would be correct if** both anti-HBs AND anti-HBc (IgG) were positive with HBsAg negative.", "2": "Acute infection shows a positive HBsAg and IgM anti-HBc. Both are negative here.\n\n**Would be correct if** HBsAg and IgM anti-HBc were positive in someone with jaundice and very high ALT.", "3": "A carrier has HBsAg positive for over 6 months, with anti-HBc positive. This student has neither.\n\n**Would be correct if** HBsAg and IgG anti-HBc were positive with no anti-HBs, persisting beyond 6 months.", "4": "In the window period HBsAg has gone and anti-HBs has not yet appeared, so IgM anti-HBc is the only positive marker.\n\n**Would be correct if** only IgM anti-HBc were positive in a recently jaundiced patient."}'),
  ('MED-0045', 'Medicine', 'Gastroenterology and hepatology', 'Hepatitis C treatment', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man from Punjab, found on screening to have chronic hepatitis C, has HCV RNA detectable with genotype 3. He has no cirrhosis (FibroScan 6 kPa), no previous treatment, and is HBsAg negative and HIV negative. Which treatment is most appropriate?', '["Pegylated interferon plus ribavirin for 48 weeks", "Ribavirin alone for 24 weeks", "Sofosbuvir plus velpatasvir (or sofosbuvir plus daclatasvir) for 12 weeks", "No treatment until cirrhosis develops", "Lamivudine for life"]', 2, 2, '## Direct-acting antivirals cure hepatitis C

```flow
HCV RNA positive (antibody alone means past or present infection)
   -> assess fibrosis: FibroScan, APRI, FIB-4
   -> check HBV (DAAs can REACTIVATE hepatitis B), HIV, drug interactions
   => PANGENOTYPIC DAA, usually 12 weeks:
        SOFOSBUVIR (NS5B polymerase inhibitor)
        + VELPATASVIR or DACLATASVIR (NS5A inhibitors)
        (glecaprevir-pibrentasvir 8 weeks is an alternative)
   => cure = SVR12: undetectable RNA 12 weeks after finishing (over 95%)
   => cirrhosis: keep screening for HCC (ultrasound every 6 months) even after cure
```

| HCV in Pakistan | |
|---|---|
| Prevalence | One of the highest in the world |
| Main routes | Unsafe injections, reused needles and syringes, dental and barber equipment |
| Commonest genotype | 3 |
| Vaccine | None (unlike HBV) |

> Key point: every viraemic patient is offered a 12-week pangenotypic DAA course, sofosbuvir-based in Pakistan. Interferon is obsolete.', '{"0": "Interferon regimens had low cure rates, many side effects and long courses. They have been replaced by DAAs.\n\n**Would be correct if** the question asked about standard HCV treatment before about 2014, when DAAs became available.", "1": "Ribavirin alone does not cure HCV. It is only an add-on in some DAA regimens, for example decompensated cirrhosis.\n\n**Would be correct if** the question asked about an add-on to sofosbuvir-velpatasvir in decompensated cirrhosis.", "3": "Waiting lets fibrosis progress and the virus spread. Treating early prevents cirrhosis and liver cancer, and current guidance is to treat everyone with viraemia.\n\n**Would be correct if** he had a short life expectancy from another illness that treatment could not change.", "4": "Lamivudine is a nucleoside analogue for hepatitis B and HIV. It has no activity against HCV.\n\n**Would be correct if** the question were about treating hepatitis B (although tenofovir or entecavir are now preferred because of lamivudine resistance)."}'),
  ('MED-0046', 'Medicine', 'Gastroenterology and hepatology', 'Coeliac disease testing', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman has bloating, loose stools and iron deficiency anaemia that does not respond to oral iron. She stopped eating wheat three months ago because she felt better without it. Coeliac disease is suspected. What is the correct next step?', '["Test tTG-IgA now, while she stays gluten-free", "Diagnose coeliac disease on her improvement without gluten", "Check HLA-DQ2/DQ8 alone to confirm the diagnosis", "Reintroduce gluten for at least 6 weeks, then test tTG-IgA with total IgA, followed by duodenal biopsy if positive", "Proceed straight to capsule endoscopy"]', 3, 3, '## Tests only work while she is eating gluten

```flow
Gluten (gliadin) -> deamidated by tissue transglutaminase
   -> presented by HLA-DQ2 / DQ8 -> T-cell attack on the small bowel
   -> VILLOUS ATROPHY, crypt hyperplasia, intraepithelial lymphocytes
   -> malabsorption: iron, folate, B12, calcium (osteoporosis), weight loss
   => TESTING (must be ON GLUTEN, at least one meal a day for 6 weeks):
        tTG-IgA (first-line) + TOTAL IgA (2 to 3% are IgA-deficient: false negative)
        IgA-deficient -> IgG-based tests (DGP-IgG or tTG-IgG)
        positive -> DUODENAL BIOPSIES (4 or more, including the bulb) to confirm
   => treat: lifelong strict gluten-free diet; DEXA; pneumococcal vaccine (hyposplenism)
```

| Associations | |
|---|---|
| Dermatitis herpetiformis | Itchy blisters on elbows and knees |
| Type 1 diabetes, autoimmune thyroid disease | Screen them |
| IgA deficiency, Down syndrome | Higher risk |
| Enteropathy-associated T-cell lymphoma | Long-term complication |

> Key point: serology and biopsy turn negative on a gluten-free diet. Reintroduce gluten for 6 weeks before testing.', '{"0": "After three months off gluten, the antibodies may have fallen to normal, giving a false negative.\n\n**Would be correct if** she were still eating gluten normally.", "1": "Many people with non-coeliac gluten sensitivity or IBS feel better without wheat. A lifelong diet needs a firm diagnosis.\n\n**Would be correct if** she had confirmed coeliac disease (positive serology and biopsy) and the question asked how to judge her response to the diet.", "2": "HLA-DQ2/DQ8 is present in about 30 to 40% of the general population, so a positive result does not confirm the diagnosis. Its value is that a NEGATIVE result almost rules coeliac disease out.\n\n**Would be correct if** the question asked how to EXCLUDE coeliac disease in someone already on a strict gluten-free diet who cannot face a gluten challenge.", "4": "Capsule endoscopy is used for obscure small-bowel bleeding or suspected complications. It is not a diagnostic test for coeliac disease.\n\n**Would be correct if** she had known coeliac disease that stopped responding to the diet (refractory disease), raising concern about lymphoma or ulcerative jejunitis."}'),
  ('MED-0047', 'Medicine', 'Gastroenterology and hepatology', 'Crohn disease vs ulcerative colitis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 23-year-old man has had diarrhoea, right lower abdominal pain and weight loss for eight months. He has a perianal fistula and mouth ulcers. Colonoscopy shows patchy deep ulcers in the terminal ileum and caecum with normal mucosa in between, and biopsies show non-caseating granulomas. Which diagnosis fits best?', '["Ulcerative colitis", "Crohn disease", "Intestinal tuberculosis", "Irritable bowel syndrome", "Ischaemic colitis"]', 1, 1, '## Telling the two IBDs apart

| Feature | CROHN DISEASE | ULCERATIVE COLITIS |
|---|---|---|
| Site | Mouth to anus; TERMINAL ILEUM commonest | RECTUM, spreading upward continuously |
| Pattern | SKIP lesions | Continuous |
| Depth | TRANSMURAL | Mucosa only |
| Endoscopy | Deep fissuring ulcers, COBBLESTONING | Diffuse erythema, friable mucosa, pseudopolyps |
| Histology | Non-caseating GRANULOMAS | Crypt abscesses, goblet cell loss |
| Complications | FISTULAE, strictures, PERIANAL disease, abscess | Toxic megacolon, colorectal cancer, PSC |
| Smoking | WORSENS | Protective |
| Bleeding | Less | Bloody diarrhoea typical |

```flow
Young adult + chronic diarrhoea + RIF pain + weight loss
   -> perianal fistula + skip lesions + granulomas -> CROHN
   -> exclude intestinal TB first in Pakistan (TB also likes the ILEOCAECAL region):
        TB: CASEATING granulomas, AFB, transverse ulcers, positive IGRA, chest X-ray
   => Crohn treatment: steroids for flares (budesonide for ileal disease),
      azathioprine or methotrexate to maintain, anti-TNF (infliximab, adalimumab),
      STOP SMOKING, surgery for strictures or complications
```

> Key point: skip lesions, transmural disease, fistulae and non-caseating granulomas = Crohn disease.', '{"0": "UC starts in the rectum and spreads continuously, is limited to the mucosa, and does not cause fistulae or ileal ulcers (apart from mild backwash ileitis).\n\n**Would be correct if** he had bloody diarrhoea with continuous inflammation from the rectum upward and crypt abscesses on biopsy.", "2": "Ileocaecal TB is the main mimic in Pakistan, but its granulomas are CASEATING, and perianal fistula with mouth ulcers favours Crohn.\n\n**Would be correct if** biopsy showed caseating granulomas or AFB, with transverse ulcers, a patulous ileocaecal valve and evidence of pulmonary TB.", "3": "IBS does not cause weight loss, fistulae, ulcers or granulomas. These are red flags against a functional disorder.\n\n**Would be correct if** a young adult had abdominal pain relieved by defecation and a change in bowel habit, with no red flags and normal investigations.", "4": "Ischaemic colitis affects older people with vascular disease, at watershed areas such as the splenic flexure. It does not cause chronic fistulising disease.\n\n**Would be correct if** an elderly patient with atrial fibrillation or vascular disease had sudden left-sided pain with bloody diarrhoea."}'),
  ('MED-0048', 'Medicine', 'Gastroenterology and hepatology', 'Acute severe ulcerative colitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman with known ulcerative colitis has passed bloody stools 9 times a day for four days. Her temperature is 38.1 C, her pulse is 104, her haemoglobin is 10.2 g/dL and her CRP is 85 mg/L. Abdominal X-ray shows no colonic dilatation. Stool tests for C. difficile and other pathogens are pending. What is the most appropriate initial treatment?', '["Oral mesalazine dose increase and outpatient review", "Urgent colectomy", "Loperamide and codeine to reduce stool frequency", "Admit, IV hydrocortisone 100 mg four times daily, VTE prophylaxis, and daily review", "Start infliximab before giving steroids"]', 3, 3, '## Truelove and Witts criteria

**ACUTE SEVERE colitis** = 6 or more bloody stools a day PLUS at least one of:

| Sign | Cut-off | Her |
|---|---|---|
| Temperature | Above 37.8 C | YES |
| Pulse | Above 90 | YES |
| Haemoglobin | Under 10.5 g/dL | YES |
| ESR / CRP | ESR above 30 / CRP above 30 | YES |

```flow
Acute severe UC -> ADMIT (a medical emergency)
   -> IV HYDROCORTISONE 100 mg four times daily (or methylprednisolone)
   -> LMWH (high VTE risk, even with bleeding), fluids, potassium
   -> stool cultures, C. difficile, flexible sigmoidoscopy (exclude CMV)
   -> daily abdominal X-ray if concerned: colon over 5.5 cm = TOXIC MEGACOLON
   -> DAY 3 review: still over 8 stools, or 3 to 8 with CRP above 45
      -> RESCUE: INFLIXIMAB or CICLOSPORIN
   -> no response, or megacolon or perforation -> COLECTOMY
   => AVOID: antidiarrhoeals, opioids, anticholinergics, NSAIDs (they trigger megacolon)
```

> Key point: six bloody stools a day plus systemic upset = admit for IV steroids. Rescue therapy or surgery decision on day 3.', '{"0": "Oral 5-ASA is for mild to moderate flares. Systemic features make this a severe flare needing admission and IV steroids.\n\n**Would be correct if** she had a mild to moderate flare: fewer than 6 stools a day and no fever, tachycardia or anaemia.", "1": "Surgery is for failed medical treatment, toxic megacolon, perforation or massive bleeding. None is present yet.\n\n**Would be correct if** she had toxic megacolon (colon over 5.5 cm) or perforation, or failed rescue therapy.", "2": "Antimotility drugs and opioids can precipitate TOXIC MEGACOLON in severe colitis.\n\n**Would be correct if** she had irritable bowel syndrome with diarrhoea, or mild infective diarrhoea without blood or fever.", "4": "Infliximab is RESCUE therapy for steroid-refractory severe UC, usually decided on day 3. IV steroids come first.\n\n**Would be correct if** she had not responded to 3 days of IV hydrocortisone (and TB and hepatitis B had been screened for)."}'),
  ('MED-0049', 'Medicine', 'Gastroenterology and hepatology', 'Confirming H. pylori eradication', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 40-year-old man with a duodenal ulcer and a positive H. pylori stool antigen has completed a 14-day course of eradication therapy. He has stopped his PPI. What is the best way to confirm eradication?', '["Urea breath test (or stool antigen) at least 4 weeks after antibiotics and 2 weeks off the PPI", "H. pylori serology (IgG antibody) one week after treatment", "Repeat stool antigen the day after finishing antibiotics", "No test, because a full course is always successful", "Endoscopy with biopsy for every patient"]', 0, 0, '## Timing makes the test valid

```flow
H. pylori: urease-producing, spiral, Gram-negative
   -> gastritis, DUODENAL and gastric ULCERS, gastric adenocarcinoma, MALT lymphoma
   -> eradication: PPI + two antibiotics for 14 days
        (clarithromycin + amoxicillin or metronidazole;
         where clarithromycin resistance is high, as in Pakistan,
         BISMUTH QUADRUPLE therapy is preferred)
   -> TEST OF CURE:
        UREA BREATH TEST or STOOL ANTIGEN
        at least 4 WEEKS after antibiotics
        at least 2 WEEKS after stopping the PPI
   => antibiotics and PPIs SUPPRESS the bacteria: testing too early -> FALSE NEGATIVE
   => serology stays positive for months to years -> useless for cure
```

| Test | Use |
|---|---|
| Urea breath test | Diagnosis and test of cure (best non-invasive) |
| Stool antigen | Diagnosis and test of cure |
| Serology | Diagnosis only (cannot tell past from current infection) |
| Biopsy urease (CLO) test, histology, culture | When endoscopy is needed anyway; culture for resistance |

> Key point: confirm eradication with a breath or stool test at least 4 weeks after antibiotics and 2 weeks off the PPI. Never use serology.', '{"1": "Antibodies persist long after cure, so serology cannot tell whether eradication worked.\n\n**Would be correct if** the question asked about initial diagnosis in a patient who could not stop a PPI or had recent antibiotics (serology is not affected by them).", "2": "Testing straight after antibiotics gives a false-negative result, because the bacteria are suppressed but may still be present.\n\n**Would be correct if** the test were done after the right interval (at least 4 weeks after antibiotics).", "3": "Eradication fails in a significant proportion (10 to 20% or more with clarithromycin-based therapy where resistance is high), and residual infection carries a risk of ulcer recurrence.\n\n**Would be correct if** eradication had already been confirmed by a correctly timed breath or stool test and he now had no symptoms.", "4": "Endoscopy is not needed just to confirm eradication. It is indicated for a gastric ulcer (to confirm healing and exclude cancer) or alarm features.\n\n**Would be correct if** he had a GASTRIC ulcer (repeat endoscopy at 6 to 8 weeks), or red flags such as weight loss, dysphagia or persistent vomiting."}'),
  ('MED-0050', 'Medicine', 'Gastroenterology and hepatology', 'Wilson disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 17-year-old boy has a tremor, slurred speech and declining school performance. His ALT is raised, and slit-lamp examination shows a golden-brown ring at the edge of the cornea. Which pair of findings confirms the likely diagnosis?', '["High serum ferritin and high transferrin saturation", "Low serum ceruloplasmin and high 24-hour urinary copper", "Low serum alpha-1 antitrypsin", "Positive antimitochondrial antibody", "High serum ceruloplasmin and low urinary copper"]', 1, 1, '## Copper that cannot leave the liver

```flow
ATP7B mutation (chromosome 13), autosomal RECESSIVE
   -> copper is not excreted into BILE and not loaded onto ceruloplasmin
   -> copper accumulates in the LIVER: hepatitis, cirrhosis, acute liver failure
      (often with Coombs-negative HAEMOLYSIS)
   -> spills into the BRAIN (basal ganglia): tremor, dysarthria, dystonia,
      parkinsonism, psychiatric change
   -> CORNEA: KAYSER-FLEISCHER rings (Descemet membrane)
   => tests: LOW serum CERULOPLASMIN, HIGH 24-hour URINARY COPPER,
      high hepatic copper on biopsy, ATP7B genetics
   => treat: CHELATION (penicillamine or trientine), then ZINC (blocks gut absorption);
      LIVER TRANSPLANT for acute liver failure
```

| Disease | Key test |
|---|---|
| Wilson | Low ceruloplasmin, high urinary copper |
| Haemochromatosis | High ferritin, transferrin saturation over 45%, HFE gene |
| Alpha-1 antitrypsin deficiency | Low AAT, PiZZ |
| Primary biliary cholangitis | AMA |
| Autoimmune hepatitis | ANA/ASMA, high IgG |

> Key point: young person + liver disease + movement disorder + Kayser-Fleischer rings = Wilson disease. Low ceruloplasmin, high urinary copper.', '{"0": "Iron overload (haemochromatosis) causes liver disease, diabetes and bronze skin in middle age. It does not cause KF rings or a movement disorder in teenagers.\n\n**Would be correct if** a 50-year-old man had cirrhosis, diabetes, skin pigmentation and arthropathy of the 2nd and 3rd MCP joints.", "2": "AAT deficiency causes liver disease and early emphysema, not neurological disease or corneal rings.\n\n**Would be correct if** a young non-smoker had basal panacinar emphysema and liver disease.", "3": "AMA is the marker of primary biliary cholangitis, a cholestatic disease of middle-aged women.\n\n**Would be correct if** a 50-year-old woman had itching, fatigue and a raised ALP.", "4": "This is the reverse of Wilson disease. Ceruloplasmin is LOW because copper cannot be loaded onto it, and urinary copper is HIGH.\n\n**Would be correct if** the question asked about a pregnant woman or one on oestrogen with cholestasis, where ceruloplasmin rises and urinary copper may be normal."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0051', 'Medicine', 'Gastroenterology and hepatology', 'Hereditary haemochromatosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man has tiredness, painful knuckles of the 2nd and 3rd fingers, erectile dysfunction and newly diagnosed diabetes. His skin looks tanned. Ferritin is 2,100 ug/L, transferrin saturation 78%, and ALT mildly raised. HFE genotyping shows C282Y homozygosity. What is the main treatment?', '["Regular venesection until ferritin is about 50 ug/L, then maintenance", "Oral deferasirox as first-line", "Oral iron chelation with penicillamine", "A low-iron diet alone", "Liver transplantation"]', 0, 0, '## Iron that the gut keeps absorbing

```flow
HFE mutation (C282Y), autosomal RECESSIVE, common in northern Europeans
   -> low HEPCIDIN -> the gut keeps absorbing iron
   -> iron deposits over decades (women later: menstruation protects)
   -> LIVER: fibrosis, CIRRHOSIS, hepatocellular carcinoma
   -> PANCREAS: DIABETES (''bronze diabetes'')
   -> SKIN: bronze or slate-grey pigmentation
   -> JOINTS: arthropathy of 2nd and 3rd MCP joints, chondrocalcinosis
   -> HEART: dilated cardiomyopathy, arrhythmia
   -> PITUITARY: hypogonadism, erectile dysfunction
   => screen: TRANSFERRIN SATURATION over 45% + high ferritin -> HFE genotype
   => TREAT: VENESECTION (500 mL weekly) until ferritin about 50, then lifelong maintenance
   => ferritin over 1,000: assess for cirrhosis (biopsy or elastography)
   => screen first-degree relatives
```

| | Venesection | Chelation (desferrioxamine, deferasirox) |
|---|---|---|
| Hereditary haemochromatosis | FIRST LINE | Only if venesection impossible |
| Transfusional overload (thalassaemia) | Not possible (anaemic) | FIRST LINE |

> Key point: hereditary haemochromatosis is treated by venesection. Chelation is for transfusion-dependent patients such as those with thalassaemia.', '{"1": "Chelators are expensive and have side effects. They are used when the patient is anaemic and cannot be venesected.\n\n**Would be correct if** this were transfusional iron overload in beta-thalassaemia major, which is common in Pakistan.", "2": "Penicillamine chelates COPPER (Wilson disease), not iron.\n\n**Would be correct if** the diagnosis were Wilson disease with low ceruloplasmin and Kayser-Fleischer rings.", "3": "Diet alone barely changes total body iron in established overload. Advice to avoid iron supplements, vitamin C supplements and raw shellfish is an add-on only.\n\n**Would be correct if** the question asked about lifestyle advice ADDED to venesection: avoid iron and vitamin C supplements and raw shellfish (Vibrio vulnificus).", "4": "Transplantation is for decompensated cirrhosis or liver cancer. He has only mild liver changes, and venesection prevents progression.\n\n**Would be correct if** he had decompensated cirrhosis (ascites, encephalopathy, variceal bleeding) or early hepatocellular carcinoma within transplant criteria."}'),
  ('MED-0052', 'Medicine', 'Gastroenterology and hepatology', 'Autoimmune hepatitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old woman with hypothyroidism has had fatigue and jaundice for six weeks. ALT is 820 U/L, ALP is mildly raised, IgG is markedly raised, and anti-smooth muscle and antinuclear antibodies are positive. Viral hepatitis serology, ceruloplasmin and drug history are negative. Liver biopsy shows interface hepatitis with plasma cells. What is the most appropriate treatment?', '["Ursodeoxycholic acid", "Tenofovir", "Penicillamine", "Prednisolone, then azathioprine as maintenance", "Observation, as it will settle by itself"]', 3, 3, '## Recognising autoimmune hepatitis

```flow
Young or middle-aged woman, often with other autoimmune disease
   -> HEPATITIC pattern: very high ALT/AST, modest ALP
   -> HIGH IgG (polyclonal)
   -> antibodies:
        Type 1 (commonest): ANA, anti-SMOOTH MUSCLE (ASMA)
        Type 2 (children): anti-LKM1
   -> biopsy: INTERFACE HEPATITIS, PLASMA CELLS, rosettes
   -> exclude viruses (HBV, HCV, HEV), drugs, Wilson, alcohol
   => PREDNISOLONE to induce remission
   => AZATHIOPRINE (check TPMT) as steroid-sparing maintenance
   => budesonide if no cirrhosis; mycophenolate if azathioprine is not tolerated
   => untreated: progresses to cirrhosis
```

| Disease | Pattern | Marker | Treatment |
|---|---|---|---|
| Autoimmune hepatitis | Hepatitic (ALT very high) | ASMA, ANA, high IgG | Steroids + azathioprine |
| Primary biliary cholangitis | Cholestatic (ALP high) | AMA, high IgM | Ursodeoxycholic acid |
| Primary sclerosing cholangitis | Cholestatic | p-ANCA; MRCP beading | No proven drug; transplant |

> Key point: hepatitic LFTs + high IgG + ASMA/ANA + interface hepatitis with plasma cells = autoimmune hepatitis. Steroids then azathioprine.', '{"0": "Ursodeoxycholic acid treats the CHOLESTATIC disease primary biliary cholangitis. It does not control autoimmune liver inflammation.\n\n**Would be correct if** a middle-aged woman had itching, a high ALP and a positive antimitochondrial antibody.", "1": "Tenofovir treats hepatitis B (and HIV). Her viral serology is negative.\n\n**Would be correct if** she had chronic hepatitis B with high viral load and raised ALT, or significant fibrosis.", "2": "Penicillamine chelates copper in Wilson disease. Her ceruloplasmin is normal and the antibody pattern points to autoimmune hepatitis.\n\n**Would be correct if** she had low ceruloplasmin, high urinary copper and Kayser-Fleischer rings.", "4": "Untreated autoimmune hepatitis with this degree of inflammation often progresses to cirrhosis or liver failure. Treatment improves survival markedly.\n\n**Would be correct if** she had very mild disease with only minimal inflammation on biopsy, where some specialists observe closely."}'),
  ('MED-0053', 'Medicine', 'Gastroenterology and hepatology', 'Primary biliary cholangitis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old woman has had generalised itching and fatigue for a year. She has xanthelasma. ALP is 480 U/L (three times normal), GGT is raised, and bilirubin and ALT are normal. Ultrasound shows no bile duct dilatation. Antimitochondrial antibody is strongly positive. What is the first-line treatment?', '["Prednisolone and azathioprine", "ERCP with stenting", "Cholecystectomy", "Interferon alpha", "Ursodeoxycholic acid"]', 0, 4, '## Autoimmune destruction of the small bile ducts

```flow
Middle-aged WOMAN (about 9 in 10)
   -> T-cell attack on INTRAHEPATIC SMALL bile ducts
   -> CHOLESTASIS: high ALP and GGT, later bilirubin
   -> ITCH (often first), FATIGUE, XANTHELASMA (high cholesterol),
      hepatomegaly, later jaundice
   -> associations: Sjogren, thyroid disease, coeliac, systemic sclerosis
   -> ANTIMITOCHONDRIAL ANTIBODY (M2) in over 90%, raised IgM
   -> ultrasound: NO duct dilatation (the ducts are too small to see)
   => URSODEOXYCHOLIC ACID (13 to 15 mg/kg): slows progression, improves survival
   => inadequate response: add OBETICHOLIC ACID or a fibrate
   => itch: cholestyramine, then rifampicin, naltrexone, sertraline
   => fat-soluble vitamins (A, D, E, K), bone density; transplant if end-stage
```

> Key point: middle-aged woman + itch + raised ALP + AMA = primary biliary cholangitis. Treat with ursodeoxycholic acid.', '{"0": "Immunosuppression treats autoimmune hepatitis (hepatitic, ASMA, high IgG). PBC does not respond to it.\n\n**Would be correct if** the pattern were hepatitic (very high ALT) with ASMA/ANA, high IgG and interface hepatitis on biopsy.", "1": "PBC affects the small intrahepatic ducts and the large ducts are normal, so there is nothing to stent.\n\n**Would be correct if** ultrasound showed a dilated common bile duct from a stone or stricture causing obstructive jaundice.", "2": "Gallbladder removal does not affect autoimmune small-duct disease.\n\n**Would be correct if** she had symptomatic gallstones, such as recurrent biliary colic or cholecystitis.", "3": "Interferon is an old treatment for viral hepatitis. It has no role in PBC.\n\n**Would be correct if** the question asked about historical treatment of chronic hepatitis B or C before oral antivirals."}'),
  ('MED-0054', 'Medicine', 'Gastroenterology and hepatology', 'Primary sclerosing cholangitis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man with ulcerative colitis has a raised ALP and GGT on routine blood tests, with normal ultrasound apart from mildly irregular ducts. MRCP shows multiple strictures and dilatations of the intrahepatic and extrahepatic bile ducts. AMA is negative. Which long-term risk is the most important to monitor for?', '["Hepatitis B reactivation", "Cholangiocarcinoma, alongside colorectal cancer surveillance", "Gallbladder rupture", "Wilson disease", "Pancreatic pseudocyst"]', 1, 1, '## Beaded ducts and cancer risk

```flow
Young or middle-aged MAN, about 70% have IBD (usually ulcerative colitis)
   -> inflammation and fibrosis of INTRA- and EXTRAHEPATIC bile ducts
   -> MRCP: multifocal strictures and dilatations, ''BEADING''
   -> cholestatic LFTs, p-ANCA often positive, AMA negative
   -> complications:
        CHOLANGIOCARCINOMA (lifetime risk 10 to 20%)
        COLORECTAL CANCER (yearly colonoscopy when PSC + UC)
        gallbladder cancer (polyps), cholangitis, cirrhosis
   => no drug proven to change outcome (ursodeoxycholic acid at modest dose is debated)
   => dominant stricture: ERCP with brushings (exclude cancer) and dilatation
   => end-stage: LIVER TRANSPLANT
```

| Cholestatic disease | Who | Antibody | Imaging |
|---|---|---|---|
| PBC | Middle-aged woman | AMA | Normal large ducts |
| PSC | Young man with UC | p-ANCA | Beaded ducts on MRCP |

> Key point: PSC + UC carries a high risk of cholangiocarcinoma and colorectal cancer. Screen with yearly colonoscopy and watch for dominant strictures.', '{"0": "Hepatitis B reactivation matters when giving immunosuppression or chemotherapy to a carrier. It is not a specific complication of PSC.\n\n**Would be correct if** an HBsAg-positive (or anti-HBc-positive) patient were starting rituximab, chemotherapy or high-dose steroids.", "2": "Gallbladder rupture is a rare complication of acute cholecystitis. PSC does raise gallbladder polyp and cancer risk, but rupture is not the key concern.\n\n**Would be correct if** an elderly diabetic had untreated acute cholecystitis with gangrene.", "3": "Wilson disease is a genetic copper disorder, not a complication of PSC.\n\n**Would be correct if** a teenager had hepatitis, a movement disorder and Kayser-Fleischer rings.", "4": "Pseudocysts follow acute pancreatitis. PSC affects bile ducts, not the pancreas, although IgG4 disease can affect both.\n\n**Would be correct if** a patient had persistent pain and a fluid collection four weeks after acute pancreatitis."}'),
  ('MED-0055', 'Medicine', 'Gastroenterology and hepatology', 'Acute pancreatitis management', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman with gallstones has severe epigastric pain radiating to the back and vomiting. Serum lipase is 8 times normal. She is not jaundiced, her bilirubin is normal, and ultrasound shows gallbladder stones with a normal common bile duct. She has no signs of infection. Which management is most appropriate in the first 48 hours?', '["Prophylactic IV meropenem for all patients", "Nil by mouth for at least a week with total parenteral nutrition", "Urgent ERCP within 24 hours", "Immediate cholecystectomy on the day of admission", "Goal-directed IV fluids (e.g. Ringer''s lactate), analgesia, and early oral or enteral feeding as tolerated"]', 0, 4, '## Supportive care is the treatment

```flow
Causes: GALLSTONES, ETHANOL, trauma, steroids, mumps, autoimmune, scorpion venom,
   hypertriglyceridaemia, hypercalcaemia, ERCP, drugs (azathioprine, thiazides, valproate)
   -> diagnosis: 2 of 3: typical pain, LIPASE/amylase over 3 times normal, imaging
   -> severity: Glasgow (Imrie), Ranson, APACHE II, CRP over 150 at 48 hours, organ failure
   => FLUIDS: goal-directed, moderate (Ringer''s lactate preferred);
      avoid over-aggressive volumes (WATERFALL trial)
   => ANALGESIA (opioids are fine)
   => EARLY FEEDING: oral as tolerated, or ENTERAL (NG/NJ) if not; avoid parenteral
   => NO prophylactic antibiotics (only for proven infection or infected necrosis)
   => ERCP only for CHOLANGITIS or persistent biliary obstruction
   => mild gallstone pancreatitis -> CHOLECYSTECTOMY during the SAME admission
```

> Key point: acute pancreatitis needs fluids, pain relief and early feeding. Antibiotics only for infection, ERCP only for cholangitis or obstruction.', '{"0": "Prophylactic antibiotics do not reduce infected necrosis or death in acute pancreatitis, and they promote resistant and fungal infections.\n\n**Would be correct if** she had cholangitis, or infected necrosis (gas in the collection on CT or a positive aspirate) after the first week.", "1": "Prolonged fasting allows gut barrier failure and bacterial translocation. Early enteral feeding reduces infection and death compared with TPN.\n\n**Would be correct if** she had prolonged ileus or a gut that cannot be used at all, when parenteral nutrition becomes necessary.", "2": "Urgent ERCP helps only in cholangitis or persistent common bile duct obstruction. Her bilirubin and bile duct are normal.\n\n**Would be correct if** she had fever, jaundice and a dilated CBD (ascending cholangitis), or a stone visibly stuck in the duct.", "3": "In MILD gallstone pancreatitis cholecystectomy is done during the same admission once she has recovered, not on day one while she is acutely unwell.\n\n**Would be correct if** the pancreatitis had settled within the same admission (the timing for mild disease), to prevent recurrence."}'),
  ('MED-0056', 'Medicine', 'Gastroenterology and hepatology', 'Achalasia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman has had difficulty swallowing both solids and liquids from the start, regurgitation of undigested food at night and weight loss over two years. Barium swallow shows a dilated oesophagus tapering smoothly to a narrow ''bird''s beak'' at the lower end. Which investigation confirms the diagnosis?', '["24-hour pH monitoring", "CT of the chest", "Upper GI endoscopy alone", "Serum anti-tTG antibodies", "High-resolution oesophageal manometry"]', 0, 4, '## A sphincter that will not open

```flow
Loss of inhibitory neurons in the myenteric (Auerbach) plexus
   -> the LOWER OESOPHAGEAL SPHINCTER fails to RELAX
   -> the oesophageal body loses PERISTALSIS
   -> DYSPHAGIA to SOLIDS AND LIQUIDS from the start (motility disorder)
   -> regurgitation, aspiration at night, chest pain, slow weight loss
   -> barium: dilated oesophagus, BIRD''S BEAK
   => GOLD STANDARD: MANOMETRY
        incomplete LES relaxation (raised integrated relaxation pressure)
        + absent peristalsis (Chicago classification types I to III)
   => ENDOSCOPY is still needed to exclude PSEUDOACHALASIA (cancer at the cardia)
   => treat: pneumatic dilatation, laparoscopic HELLER MYOTOMY, or POEM;
      botulinum toxin for the frail
```

| Dysphagia pattern | Think of |
|---|---|
| Solids AND liquids from the start | MOTILITY: achalasia, diffuse spasm |
| Solids first, then liquids, progressive, weight loss | MECHANICAL: CANCER, peptic stricture |
| Intermittent solid bolus, young atopic man | Eosinophilic oesophagitis, Schatzki ring |

> Key point: dysphagia to both solids and liquids + bird''s beak = achalasia. Manometry confirms it; endoscopy excludes cancer.', '{"0": "pH monitoring measures acid reflux. It does not assess sphincter relaxation or peristalsis.\n\n**Would be correct if** the question were about confirming GORD in a patient with reflux symptoms and normal endoscopy, especially before anti-reflux surgery.", "1": "CT can show a dilated oesophagus or a mass, but it cannot measure motility.\n\n**Would be correct if** endoscopy found a tumour and the question asked about staging oesophageal cancer.", "2": "Endoscopy is needed to exclude cancer, but in achalasia it may look normal or show only a dilated oesophagus with food residue. It cannot prove the motility disorder.\n\n**Would be correct if** the history suggested a MECHANICAL cause, such as progressive dysphagia to solids with weight loss in an older smoker.", "3": "Anti-tTG antibodies test for coeliac disease, which does not cause this oesophageal picture.\n\n**Would be correct if** she had chronic diarrhoea, bloating and iron deficiency anaemia."}'),
  ('MED-0057', 'Medicine', 'Gastroenterology and hepatology', 'Barrett oesophagus with dysplasia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man with long-standing reflux has surveillance endoscopy. Biopsies from a 4 cm segment of Barrett oesophagus show high-grade dysplasia, confirmed by two expert pathologists. There is a small visible nodule but no evidence of invasive cancer or spread on staging. What is the most appropriate management?', '["Endoscopic resection of the nodule followed by ablation of the remaining Barrett segment", "High-dose PPI and repeat endoscopy in 3 years", "Oesophagectomy as the only option", "Stop surveillance, as dysplasia regresses on PPIs", "Palliative oesophageal stent"]', 0, 0, '## From reflux to adenocarcinoma

```flow
Chronic acid reflux
   -> squamous epithelium replaced by COLUMNAR epithelium with GOBLET cells
      (intestinal METAPLASIA) = BARRETT
   -> no dysplasia -> low-grade dysplasia -> HIGH-GRADE DYSPLASIA
   -> OESOPHAGEAL ADENOCARCINOMA
   => management by grade:
        no dysplasia: PPI + surveillance every 2 to 5 years (by length)
        indefinite: optimise PPI, repeat in 6 months
        low-grade: endoscopic ABLATION (radiofrequency) or 6-monthly surveillance
        HIGH-GRADE / intramucosal cancer:
             visible lesion -> ENDOSCOPIC RESECTION (EMR/ESD)
             then RADIOFREQUENCY ABLATION of the rest of the segment
        invasive beyond submucosa or nodes -> oesophagectomy / oncology
```

| Oesophageal cancer | Adenocarcinoma | Squamous cell carcinoma |
|---|---|---|
| Site | LOWER third | UPPER and MIDDLE third |
| Risk factors | GORD, Barrett, obesity, white men | SMOKING, ALCOHOL, hot drinks, achalasia, nitrosamines |

> Key point: high-grade dysplasia in Barrett oesophagus is treated endoscopically: resect visible lesions, then ablate the rest.', '{"1": "High-grade dysplasia carries a high risk of progression to cancer (several percent a year). Waiting 3 years is unsafe.\n\n**Would be correct if** he had non-dysplastic Barrett oesophagus of about 3 cm or more (surveillance every 2 to 3 years).", "2": "Oesophagectomy carries significant morbidity and mortality. Endoscopic therapy has equal cancer outcomes for dysplasia and intramucosal cancer.\n\n**Would be correct if** staging showed invasion deep into the submucosa or lymph node spread, or endoscopic therapy had failed.", "3": "PPIs control reflux symptoms but do not reliably reverse dysplasia. Stopping surveillance would miss progression.\n\n**Would be correct if** the question asked about a patient too frail for any treatment, where surveillance would change nothing.", "4": "A stent palliates dysphagia from obstructing, incurable cancer. This lesion is curable.\n\n**Would be correct if** he had advanced, metastatic oesophageal cancer causing dysphagia."}'),
  ('MED-0058', 'Medicine', 'Gastroenterology and hepatology', 'Amoebic liver abscess', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man from Hyderabad, Sindh, had bloody diarrhoea two months ago. He now has fever and right upper quadrant pain worse on deep breathing, with tender hepatomegaly. Ultrasound shows a single 6 cm hypoechoic lesion in the right lobe. Entamoeba histolytica serology is positive. He is stable. What is the most appropriate treatment?', '["Immediate surgical drainage", "Albendazole and PAIR (puncture, aspiration, injection, re-aspiration)", "Metronidazole, followed by a luminal agent such as diloxanide furoate or paromomycin", "Ceftriaxone alone", "Diloxanide furoate alone"]', 2, 2, '## Treat the tissue form, then the gut form

```flow
Faecal-oral spread of E. histolytica CYSTS (contaminated water and food)
   -> trophozoites invade the COLON: flask-shaped ulcers, bloody diarrhoea
   -> via the PORTAL VEIN to the LIVER (usually RIGHT lobe, often single)
   -> fever, RUQ pain, tender liver, raised right hemidiaphragm
   -> ''anchovy sauce'' pus (rarely aspirated now)
   -> SEROLOGY positive in over 90%; ultrasound or CT
   => TISSUE amoebicide: METRONIDAZOLE (or tinidazole) for 7 to 10 days
      (most abscesses respond within 72 hours)
   => then LUMINAL amoebicide: DILOXANIDE FUROATE or PAROMOMYCIN
      (clears cysts in the gut, prevents relapse and spread)
   => ASPIRATE only if: no response in 3 to 5 days, very large (over 5 to 10 cm),
      LEFT lobe (risk of rupture into the pericardium), diagnostic doubt
```

| | Amoebic abscess | Pyogenic abscess | Hydatid cyst |
|---|---|---|---|
| Patient | Young man, endemic area | Older, biliary disease, diabetes | Contact with dogs, sheep |
| Number | Usually single, right lobe | Often multiple | Cyst with daughter cysts |
| Test | Serology | Blood cultures, aspirate | Serology, ''water lily'' sign |
| Treatment | Metronidazole + luminal agent | Drainage + antibiotics | Albendazole + PAIR / surgery |

> Key point: amoebic liver abscess responds to metronidazole without drainage in most cases. Always follow with a luminal agent.', '{"0": "Most amoebic abscesses resolve on metronidazole alone. Surgery is only for rupture or failure of percutaneous drainage.\n\n**Would be correct if** the abscess had ruptured into the peritoneum with peritonitis, or percutaneous drainage had failed.", "1": "Albendazole with PAIR is the treatment for a HYDATID cyst (Echinococcus), not amoebiasis.\n\n**Would be correct if** ultrasound showed a cyst with daughter cysts or a ''water lily'' sign in someone with contact with dogs or sheep, and Echinococcus serology was positive.", "3": "Ceftriaxone has no activity against Entamoeba.\n\n**Would be correct if** this were a PYOGENIC abscess (usually alongside drainage and metronidazole for anaerobes), for example from biliary sepsis.", "4": "Diloxanide acts only in the gut lumen, not on invasive trophozoites in the liver.\n\n**Would be correct if** he were an asymptomatic cyst passer, with cysts in the stool but no invasive disease."}'),
  ('MED-0059', 'Medicine', 'Gastroenterology and hepatology', 'Iron deficiency anaemia in an older adult', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man is found to have a haemoglobin of 9.8 g/dL, MCV 72 fL and ferritin 6 ug/L. He has no visible bleeding, no GI symptoms and eats a normal diet including meat. Coeliac serology is negative. What is the most appropriate next step?', '["Upper GI endoscopy and colonoscopy (bidirectional endoscopy)", "Oral iron and recheck the haemoglobin in a year, with no further tests", "Bone marrow biopsy", "Haemoglobin electrophoresis", "Oral iron and dietary advice only"]', 0, 0, '## Iron deficiency in a man or older woman = look for GI blood loss

```flow
Iron deficiency anaemia (low Hb, LOW MCV, LOW FERRITIN)
   -> man, or postmenopausal woman, with no obvious cause
   -> assume OCCULT GI BLOOD LOSS until proven otherwise
   -> coeliac serology (malabsorption), urinalysis (renal tract cancer)
   => BIDIRECTIONAL ENDOSCOPY: OGD + COLONOSCOPY
        (right-sided COLON CANCER often presents only with anaemia)
        (or CT colonography if colonoscopy is unsuitable)
   => start oral iron, but never instead of investigation
   => both normal and anaemia persists -> small bowel: capsule endoscopy
```

| Microcytic anaemia | Ferritin | Clue |
|---|---|---|
| Iron deficiency | LOW | Blood loss, poor diet, malabsorption |
| Thalassaemia trait | Normal | MCV very low for the Hb level; Mentzer index under 13; HbA2 raised in beta-trait |
| Anaemia of chronic disease | Normal or HIGH | Inflammation, CKD |
| Sideroblastic anaemia | High | Ringed sideroblasts in marrow |

> Key point: unexplained iron deficiency anaemia in a man or postmenopausal woman needs upper and lower GI endoscopy to exclude cancer.', '{"1": "Treating the anaemia without finding the cause could miss a colorectal or gastric cancer while it is still curable.\n\n**Would be correct if** a cause had already been found and treated (for example a benign bleeding ulcer) and he was being followed up.", "2": "Marrow biopsy is not needed when the ferritin is clearly low. It is used in unexplained anaemia with a normal or high ferritin, or abnormal cells in the blood.\n\n**Would be correct if** he had pancytopenia, abnormal cells on the blood film, or sideroblastic or unexplained anaemia.", "3": "Electrophoresis looks for thalassaemia or haemoglobin variants. His ferritin is very low, which confirms iron deficiency.\n\n**Would be correct if** his ferritin were normal with a very low MCV for the degree of anaemia, a family history of thalassaemia, or a high red cell count.", "4": "Dietary iron deficiency is rare in a man eating a normal diet including meat. The cause must be found.\n\n**Would be correct if** a young, menstruating vegetarian woman had iron deficiency with heavy periods and no red flags."}'),
  ('MED-0060', 'Medicine', 'Gastroenterology and hepatology', 'Gilbert syndrome', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 20-year-old student notices yellow eyes during Ramadan fasting and after a bout of flu. Bilirubin is 48 umol/L, almost all unconjugated. ALT, ALP, albumin and blood count are normal, with a normal reticulocyte count and no haemolysis on the blood film. What is the most appropriate management?', '["Liver biopsy", "Ursodeoxycholic acid", "Reassurance, as no treatment is needed", "MRCP to look for bile duct obstruction", "Phototherapy"]', 2, 2, '## A harmless cause of jaundice

```flow
Reduced activity of UGT1A1 (UDP-glucuronyl transferase), autosomal recessive (promoter variant)
   -> less bilirubin CONJUGATION
   -> mild UNCONJUGATED hyperbilirubinaemia
   -> rises with FASTING, ILLNESS, stress, dehydration, exercise
   -> otherwise normal LFTs, NO HAEMOLYSIS
   => REASSURE: benign, no liver damage, no treatment
   => note: slower clearance of some drugs (irinotecan toxicity)
```

| Inherited hyperbilirubinaemia | Type | Severity |
|---|---|---|
| GILBERT | Unconjugated | Mild, benign, common (about 5%) |
| Crigler-Najjar type I | Unconjugated | Absent enzyme, KERNICTERUS in infancy |
| Crigler-Najjar type II | Unconjugated | Responds to PHENOBARBITAL |
| Dubin-Johnson | CONJUGATED | Benign; BLACK liver |
| Rotor | Conjugated | Benign; normal liver colour |

> Key point: mild unconjugated jaundice with fasting or illness, normal LFTs and no haemolysis = Gilbert syndrome. Reassure.', '{"0": "A biopsy is invasive and would be normal. The diagnosis is made clinically and biochemically.\n\n**Would be correct if** he had unexplained persistently abnormal liver ENZYMES and non-invasive tests had not found the cause.", "1": "Ursodeoxycholic acid treats cholestatic disease. Gilbert syndrome has no cholestasis and needs no drug.\n\n**Would be correct if** he had primary biliary cholangitis or intrahepatic cholestasis of pregnancy.", "3": "Obstruction raises CONJUGATED bilirubin, ALP and GGT. His bilirubin is unconjugated and the other tests are normal.\n\n**Would be correct if** he had conjugated hyperbilirubinaemia with a raised ALP and dilated ducts on ultrasound.", "4": "Phototherapy treats unconjugated jaundice in newborns at risk of kernicterus. A healthy adult with mild Gilbert syndrome does not need it.\n\n**Would be correct if** a newborn had severe unconjugated jaundice above the treatment threshold, or Crigler-Najjar type I."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0041' AND 'MED-0060';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
