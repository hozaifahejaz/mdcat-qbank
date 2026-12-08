-- PGET Paper I and FCPS Part 1: Pharmacology, Blood and gastrointestinal drugs, 20 questions (PHA-0161 to PHA-0180).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0161', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Iron therapy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with iron deficiency anaemia on oral ferrous sulphate has a haemoglobin that has not risen after four weeks. Which explanation should be considered first, and what response confirms adequate treatment?', '["Treatment failure means the diagnosis is wrong and iron should be stopped", "Poor adherence or impaired absorption; an adequate response is a haemoglobin rise of about 20 g/L in 4 weeks with a reticulocytosis within a week", "A haemoglobin rise of 5 g/L in 4 weeks is an adequate response", "Intravenous iron should always be used first line", "Iron should be taken with tea and food to improve absorption"]', 1, 1, '## Judging the response

```flow
Adequate oral iron therapy
   -> reticulocytosis within 5 to 10 days
   -> haemoglobin rises about 20 g/L every 3 to 4 weeks
   -> continue for 3 MONTHS AFTER the haemoglobin normalises
      to replenish iron stores (ferritin)
NO response -> consider:
   1. not taking it (gastrointestinal effects are the commonest reason)
   2. not absorbing it (coeliac disease, atrophic gastritis, PPI, H pylori,
      previous gastric surgery)
   3. continuing blood loss exceeding replacement
   4. wrong diagnosis (thalassaemia trait, anaemia of chronic disease,
      B12 or folate deficiency, myelodysplasia)
```

| Improving oral iron tolerance and absorption | Detail |
|---|---|
| Take on an empty stomach with vitamin C or orange juice | acid and ascorbate aid absorption |
| Avoid tea, coffee, milk, calcium, antacids, PPIs around the dose | these chelate or raise pH |
| Alternate-day or once-daily dosing | hepcidin rises after a dose, blocking absorption for about 24 h: less frequent dosing absorbs MORE total iron |
| Change the salt or preparation if intolerant | - |

| Intravenous iron indications | - |
|---|---|
| Intolerance or failure of oral iron, malabsorption, inflammatory bowel disease, chronic kidney disease, late pregnancy with severe deficiency, need for rapid correction |

> **Key point:** Once-daily or alternate-day dosing is now preferred over three-times-daily dosing. Hepcidin released after a dose blocks further absorption for about 24 hours, so splitting the dose actually reduces total iron absorbed while increasing side effects.

## Adverse effects and safety

Oral iron causes nausea, constipation, diarrhoea and black stools (which do not indicate bleeding). Overdose in children is a medical emergency causing a corrosive gastritis then hepatic failure, treated with desferrioxamine.', '{"0": "Non-response does not mean the diagnosis is wrong until adherence, absorption and ongoing loss have been excluded, and stopping iron in a genuinely deficient patient is harmful.\n\n**Would be correct if** investigation had shown a different cause, such as thalassaemia trait with a normal ferritin.", "2": "A rise of 5 g/L in four weeks is an inadequate response and should prompt the review described, not reassurance.\n\n**Would be correct if** the question had asked what constitutes a poor response.", "3": "Oral iron is cheap, effective and first line for most patients; intravenous iron is reserved for specific indications.\n\n**Would be correct if** the patient had had inflammatory bowel disease, severe intolerance, malabsorption or a need for rapid correction.", "4": "Tea contains tannins and food raises gastric pH, both of which markedly reduce iron absorption.\n\n**Would be correct if** the question had asked what reduces iron absorption."}'),
  ('PHA-0162', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Vitamin B12 and folate', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with a macrocytic anaemia and paraesthesiae is given folic acid before vitamin B12 results return, and the neurological symptoms worsen markedly. Which mechanism explains this?', '["Folic acid is directly neurotoxic at therapeutic doses", "Folic acid causes a thiamine deficiency that damages the cord", "Folic acid blocks the absorption of B12 from the terminal ileum", "The neurological symptoms are unrelated to either vitamin", "Folate given in B12 deficiency corrects the anaemia but allows subacute combined degeneration of the cord to progress"]', 0, 4, '## Why order matters

```flow
B12 is required for TWO reactions:
   1. methylmalonyl-CoA mutase (methylmalonyl-CoA -> succinyl-CoA)
      -> failure causes accumulation of methylmalonic acid
      -> abnormal myelin -> NEUROLOGICAL damage
   2. methionine synthase (homocysteine + methyl-THF -> methionine + THF)
      -> needed for DNA synthesis -> megaloblastic anaemia

Give FOLATE alone in B12 deficiency
   -> bypasses the second reaction -> ANAEMIA IMPROVES
   -> the first reaction is untouched
   -> and folate consumes the remaining B12 in the methyl-folate trap
   -> SUBACUTE COMBINED DEGENERATION PROGRESSES
      dorsal columns (vibration, proprioception), corticospinal tracts,
      peripheral nerves, optic atrophy, dementia
=> ALWAYS replace B12 FIRST, or give both together
```

| Feature | B12 deficiency | Folate deficiency |
|---|---|---|
| Neurological signs | yes | no (except in pregnancy, neural tube defects) |
| Methylmalonic acid | raised | normal |
| Homocysteine | raised | raised |
| Common causes | pernicious anaemia, gastrectomy, ileal disease or resection, metformin, PPI, vegan diet, fish tapeworm | poor diet, alcohol, pregnancy, haemolysis, methotrexate, phenytoin, trimethoprim, coeliac disease |

> **Key point:** Giving folate before B12 in a patient with neurological symptoms can precipitate irreversible cord damage. If both are deficient, or the B12 result is pending in a patient with neurological signs, B12 is given first.

## Treating B12 deficiency

Hydroxocobalamin intramuscularly, loading doses then maintenance every 2 to 3 months for life in pernicious anaemia or after ileal resection. Watch for hypokalaemia as rapid haematopoiesis consumes potassium.', '{"0": "Folic acid is not neurotoxic; the harm here comes from allowing an untreated B12 deficiency to progress.\n\n**Would be correct if** the vitamin had been pyridoxine in very high chronic doses, which does cause a sensory neuropathy.", "1": "Folate does not cause thiamine deficiency; the cord lesion here is subacute combined degeneration from B12 deficiency.\n\n**Would be correct if** the patient had been given glucose before thiamine in alcohol dependence, precipitating Wernicke encephalopathy.", "2": "Folate does not block ileal B12 absorption; the interaction is metabolic, through the methyl-folate trap.\n\n**Would be correct if** the patient had had ileal Crohn disease or resection, where absorption genuinely fails.", "3": "Paraesthesiae with macrocytosis points directly to B12 deficiency, and the deterioration after folate is the classic sequence.\n\n**Would be correct if** the neurological symptoms had had an obvious separate cause, such as carpal tunnel syndrome, with a normal B12."}'),
  ('PHA-0163', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs for inflammatory bowel disease', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with ulcerative colitis in remission on mesalazine develops new deterioration in renal function. Which monitoring applies to this drug, and what is the mechanism of concern?', '["Liver function monitoring only, because hepatotoxicity is the main concern", "Thyroid function monitoring, because mesalazine causes thyroiditis", "Renal function monitoring, because aminosalicylates can cause interstitial nephritis", "No monitoring is needed because mesalazine acts only locally", "Bone density monitoring, because mesalazine causes osteoporosis"]', 2, 2, '## Mesalazine and the kidney

```flow
Aminosalicylates (mesalazine, sulfasalazine, olsalazine, balsalazide)
   -> topical anti-inflammatory action on colonic mucosa
      (inhibit prostaglandin and leukotriene synthesis, scavenge free radicals)
   -> partial systemic absorption
   -> INTERSTITIAL NEPHRITIS (rare, idiosyncratic, can be irreversible)
   => check renal function before starting, at 3 months, then annually
   => stop at once if it deteriorates
```

| Drug for inflammatory bowel disease | Role and monitoring |
|---|---|
| Aminosalicylates | mild to moderate ulcerative colitis, maintenance; renal monitoring; poor evidence in Crohn disease |
| Corticosteroids | acute flares only, never maintenance; bone protection, glucose |
| Thiopurines (azathioprine, mercaptopurine) | steroid-sparing maintenance; TPMT before starting, blood count and liver function monitoring; allopurinol interaction; skin cancer and lymphoma risk |
| Methotrexate | Crohn disease maintenance; teratogenic |
| Anti-TNF (infliximab, adalimumab) | moderate to severe disease, fistulating Crohn; TB and hepatitis B screening |
| Vedolizumab (anti-integrin), ustekinumab (anti IL-12/23) | gut-selective or alternative biologics |
| Ciclosporin or infliximab | rescue therapy in acute severe colitis |

| Sulfasalazine extras | Reversible oligospermia, orange discolouration of urine and contact lenses, rash, haemolysis in G6PD deficiency, folate interference |

> **Key point:** Aminosalicylates maintain remission in ulcerative colitis but have little role in Crohn disease, and their characteristic monitoring requirement is renal rather than hepatic.

## Acute severe ulcerative colitis

Admit, give intravenous corticosteroid, exclude infection including C difficile, give thromboprophylaxis (the risk is high), avoid antimotility agents and opioids (toxic megacolon), assess response at day 3 using stool frequency and CRP, and involve surgeons early.', '{"0": "Hepatotoxicity is a concern with azathioprine and methotrexate rather than the characteristic monitoring requirement of mesalazine.\n\n**Would be correct if** the drug had been azathioprine or methotrexate.", "1": "Mesalazine does not cause thyroid disease; thyroid monitoring belongs to amiodarone and lithium.\n\n**Would be correct if** the drug had been amiodarone or lithium.", "3": "Mesalazine is partly absorbed and can cause systemic adverse effects including interstitial nephritis, so monitoring is required.\n\n**Would be correct if** the preparation had been a purely topical treatment with negligible absorption, and even then some absorption occurs.", "4": "Osteoporosis monitoring applies to long-term corticosteroid use, not to aminosalicylates.\n\n**Would be correct if** the patient had been on repeated or prolonged courses of prednisolone."}'),
  ('PHA-0164', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Laxatives and antidiarrhoeals', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with faecal impaction and overflow diarrhoea is prescribed loperamide by a junior colleague. Why is this wrong, and what is the correct approach?', '["Loperamide is correct because the presenting symptom is diarrhoea", "A bulk-forming laxative alone should be given first", "Antibiotics should be given, since overflow diarrhoea is infective", "Loperamide worsens impaction; the correct treatment is disimpaction with a stimulant and osmotic laxative regimen, then maintenance", "No treatment is needed, since overflow diarrhoea resolves spontaneously"]', 3, 3, '## Recognising the trap

```flow
Chronic constipation -> hard faecal mass in the rectum
   -> liquid stool leaks past it
   -> presents as DIARRHOEA (overflow or spurious diarrhoea)
   -> treating it as diarrhoea with loperamide makes the impaction worse
=> examine the abdomen and perform a RECTAL EXAMINATION
=> disimpact: high-dose macrogol, or a stimulant plus softener,
   with suppositories or an enema if the rectum is loaded
=> then maintain with regular laxatives, fluid, fibre and mobility
=> review the drug chart: opioids, antimuscarinics, iron, calcium channel
   blockers, antipsychotics and 5HT3 antagonists all constipate
```

| Laxative class | Example | Mechanism and note |
|---|---|---|
| Bulk forming | ispaghula, methylcellulose | needs adequate fluid; avoid in impaction and in opioid constipation |
| Osmotic | macrogol, lactulose, magnesium salts | draws water in; macrogol preferred for disimpaction |
| Stimulant | senna, bisacodyl, sodium picosulfate | increases motility; avoid in suspected obstruction |
| Softener | docusate, arachis oil enema | - |
| Peripheral opioid antagonist | naloxegol, methylnaltrexone | opioid-induced constipation without reversing analgesia |
| Secretagogues | lubiprostone, linaclotide | chronic constipation and IBS-C |

> **Key point:** Bulk-forming laxatives are inappropriate for faecal impaction and for opioid-induced constipation, because adding bulk to a gut that cannot propel it makes matters worse. Opioid constipation needs a stimulant plus a softener, or a peripheral opioid antagonist.

## When antimotility drugs are harmful

Avoid loperamide and codeine in suspected C difficile infection, acute severe ulcerative colitis, dysentery with blood and fever, and in children with gastroenteritis.', '{"0": "Treating the symptom without examining the patient is the error; the diarrhoea is a consequence of impaction, and loperamide will worsen it.\n\n**Would be correct if** the diarrhoea had been a genuine non-infective high-output diarrhoea, such as after ileostomy.", "1": "Bulk-forming laxatives require propulsion and adequate fluid and are contraindicated in impaction, where they can worsen obstruction.\n\n**Would be correct if** the patient had had simple mild constipation with a low-fibre diet and no impaction.", "2": "Overflow diarrhoea is mechanical, not infective; antibiotics would add C difficile risk without benefit.\n\n**Would be correct if** the patient had had fever, blood in the stool and a positive stool pathogen test.", "4": "Untreated impaction causes pain, urinary retention, delirium, stercoral ulceration and perforation; it does not resolve on its own.\n\n**Would be correct if** the diarrhoea had been a self-limiting viral gastroenteritis in a well patient."}'),
  ('PHA-0165', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs for liver disease', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with cirrhosis and bleeding oesophageal varices is managed in the emergency department. Which drug combination is given, and what are the mechanisms?', '["Intravenous propranolol to lower portal pressure acutely", "Tranexamic acid, which has been shown to reduce mortality in variceal bleeding", "A proton pump inhibitor alone, since the mechanism is acid related", "Terlipressin to cause splanchnic vasoconstriction and reduce portal pressure, plus a prophylactic antibiotic, which reduces mortality", "Intravenous vitamin K alone, since the coagulopathy is the sole problem"]', 3, 3, '## Acute variceal bleeding

```flow
TERLIPRESSIN (a vasopressin analogue, V1 agonist)
   -> splanchnic arteriolar vasoconstriction
   -> reduced portal venous inflow
   -> reduced portal pressure and variceal bleeding
   (octreotide or somatostatin are alternatives)
PROPHYLACTIC ANTIBIOTIC (e.g. ceftriaxone)
   -> bacterial translocation is common and drives rebleeding and death
   -> antibiotics REDUCE MORTALITY: one of the clearest interventions
Plus: resuscitation with a restrictive transfusion target (around 70 to 80 g/L),
      correct coagulopathy as needed,
      ENDOSCOPY within 12 to 24 h for band ligation,
      balloon tamponade or TIPS if bleeding continues
```

| Phase | Drug |
|---|---|
| Acute bleed | terlipressin (or octreotide), prophylactic antibiotic |
| Secondary prevention | non-selective beta blocker (propranolol or carvedilol) PLUS repeated band ligation |
| Primary prevention of a first bleed | non-selective beta blocker, or band ligation |
| Hepatic encephalopathy | lactulose, rifaximin |
| Ascites | salt restriction, spironolactone, then furosemide; albumin after large-volume paracentesis |
| Spontaneous bacterial peritonitis | antibiotic plus ALBUMIN (reduces renal failure and death); then secondary prophylaxis |

> **Key point:** Non-selective beta blockers reduce portal pressure through splanchnic vasoconstriction (beta 2 blockade) in addition to lowering cardiac output, which is why propranolol or carvedilol is used rather than a cardioselective agent. They are for prevention, not for the acute bleed.

## Terlipressin cautions

Ischaemic complications (cardiac, mesenteric, peripheral and skin necrosis) and hyponatraemia; it is used cautiously in ischaemic heart disease and peripheral vascular disease.', '{"0": "Beta blockers reduce portal pressure for prevention but are not used acutely, when they blunt the compensatory tachycardia needed to maintain cardiac output in a bleeding patient.\n\n**Would be correct if** the question had asked about secondary prevention after the bleed had settled.", "1": "Tranexamic acid has not been shown to reduce mortality in gastrointestinal bleeding and trials showed more venous thromboembolism and seizures; it is not recommended.\n\n**Would be correct if** the bleeding had been traumatic haemorrhage within 3 hours of injury, or postpartum haemorrhage, where tranexamic acid does reduce mortality.", "2": "Proton pump inhibitors have a role in non-variceal upper gastrointestinal bleeding, particularly after endoscopic treatment of an ulcer, but they do not treat variceal bleeding.\n\n**Would be correct if** the bleeding had been from a peptic ulcer with a visible vessel treated endoscopically.", "4": "Vitamin K may be given for a prolonged prothrombin time but does not address the portal hypertension that is causing the bleeding, and the coagulopathy of cirrhosis is complex rather than a simple deficiency.\n\n**Would be correct if** the coagulopathy had been from warfarin or from biliary obstruction with vitamin K malabsorption."}'),
  ('PHA-0166', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Haematopoietic growth factors', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with chronic kidney disease and anaemia is started on an erythropoiesis-stimulating agent. Which measure must be checked first, and what haemoglobin target is appropriate?', '["Iron is irrelevant; the target haemoglobin is a normal 140 g/L", "Folate alone must be checked, and the target is 130 to 150 g/L", "No checks are needed, and treatment should continue until symptoms resolve whatever the haemoglobin", "Blood pressure must be lowered to normal first, and then the haemoglobin is normalised", "Iron status must be adequate before and during treatment, and the haemoglobin target is around 100 to 120 g/L, not normal, because higher targets increase stroke and thrombosis"]', 0, 4, '## Why the target is deliberately subnormal

```flow
Erythropoiesis-stimulating agents (epoetin, darbepoetin)
   -> stimulate erythroid progenitors
   -> require IRON as substrate
      -> functional iron deficiency develops rapidly
      -> ferritin and transferrin saturation must be adequate
         (often needing intravenous iron) or treatment fails
   -> trials targeting a NORMAL haemoglobin showed
      MORE stroke, thrombosis, vascular access loss and death
   => target about 100 to 120 g/L: relief of symptoms, not normalisation
```

| Adverse effect | Note |
|---|---|
| Hypertension | common and dose related; monitor and treat |
| Thrombosis, including access thrombosis | - |
| Stroke and cardiovascular events at high targets | - |
| Tumour progression in some malignancies | avoid where cure is the aim |
| Pure red cell aplasia | rare, from neutralising antibodies |
| Flu-like symptoms | - |

| Growth factor | Use |
|---|---|
| Epoetin, darbepoetin | anaemia of chronic kidney disease, some chemotherapy-induced anaemia |
| G-CSF (filgrastim, pegfilgrastim) | prophylaxis in high-risk chemotherapy, stem cell mobilisation, severe congenital neutropenia; causes bone pain and splenic enlargement |
| Thrombopoietin receptor agonists (eltrombopag, romiplostim) | immune thrombocytopenia |
| Hypoxia-inducible factor stabilisers (roxadustat) | oral alternative in renal anaemia |

> **Key point:** The single commonest reason for a poor response to an erythropoiesis-stimulating agent is iron deficiency, and the second is inflammation or infection. Both are looked for before the dose is increased.

## Other causes of anaemia in renal disease

Shortened red cell survival, blood loss from dialysis and investigations, hyperparathyroidism, aluminium toxicity, and coexisting B12 or folate deficiency.', '{"0": "Iron is essential as substrate, and targeting a normal haemoglobin increases stroke, thrombosis and mortality.\n\n**Would be correct if** the evidence had supported normalisation, which large randomised trials specifically refuted.", "1": "Folate matters, but iron is the principal limiting nutrient, and a target of 130 to 150 g/L is above the safe range.\n\n**Would be correct if** the patient had had isolated folate deficiency with no renal disease.", "2": "Monitoring is essential: haemoglobin, iron status and blood pressure are all followed, and overshooting the target is harmful.\n\n**Would be correct if** the treatment had been a harmless symptomatic measure, which this is not.", "3": "Hypertension should be controlled and monitored, since the drug raises blood pressure, but the haemoglobin is still not normalised.\n\n**Would be correct if** the question had asked which adverse effect requires blood pressure monitoring, where hypertension is correct."}'),
  ('PHA-0167', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Antiplatelet and anticoagulant combinations', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with atrial fibrillation on apixaban has a coronary stent inserted. Which approach to combined antithrombotic therapy is correct?', '["Lifelong triple therapy with an anticoagulant and two antiplatelets", "Stop the anticoagulant permanently and use dual antiplatelet therapy instead", "Use aspirin alone, since it covers both indications", "Short triple therapy around the procedure, then an oral anticoagulant plus clopidogrel for up to 12 months, then the anticoagulant alone", "Use the anticoagulant alone immediately after the stent, with no antiplatelet"]', 3, 3, '## Balancing stent thrombosis against bleeding

```flow
Two separate indications:
   atrial fibrillation -> needs ANTICOAGULATION (prevents cardioembolic stroke)
   coronary stent      -> needs ANTIPLATELET therapy (prevents stent thrombosis)
Triple therapy (anticoagulant + 2 antiplatelets) prevents both
   -> but bleeding risk rises steeply with time
=> keep triple therapy SHORT (often only until discharge, up to about a week)
=> then DUAL therapy: oral anticoagulant + clopidogrel (usually preferred
   over ticagrelor or prasugrel, which bleed more) for up to 12 months
=> then the ANTICOAGULANT ALONE long term
=> add a proton pump inhibitor throughout
```

| Measure to reduce bleeding | Detail |
|---|---|
| Use clopidogrel rather than a more potent P2Y12 inhibitor | - |
| Use the lower validated dose of the anticoagulant where criteria apply | - |
| Radial rather than femoral access | - |
| Gastroprotection with a proton pump inhibitor | pantoprazole preferred with clopidogrel |
| Address modifiable bleeding risks | hypertension, alcohol, NSAIDs, labile INR |

> **Key point:** Anticoagulants prevent cardioembolic stroke and antiplatelets prevent arterial platelet thrombosis; neither substitutes for the other. Aspirin is clearly inferior to anticoagulation for stroke prevention in atrial fibrillation and should not be used for that purpose.

## Mechanical valves are different

A patient with a mechanical valve must stay on warfarin, since direct oral anticoagulants increase both thromboembolism and bleeding in that setting.', '{"0": "Prolonged triple therapy causes major and intracranial bleeding without further ischaemic benefit, which is why modern practice shortens it drastically.\n\n**Would be correct if** the patient had had an exceptionally high thrombotic and low bleeding risk, where a slightly longer period may be considered individually.", "1": "Dual antiplatelet therapy is markedly less effective than anticoagulation for preventing cardioembolic stroke in atrial fibrillation.\n\n**Would be correct if** the patient had had no atrial fibrillation, where dual antiplatelet therapy alone is standard after stenting.", "2": "Aspirin alone is inadequate for both indications: it is inferior for stroke prevention in atrial fibrillation and insufficient alone after recent stenting.\n\n**Would be correct if** the patient had had stable coronary disease years after a stent with no atrial fibrillation.", "4": "Some antiplatelet cover is needed in the months after stent insertion to prevent stent thrombosis, which is often fatal.\n\n**Would be correct if** the stent had been inserted more than a year earlier, where the anticoagulant alone is appropriate."}'),
  ('PHA-0168', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs for nausea and gastric motility', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A young woman given intravenous metoclopramide for migraine develops a sustained involuntary neck twist and upward gaze deviation. What has happened, and what is the treatment?', '["A focal seizure; intravenous lorazepam is given", "Tardive dyskinesia, which is irreversible", "A stroke; urgent thrombolysis is needed", "An acute dystonic reaction from central D2 blockade; intravenous or intramuscular procyclidine or benztropine reverses it within minutes", "Serotonin syndrome; cyproheptadine is given"]', 3, 3, '## Acute dystonia

```flow
Metoclopramide blocks central D2 receptors in the basal ganglia
   -> cholinergic/dopaminergic imbalance
   -> ACUTE DYSTONIA within hours of the dose
      torticollis, oculogyric crisis, trismus, opisthotonus,
      laryngeal dystonia (can threaten the airway)
   -> commonest in young women and children
   => ANTIMUSCARINIC (procyclidine 5 to 10 mg IV or IM) restores the balance
   => resolves within minutes, which is also diagnostic
```

| Drug-induced movement disorder | Timing | Treatment |
|---|---|---|
| Acute dystonia | hours to days | antimuscarinic (procyclidine, benztropine) |
| Akathisia (inner restlessness, inability to keep still) | days to weeks | reduce dose, propranolol, consider a benzodiazepine |
| Parkinsonism | weeks to months | reduce dose, change agent, antimuscarinic |
| Tardive dyskinesia (orofacial choreiform movements) | months to years | often IRREVERSIBLE; stop the drug, consider tetrabenazine or valbenazine |

| Causative drugs | - |
|---|---|
| Metoclopramide, prochlorperazine, haloperidol and other typical antipsychotics, risperidone at higher doses |

> **Key point:** Because of the risk of acute dystonia and tardive dyskinesia, metoclopramide is now limited to short courses (usually 5 days maximum) and avoided in those under 20 except in specific circumstances. Domperidone is an alternative that does not cross the blood-brain barrier, but it prolongs the QT interval.

## Why the response is so quick

The imbalance is functional rather than structural, so restoring cholinergic balance with an antimuscarinic reverses the posture almost immediately, which both treats and confirms the diagnosis.', '{"0": "This is not epileptic: consciousness is preserved, the posture is sustained and dystonic, and it responds within minutes to an antimuscarinic.\n\n**Would be correct if** the patient had had rhythmic clonic movements with impaired awareness and a postictal state.", "1": "Tardive dyskinesia develops after months to years of exposure and causes choreiform orofacial movements; this is an acute reaction to a single dose and is fully reversible.\n\n**Would be correct if** the patient had been on long-term metoclopramide or an antipsychotic with persistent lip-smacking and tongue movements.", "2": "Stroke does not cause sustained dystonic posturing of this kind after an antiemetic, and the response to procyclidine would not occur.\n\n**Would be correct if** there had been a sudden focal neurological deficit with no drug trigger.", "4": "Serotonin syndrome causes clonus, hyperreflexia, fever and diarrhoea, not isolated dystonic posturing, although metoclopramide can contribute to it in combination with serotonergic drugs.\n\n**Would be correct if** the patient had also been on an SSRI and had developed clonus and fever."}'),
  ('PHA-0169', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs for peptic ulcer and reflux', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on long-term omeprazole develops carpopedal spasm, a magnesium of 0.35 mmol/L and a potassium of 3.0 mmol/L that does not correct with potassium replacement alone. Which explanation applies?', '["Hyperparathyroidism caused by the proton pump inhibitor", "Pseudohypocalcaemia from low albumin", "Proton pump inhibitor induced hypomagnesaemia, which also prevents correction of the potassium until magnesium is replaced", "Vitamin D deficiency alone", "Excessive dietary calcium intake blocking magnesium absorption"]', 2, 2, '## Magnesium, potassium and the proton pump

```flow
Long-term PPI use (often over a year)
   -> impaired intestinal magnesium absorption (TRPM6/7 channels)
   -> HYPOMAGNESAEMIA
      -> tetany, carpopedal spasm, seizures, arrhythmia (including torsades)
      -> HYPOCALCAEMIA (magnesium is needed for PTH secretion and action)
      -> REFRACTORY HYPOKALAEMIA
         -> low magnesium increases renal potassium loss through ROMK channels
         -> potassium cannot be corrected until MAGNESIUM is replaced
   => check magnesium in any refractory hypokalaemia
   => replace magnesium; stop or reduce the PPI; consider an H2 antagonist
```

| Long-term proton pump inhibitor risk | Note |
|---|---|
| Hypomagnesaemia and secondary hypocalcaemia and hypokalaemia | as above |
| Vitamin B12 and iron malabsorption | acid is needed for release and reduction |
| Enteric infection, including C difficile and Salmonella | loss of the acid barrier |
| Community-acquired pneumonia | - |
| Interstitial nephritis | - |
| Fracture risk | with prolonged use |
| Reduced clopidogrel activation | omeprazole and esomeprazole inhibit CYP2C19; pantoprazole preferred |
| Masking of gastric cancer | investigate alarm symptoms rather than treat blindly |

> **Key point:** Refractory hypokalaemia should always prompt a magnesium measurement, whatever the cause. Potassium replacement fails until the magnesium is corrected, which is one of the most practically useful facts in electrolyte management.

## Deprescribing

Long-term proton pump inhibitors are reviewed annually, with step-down to the lowest effective dose, on-demand use, or withdrawal where the indication has passed. Rebound acid hypersecretion can occur on stopping, so tapering helps.', '{"0": "Proton pump inhibitors do not cause hyperparathyroidism; the hypocalcaemia here is a consequence of magnesium depletion impairing parathyroid hormone secretion and action.\n\n**Would be correct if** the calcium had been HIGH with a raised parathyroid hormone, suggesting primary hyperparathyroidism.", "1": "Pseudohypocalcaemia from low albumin gives a low total but normal ionised calcium and would not cause tetany or explain the magnesium and potassium findings.\n\n**Would be correct if** the corrected calcium had been normal with a low albumin and no symptoms.", "3": "Vitamin D deficiency causes hypocalcaemia but not this pattern of profound hypomagnesaemia with refractory hypokalaemia.\n\n**Would be correct if** the patient had had a low vitamin D with a raised alkaline phosphatase and bone pain.", "4": "Dietary calcium does not cause clinically significant magnesium depletion of this degree, and the temporal link to long-term proton pump inhibitor use is the recognised mechanism.\n\n**Would be correct if** the patient had been taking very large doses of calcium supplements with another cause of magnesium loss."}'),
  ('PHA-0170', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Transfusion and haemostatic drugs', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with major trauma and ongoing haemorrhage arrives within two hours of injury. Which drug reduces mortality, and what is its mechanism?', '["Recombinant factor VIIa, which reduces mortality in all trauma patients", "Tranexamic acid, which inhibits plasminogen binding to fibrin and so prevents fibrinolysis, given within 3 hours of injury", "Fresh frozen plasma alone, which is the only intervention with a mortality benefit", "Tranexamic acid, which works at any time after injury and is most effective after 6 hours", "Aprotinin, which is the current standard of care"]', 1, 1, '## Tranexamic acid in trauma

```flow
Severe injury triggers HYPERFIBRINOLYSIS
   -> clots are broken down as fast as they form
TRANEXAMIC ACID is a lysine analogue
   -> blocks the lysine-binding site on PLASMINOGEN
   -> plasminogen cannot bind fibrin
   -> plasmin is not generated at the clot
   -> clot stabilised
=> 1 g IV over 10 min then 1 g over 8 h
=> MUST be within 3 hours of injury
   -> given later it INCREASES mortality
```

| Where tranexamic acid helps | Where it does not |
|---|---|
| Trauma with haemorrhage, within 3 h | gastrointestinal bleeding (no benefit, more thrombosis and seizures) |
| Postpartum haemorrhage, within 3 h | - |
| Surgical bleeding, cardiac surgery | - |
| Menorrhagia, epistaxis, dental extraction in bleeding disorders | - |
| Traumatic brain injury, within 3 h (mild to moderate) | - |

| Caution | Reason |
|---|---|
| Active thromboembolic disease | prothrombotic |
| Renal impairment | dose reduction |
| Seizures | dose-related, particularly in cardiac surgery |
| Subarachnoid haemorrhage | historical use, no longer routine |

> **Key point:** The 3-hour window is the examinable point: tranexamic acid reduces death from bleeding when given early and increases it when given late, because by then the clot has formed and the risk is thrombosis rather than fibrinolysis.

## Other haemostatic agents

Desmopressin (releases stored von Willebrand factor and factor VIII in mild haemophilia A and von Willebrand disease, and improves uraemic platelet function), factor concentrates for specific deficiencies, and prothrombin complex concentrate for warfarin reversal.', '{"0": "Recombinant factor VIIa has not shown a mortality benefit in unselected trauma and carries a thrombotic risk; its use is restricted to specific factor deficiencies and inhibitors.\n\n**Would be correct if** the patient had had haemophilia with inhibitors.", "2": "Plasma is part of balanced transfusion in major haemorrhage but is not the intervention with the clearest standalone mortality benefit, and it does not prevent fibrinolysis.\n\n**Would be correct if** the question had asked about correcting a coagulopathy as part of a major haemorrhage protocol.", "3": "The timing is reversed: tranexamic acid must be given within 3 hours, and administration after that increases mortality.\n\n**Would be correct if** the question had asked about the harm of late administration, which is real.", "4": "Aprotinin was withdrawn from most markets after trials showed increased mortality and renal failure in cardiac surgery.\n\n**Would be correct if** the question had asked which antifibrinolytic was withdrawn on safety grounds."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0171', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs in sickle cell disease', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with sickle cell disease has frequent painful crises and two episodes of acute chest syndrome. Which disease-modifying drug is indicated, and how does it work?', '["Hydroxycarbamide, which raises fetal haemoglobin and reduces sickling, crises and acute chest syndrome", "Iron supplementation, which corrects the anaemia and prevents crises", "Aspirin, which prevents the vaso-occlusion", "Long-term corticosteroids, which suppress the inflammatory component", "Desferrioxamine, which prevents sickling by removing iron"]', 0, 0, '## Hydroxycarbamide (hydroxyurea)

```flow
Hydroxycarbamide
   -> induces fetal haemoglobin (HbF) production
   -> HbF does not participate in HbS polymerisation
   -> less sickling
   -> also lowers neutrophil and platelet counts, reduces adhesion,
      and increases nitric oxide availability
   => fewer painful crises
   => less acute chest syndrome
   => fewer transfusions
   => improved survival
```

| Indication for hydroxycarbamide | - |
|---|---|
| Three or more crises needing hospital care in a year |
| Any episode of acute chest syndrome |
| Severe symptomatic anaemia or chronic pain |
| Increasingly offered to all children from 9 months in some guidelines |

| Monitoring and cautions | Detail |
|---|---|
| Full blood count every 2 to 4 weeks initially | myelosuppression is the dose-limiting effect |
| Teratogenic | contraception for both sexes |
| Leg ulcers, skin and nail pigmentation | - |
| Theoretical long-term leukaemogenic risk | not borne out in practice |

| Other management of sickle cell disease | - |
|---|---|
| Penicillin prophylaxis and full vaccination (functional asplenia) | - |
| Folic acid | chronic haemolysis |
| Crisis treatment: prompt analgesia including opioids, hydration, oxygen, warmth, treat infection | - |
| Transfusion or exchange transfusion for stroke, acute chest syndrome, priapism, preoperatively | - |
| Newer agents: crizanlizumab, voxelotor, L-glutamine; curative: transplantation, gene therapy | - |

> **Key point:** Iron supplementation is NOT given in sickle cell disease unless true iron deficiency is proven, because patients are often iron loaded from transfusion rather than deficient; the anaemia is haemolytic, not nutritional.

## Pain crises deserve prompt analgesia

Under-treatment of sickle pain is common and often reflects unfounded concern about opioid dependence; analgesia should be given within 30 minutes of presentation according to a written protocol.', '{"1": "The anaemia of sickle cell disease is haemolytic, not iron deficient, and patients are frequently iron loaded; iron is given only if deficiency is proven.\n\n**Would be correct if** the patient had had documented iron deficiency from a separate cause, such as menorrhagia or gastrointestinal loss.", "2": "Aspirin has no established role in preventing sickle vaso-occlusion, which involves red cell rigidity and adhesion rather than platelet aggregation.\n\n**Would be correct if** the question had concerned secondary prevention of arterial thrombosis in atherosclerotic disease.", "3": "Long-term corticosteroids are not used and may precipitate rebound crises; they also carry substantial harm.\n\n**Would be correct if** the patient had had a separate steroid-responsive condition, and even then with caution.", "4": "Desferrioxamine chelates iron and is used for transfusional iron overload, not to prevent sickling.\n\n**Would be correct if** the patient had had iron overload from repeated transfusion, where chelation with desferrioxamine or deferasirox is indicated."}'),
  ('PHA-0172', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs for thalassaemia and iron overload', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with beta thalassaemia major on regular transfusion has a ferritin of 3,200 micrograms per litre and cardiac T2* MRI showing iron loading. Which treatment is indicated, and what monitoring applies?', '["Iron chelation with deferasirox or desferrioxamine, monitoring renal and liver function, hearing and vision, with cardiac T2* MRI to assess response", "Venesection, which is the standard treatment for transfusional iron overload", "Dietary iron restriction alone, which is sufficient", "Oral iron, since thalassaemia causes iron deficiency", "Vitamin C supplementation alone, to mobilise iron stores"]', 0, 0, '## Transfusional iron overload

```flow
Each unit of blood carries about 200 to 250 mg of iron
   -> the body has no mechanism to excrete iron
   -> accumulates in LIVER (cirrhosis), HEART (cardiomyopathy and arrhythmia,
      the leading cause of death), PANCREAS (diabetes), PITUITARY
      (hypogonadism, growth failure), skin, joints
=> VENESECTION IS IMPOSSIBLE: the patient is anaemic and transfusion dependent
=> CHELATION is the only option
```

| Chelator | Route | Main toxicity |
|---|---|---|
| Desferrioxamine | subcutaneous or intravenous infusion, 8 to 12 h, 5 to 7 nights a week | retinopathy, high-frequency hearing loss, growth and bone changes in children, local reactions, Yersinia infection risk |
| Deferasirox | ORAL once daily | renal impairment, raised transaminases, gastrointestinal upset and bleeding, rash; the usual first choice for adherence |
| Deferiprone | oral three times daily; best CARDIAC iron removal | AGRANULOCYTOSIS: weekly full blood count, arthropathy |

| Monitoring | - |
|---|---|
| Ferritin (trend, though an imperfect marker) |
| Liver iron by MRI or R2 |
| CARDIAC T2* MRI: the key prognostic measure |
| Renal and liver function, audiometry and ophthalmology |
| Endocrine review: growth, puberty, thyroid, glucose, bone density |

> **Key point:** Venesection treats hereditary haemochromatosis, where the patient is not anaemic; transfusional overload in thalassaemia or sickle disease must be treated by chelation, because the patient cannot spare blood. Confusing the two is a classic examination trap.

## Other thalassaemia management

Regular transfusion to suppress ineffective erythropoiesis, folic acid, splenectomy in selected cases with vaccination and prophylaxis afterwards, hepatitis B vaccination, genetic counselling and antenatal screening, and allogeneic stem cell transplantation or gene therapy as curative options.', '{"1": "Venesection removes blood, which a transfusion-dependent anaemic patient cannot tolerate; it is the treatment for hereditary haemochromatosis.\n\n**Would be correct if** the diagnosis had been hereditary haemochromatosis with a normal haemoglobin.", "2": "Dietary restriction cannot remove the hundreds of grams of iron delivered by transfusion; chelation is essential.\n\n**Would be correct if** the overload had been mild and dietary in origin, which it almost never is.", "3": "Thalassaemia major causes iron OVERLOAD, not deficiency; giving iron is actively harmful and a well-known prescribing error.\n\n**Would be correct if** proven coexisting iron deficiency had been documented, which is rare in transfused patients.", "4": "Vitamin C is sometimes given in small doses alongside desferrioxamine to improve chelation, but alone it mobilises free iron and can worsen tissue damage.\n\n**Would be correct if** the question had asked about an adjunct to desferrioxamine rather than a treatment in itself."}'),
  ('PHA-0173', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs and the oesophagus', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with gastro-oesophageal reflux unresponsive to a proton pump inhibitor is reviewed. Which drug on their list is likely to be aggravating the symptoms?', '["A beta blocker, which increases sphincter tone", "Metoclopramide, which delays gastric emptying", "Domperidone, which relaxes the sphincter", "Ranitidine, which increases acid secretion", "A calcium channel blocker, which relaxes the lower oesophageal sphincter"]', 0, 4, '## Drugs that worsen reflux

```flow
Lower oesophageal sphincter tone falls with:
   calcium channel blockers (especially nifedipine and amlodipine)
   nitrates
   anticholinergics
   theophylline
   benzodiazepines
   tricyclic antidepressants
   progesterone (and pregnancy)
   beta2 agonists
   alcohol, caffeine, chocolate, fatty food, smoking
=> reflux worsens despite acid suppression
```

| Drug that damages the oesophagus directly | Mechanism |
|---|---|
| Bisphosphonates | local corrosive ulceration if not taken upright with water |
| Tetracyclines, especially doxycycline | pill oesophagitis |
| Potassium chloride tablets | ulceration |
| NSAIDs | ulceration and stricture |
| Ferrous salts | mucosal injury |

| Reflux management order | - |
|---|---|
| Weight loss, smaller meals, avoid late eating, raise the head of the bed, stop smoking and reduce alcohol |
| Review and stop aggravating drugs |
| Proton pump inhibitor, full dose for 4 to 8 weeks, then step down |
| Investigate alarm symptoms: dysphagia, weight loss, anaemia, vomiting, age with new onset |
| Consider pH studies, manometry and surgery for refractory disease |

> **Key point:** Reviewing the drug chart is as important as escalating acid suppression, and a prokinetic such as metoclopramide or domperidone increases (not decreases) sphincter tone and gastric emptying, so these can help rather than hinder.

## Pill oesophagitis prevention

Take tablets upright, with a full glass of water, and remain upright for at least 30 minutes, particularly with bisphosphonates, doxycycline and potassium.', '{"0": "Beta blockers do not increase sphincter tone; if anything they have little effect on it, and the aggravating classes are those listed above.\n\n**Would be correct if** the question had asked which class causes bronchospasm or masks hypoglycaemia.", "1": "Metoclopramide accelerates gastric emptying and increases sphincter tone, so it helps reflux rather than aggravating it.\n\n**Would be correct if** the question had asked which drug causes acute dystonia or tardive dyskinesia.", "2": "Domperidone increases sphincter tone and gastric emptying; its concern is QT prolongation, not reflux.\n\n**Would be correct if** the question had asked which prokinetic prolongs the QT interval.", "3": "Ranitidine blocks H2 receptors and reduces acid secretion; it does not increase it.\n\n**Would be correct if** the question had asked about rebound acid hypersecretion after stopping a proton pump inhibitor, which is a different phenomenon."}'),
  ('PHA-0174', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs for irritable bowel syndrome', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with irritable bowel syndrome has persistent abdominal pain despite antispasmodics and dietary measures. Which drug class is used next, and at what dose?', '["A low-dose tricyclic antidepressant such as amitriptyline, used at a dose far below that for depression for its effect on visceral pain", "A full antidepressant dose of amitriptyline, since the pain is psychological", "Long-term opioids, which are effective for visceral pain", "A long course of antibiotics, since IBS is an infection", "High-dose loperamide regardless of the bowel habit"]', 0, 0, '## Neuromodulators in functional gut disease

```flow
Visceral hypersensitivity and altered gut-brain signalling
   -> low-dose TRICYCLIC (amitriptyline 10 to 30 mg at night)
      -> modulates central and peripheral pain processing
      -> anticholinergic effect also slows transit: useful in IBS-D
   -> or an SSRI where constipation predominates (IBS-C), since SSRIs speed transit
   -> doses are much LOWER than antidepressant doses
   -> the explanation matters: the drug is used as a pain modulator,
      not because the symptoms are "in the mind"
```

| IBS symptom | Treatment |
|---|---|
| Pain and spasm | antispasmodics (mebeverine, hyoscine, peppermint oil), then a low-dose tricyclic |
| Constipation (IBS-C) | soluble fibre (ispaghula), macrogol, linaclotide; AVOID lactulose (bloating) |
| Diarrhoea (IBS-D) | loperamide titrated to effect |
| Bloating | low FODMAP diet with dietetic support, probiotics (variable evidence) |
| Overall | explanation and reassurance, exclude coeliac disease and inflammatory disease, address stress and sleep; cognitive behavioural therapy and gut-directed hypnotherapy have good evidence |

> **Key point:** Lactulose is specifically avoided in irritable bowel syndrome because its fermentation produces gas and worsens bloating and pain; macrogols are preferred.

## Red flags that exclude the diagnosis

Age over 50 with new symptoms, rectal bleeding, weight loss, nocturnal symptoms, anaemia, a family history of bowel or ovarian cancer, or a raised faecal calprotectin all require investigation rather than symptomatic treatment.', '{"1": "Full antidepressant doses cause more adverse effects without added benefit for visceral pain, and framing the symptoms as psychological damages the therapeutic relationship and is not an accurate account of the mechanism.\n\n**Would be correct if** the patient had also had major depression requiring treatment in its own right.", "2": "Long-term opioids worsen functional gut disease, causing constipation and narcotic bowel syndrome with escalating pain, and carry dependence risk.\n\n**Would be correct if** the pain had been from a structural or malignant cause requiring opioid analgesia.", "3": "Irritable bowel syndrome is not an infection; rifaximin has limited evidence in bloating, but long antibiotic courses are not standard and risk C difficile.\n\n**Would be correct if** the diagnosis had been small intestinal bacterial overgrowth confirmed on breath testing.", "4": "Loperamide helps only the diarrhoea-predominant subtype and would worsen constipation-predominant disease; the question describes pain as the problem.\n\n**Would be correct if** the dominant symptom had been diarrhoea."}'),
  ('PHA-0175', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Gastrointestinal drug interactions', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on levothyroxine, warfarin and ferrous sulphate is started on calcium carbonate and a proton pump inhibitor. Which interactions should be anticipated?', '["No interactions, because all these drugs act at different sites", "Calcium increases levothyroxine absorption, so the dose must be reduced", "The proton pump inhibitor increases iron absorption and risks overload", "Warfarin absorption is blocked by calcium, so the INR will fall", "Calcium and iron chelate levothyroxine and reduce its absorption, and the proton pump inhibitor reduces absorption of both levothyroxine and iron, so doses must be separated and levels rechecked"]', 0, 4, '## Absorption interactions in the gut

```flow
LEVOTHYROXINE absorption is reduced by:
   calcium salts, iron, aluminium and magnesium antacids,
   proton pump inhibitors (needs acid), sucralfate,
   cholestyramine, soya, coffee, high fibre
   => separate by at least 4 hours; take levothyroxine fasting
   => recheck TSH 6 to 8 weeks after any such change

IRON absorption is reduced by:
   calcium, antacids, proton pump inhibitors, tea and coffee, tetracyclines,
   quinolones (mutual: iron also blocks their absorption)
   => take iron on an empty stomach with vitamin C
```

| Pair | Effect |
|---|---|
| Levothyroxine + calcium or iron | insoluble complexes: hypothyroidism returns |
| Levothyroxine + PPI | less acid, less dissolution and absorption |
| Iron or calcium + tetracycline or quinolone | both drugs'' absorption falls |
| Bisphosphonate + calcium, iron or antacid | bisphosphonate absorption abolished |
| Warfarin + enteral feed (vitamin K) | INR falls |
| Warfarin + cholestyramine | reduced absorption, INR falls |
| Digoxin + cholestyramine or antacid | reduced absorption |

> **Key point:** Many of the most clinically important interactions are simple absorption interactions in the gut lumen, solved by separating doses in time rather than by changing the drug. Every such change still needs the relevant level or effect rechecked, which for levothyroxine means TSH after 6 to 8 weeks.

## Warfarin in this patient

Warfarin''s absorption is unaffected by calcium, but any change in vitamin K intake, in gut flora from antibiotics, or in interacting drugs alters the INR, so monitoring is increased whenever the regimen changes.', '{"0": "These are classic and clinically important absorption interactions that commonly cause a return of hypothyroidism and failure of iron replacement.\n\n**Would be correct if** the drugs had all been given parenterally, where gut-lumen interactions do not apply.", "1": "Calcium reduces rather than increases levothyroxine absorption, so the dose may need to RISE, or the timing to change, not fall.\n\n**Would be correct if** the interacting change had increased absorption, which does not happen here.", "2": "Proton pump inhibitors reduce iron absorption because acid is needed to release and reduce dietary and supplemental iron.\n\n**Would be correct if** the patient had had haemochromatosis, where absorption is pathologically increased by a different mechanism entirely.", "3": "Calcium does not block warfarin absorption; warfarin''s INR is affected by vitamin K intake, gut flora and metabolic interactions.\n\n**Would be correct if** the added drug had been cholestyramine, which does bind warfarin in the gut."}'),
  ('PHA-0176', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Heparin monitoring', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on an unfractionated heparin infusion for a pulmonary embolus needs monitoring. Which test is used, and why is low molecular weight heparin usually preferred?', '["The INR; unfractionated heparin is preferred because it is renally cleared", "The platelet count alone; low molecular weight heparin is preferred because it is reversible with protamine", "The activated partial thromboplastin time ratio; low molecular weight heparin has predictable kinetics, needs no routine monitoring, and causes less heparin-induced thrombocytopenia", "The thrombin time; the two heparins are interchangeable in every situation", "No monitoring is needed for either preparation"]', 2, 2, '## Comparing the heparins

```flow
Unfractionated heparin
   -> binds antithrombin, inactivating thrombin (IIa) AND factor Xa equally
   -> short half-life (about 1 h), given by infusion
   -> UNPREDICTABLE dose response (binds plasma proteins and endothelium)
   -> monitored by APTT ratio (or anti-Xa)
   -> fully reversible with PROTAMINE
   -> preferred where rapid reversibility matters: severe renal failure,
      high bleeding risk, imminent surgery, cardiopulmonary bypass

Low molecular weight heparin (enoxaparin, dalteparin, tinzaparin)
   -> mainly anti-Xa activity
   -> predictable kinetics, once or twice daily subcutaneously
   -> NO routine monitoring (anti-Xa in pregnancy, extremes of weight, renal
      impairment if used)
   -> less heparin-induced thrombocytopenia and less osteoporosis
   -> only PARTIALLY reversed by protamine
   -> RENALLY cleared: accumulates when eGFR is low
```

| Situation | Preferred agent |
|---|---|
| Most venous thromboembolism and prophylaxis | low molecular weight heparin |
| Severe renal impairment (eGFR below about 30) | unfractionated heparin, or dose-reduced LMWH with anti-Xa monitoring |
| High bleeding risk, likely need for rapid reversal | unfractionated heparin |
| Pregnancy | low molecular weight heparin (does not cross the placenta) |
| Cardiopulmonary bypass | unfractionated heparin |

> **Key point:** Platelet counts are checked in any patient on heparin for more than 4 days to detect heparin-induced thrombocytopenia, which is less common with low molecular weight heparin but still occurs.

## Other heparin effects

Hyperkalaemia (through aldosterone suppression), osteoporosis with prolonged use, raised transaminases, and skin necrosis at injection sites.', '{"0": "The INR monitors warfarin, not heparin, and renal clearance is a disadvantage rather than an advantage: it is low molecular weight heparin that is renally cleared.\n\n**Would be correct if** the patient had been on warfarin, where the INR is the monitoring test.", "1": "The platelet count detects heparin-induced thrombocytopenia but does not monitor anticoagulant effect, and low molecular weight heparin is only PARTIALLY reversed by protamine.\n\n**Would be correct if** the question had asked which test detects heparin-induced thrombocytopenia.", "3": "The thrombin time is not used for routine heparin monitoring, and the two preparations are not interchangeable: renal function, bleeding risk and reversibility all influence the choice.\n\n**Would be correct if** the question had concerned a direct thrombin inhibitor such as dabigatran, where the thrombin time is sensitive.", "4": "Unfractionated heparin requires monitoring because its dose response is unpredictable, and specific situations require anti-Xa monitoring even with low molecular weight heparin.\n\n**Would be correct if** the drug had been a direct oral anticoagulant at a standard dose in a patient with normal renal function."}'),
  ('PHA-0177', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs and the gut microbiome', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on warfarin with a stable INR is given a 7-day course of an antibiotic and the INR rises to 6.5. Which mechanisms could be responsible?', '["Suppression of vitamin K producing gut flora, together with inhibition of warfarin metabolism by the antibiotic", "Increased dietary vitamin K intake during the illness", "Induction of warfarin metabolism by the antibiotic", "Increased protein binding of warfarin", "Reduced absorption of warfarin from the gut"]', 0, 0, '## Two mechanisms acting together

```flow
Broad-spectrum antibiotic
   1. suppresses colonic bacteria that synthesise vitamin K2
      -> less vitamin K available
      -> less gamma-carboxylation of factors II, VII, IX, X
      -> INR rises
   2. many antibiotics also INHIBIT CYP2C9, which clears S-warfarin
      -> warfarin level rises
   3. the illness itself reduces appetite and vitamin K intake,
      and fever increases catabolism of clotting factors
=> the INR can rise sharply within days
```

| Antibiotics that raise the INR most | Antibiotics that lower it |
|---|---|
| Co-trimoxazole (strong CYP2C9 inhibition plus displacement) | RIFAMPICIN (potent inducer) |
| Metronidazole | rifabutin |
| Fluconazole and other azoles | griseofulvin |
| Macrolides (clarithromycin, erythromycin) | - |
| Ciprofloxacin and other quinolones | - |
| Doxycycline | - |

| Other causes of a rising INR | Other causes of a falling INR |
|---|---|
| Amiodarone, NSAIDs, SSRIs, omeprazole, alcohol binge, liver disease, heart failure, thyrotoxicosis, reduced vitamin K intake | green leafy vegetables, enteral feeds, carbamazepine, phenytoin, St John''s wort, vitamin K supplements, hypothyroidism |

> **Key point:** Any new drug started in a patient on warfarin requires an INR check within 3 to 5 days, and co-trimoxazole and metronidazole are among the most dangerous antibiotics to add. Where possible an antibiotic with less interaction, such as a penicillin or a cephalosporin, is chosen.

## Managing an INR of 6.5 with no bleeding

Withhold warfarin, give low-dose oral vitamin K (1 to 5 mg) if the INR is above 8 or there is a high bleeding risk, recheck daily, and restart at a reduced dose once the INR is back in range.', '{"1": "Increased vitamin K intake would LOWER the INR, not raise it, and an unwell patient usually eats less.\n\n**Would be correct if** the INR had fallen after the patient started eating more green vegetables or began an enteral feed.", "2": "Induction would lower the INR; rifampicin is the classic inducer and causes dangerous under-anticoagulation.\n\n**Would be correct if** the antibiotic had been rifampicin and the INR had fallen below range.", "3": "Increased protein binding would reduce the free active fraction and lower the INR; displacement from protein (which raises the free fraction) is a contributor with co-trimoxazole, but only alongside inhibited metabolism.\n\n**Would be correct if** the question had described displacement rather than increased binding.", "4": "Warfarin is almost completely absorbed, and reduced absorption would lower the INR; cholestyramine is the drug that genuinely interferes with absorption.\n\n**Would be correct if** the patient had been given cholestyramine, where the INR would fall."}'),
  ('PHA-0178', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drugs for constipation in special groups', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with advanced cancer on modified-release morphine has constipation despite senna and a macrogol. Which option specifically targets the mechanism?', '["Naloxone given intravenously, which reverses the constipation", "A bulk-forming laxative, which is the preferred option in opioid constipation", "A peripherally acting mu-opioid receptor antagonist such as naloxegol or methylnaltrexone, which reverses gut opioid effects without reversing analgesia", "Loperamide, which normalises gut transit", "Stopping all analgesia, since constipation is unavoidable on opioids"]', 2, 2, '## Targeting the receptor in the gut

```flow
Opioids act on mu receptors in the MYENTERIC PLEXUS
   -> reduced propulsive motility
   -> increased water absorption, increased sphincter tone
   -> constipation, to which tolerance NEVER develops
PERIPHERALLY ACTING antagonists
   naloxegol (pegylated: cannot cross the blood-brain barrier)
   methylnaltrexone (quaternary: cannot cross)
   naldemedine
   -> block gut mu receptors
   -> relieve constipation
   -> analgesia and central effects preserved
Also: oxycodone with naloxone in a combined preparation
   -> the naloxone acts locally in the gut and is destroyed by first pass
```

| Step in opioid-induced constipation | - |
|---|---|
| Prophylactic STIMULANT plus softener from the first opioid dose (senna plus macrogol or docusate) |
| Review and increase doses |
| Add or switch to a peripheral opioid antagonist |
| Consider opioid rotation (transdermal fentanyl causes less constipation than morphine) |
| Exclude impaction, obstruction, hypercalcaemia, dehydration and other constipating drugs |

> **Key point:** Bulk-forming laxatives are inappropriate in opioid constipation, because the gut cannot propel the extra bulk; stimulants and osmotics, then a peripheral antagonist, are the correct sequence.

## Avoid systemic naloxone

Systemic naloxone reverses analgesia and precipitates withdrawal, which is why the peripherally restricted agents were developed.', '{"0": "Intravenous naloxone crosses the blood-brain barrier, reverses analgesia and precipitates an acute pain crisis and withdrawal.\n\n**Would be correct if** the patient had had life-threatening opioid-induced respiratory depression.", "1": "Bulk-forming laxatives are specifically avoided in opioid constipation because the gut cannot propel the added bulk.\n\n**Would be correct if** the constipation had been from a simple low-fibre diet in an otherwise normal gut.", "3": "Loperamide is an opioid that slows the gut further and would markedly worsen the constipation.\n\n**Would be correct if** the problem had been diarrhoea or a high-output stoma.", "4": "Stopping analgesia leaves the patient in pain unnecessarily; the constipation is treatable.\n\n**Would be correct if** the opioid had been providing no benefit at all, where reducing it would be reasonable on its own merits."}'),
  ('PHA-0179', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Drug-induced liver injury', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient develops jaundice two weeks after finishing a course of flucloxacillin, with a bilirubin of 90 micromol/L, ALP of 480 U/L and ALT of 70 U/L. Which pattern of injury is this, and what is the natural history?', '["A hepatocellular pattern, requiring urgent transplantation assessment", "A cholestatic pattern of idiosyncratic drug-induced liver injury, which can persist for months but usually resolves; the drug must never be given again", "Gilbert syndrome unmasked by the illness", "Haemolysis causing an unconjugated hyperbilirubinaemia", "Biliary obstruction from a stone, requiring no drug review"]', 1, 1, '## Classifying drug-induced liver injury

```flow
Use the R ratio = (ALT / ALT upper limit) / (ALP / ALP upper limit)
   R above 5   -> HEPATOCELLULAR
   R below 2   -> CHOLESTATIC
   R 2 to 5    -> MIXED
Here: ALP is markedly raised with a modest ALT rise -> CHOLESTATIC
```

| Pattern | Typical drugs |
|---|---|
| Cholestatic | FLUCLOXACILLIN, co-amoxiclav, erythromycin, chlorpromazine, oral contraceptives, anabolic steroids |
| Hepatocellular | paracetamol (dose related), isoniazid, methyldopa, halothane, statins, valproate, NSAIDs |
| Mixed | phenytoin, carbamazepine, sulphonamides, nitrofurantoin |
| Fatty change (microvesicular) | valproate, tetracyclines, amiodarone |
| Fibrosis and cirrhosis | methotrexate, amiodarone, vitamin A |
| Vascular (veno-occlusive) | busulfan, azathioprine, pyrrolizidine alkaloids |

| Feature of flucloxacillin cholestasis | Detail |
|---|---|
| Onset | can be DELAYED, up to weeks after the course has finished |
| Duration | prolonged, sometimes months of itch and jaundice |
| Risk factors | age over 55, female, courses longer than 2 weeks, HLA-B*5701 |
| Outcome | usually full recovery; rarely vanishing bile duct syndrome |
| Management | stop and never rechallenge; cholestyramine or an antihistamine for itch; exclude obstruction with imaging |

> **Key point:** Drug-induced liver injury is a diagnosis of exclusion: viral serology, autoimmune screen and imaging of the biliary tree are needed, and a careful drug history must include herbal and over-the-counter products and anabolic steroids.

## Markers of a poor prognosis

Jaundice with a rising INR and encephalopathy ("Hy''s law": a hepatocellular pattern with jaundice) indicates a mortality of around 10%, and transplantation criteria apply in acute liver failure.', '{"0": "The biochemistry here is cholestatic, with a disproportionately raised alkaline phosphatase, and there is no coagulopathy or encephalopathy to suggest acute liver failure.\n\n**Would be correct if** the ALT had been many thousands with a rising INR and encephalopathy, as in paracetamol overdose.", "2": "Gilbert syndrome causes an isolated unconjugated hyperbilirubinaemia with a normal alkaline phosphatase and normal transaminases.\n\n**Would be correct if** the bilirubin had been mildly raised in isolation, provoked by fasting or illness, with all other tests normal.", "3": "Haemolysis gives an unconjugated hyperbilirubinaemia with anaemia, a raised reticulocyte count and LDH, and a normal alkaline phosphatase.\n\n**Would be correct if** the patient had been anaemic with a raised reticulocyte count and a positive direct antiglobulin test.", "4": "Biliary obstruction must be excluded by imaging, but the temporal link to flucloxacillin and the absence of pain or a dilated duct point to drug injury, and a drug review is essential whatever the imaging shows.\n\n**Would be correct if** imaging had shown a dilated common bile duct with a stone, where endoscopic treatment is needed."}'),
  ('PHA-0180', 'Pharmacology', 'Blood and gastrointestinal drugs', 'Antidiarrhoeal and rehydration therapy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A child with acute watery diarrhoea and mild dehydration is brought to a clinic in Pakistan. Which treatment is most important, and what additional supplement reduces duration and severity?', '["Intravenous fluids in all cases, since oral intake is unreliable", "Oral rehydration solution, which uses sodium-glucose co-transport to drive water absorption, plus zinc supplementation for 10 to 14 days", "Loperamide to reduce stool frequency", "A broad-spectrum antibiotic for every episode of watery diarrhoea", "Withholding feeding until the diarrhoea stops"]', 1, 1, '## Oral rehydration and zinc

```flow
In secretory diarrhoea the SGLT1 co-transporter stays intact
   -> glucose and sodium are absorbed together
   -> water follows osmotically
   -> this is why the glucose in oral rehydration solution is essential:
      salt water alone is far less effective
   => low-osmolarity ORS: reduces vomiting, stool output and the need for IV fluids
ZINC 10 to 20 mg daily for 10 to 14 days
   -> reduces duration and severity of the episode
   -> reduces recurrence over the following 2 to 3 months
   -> recommended by WHO for all children in low- and middle-income settings
```

| Measure | Detail |
|---|---|
| Continue feeding and breastfeeding throughout | withholding food prolongs recovery and worsens malnutrition |
| Intravenous fluids | only for severe dehydration, shock or persistent vomiting |
| Antibiotics | only for cholera, dysentery with blood, confirmed Shigella, severe giardiasis, or in a severely malnourished child |
| Antimotility drugs | NOT in children: they risk ileus, drowsiness and masking of fluid loss |
| Zinc | all children in settings where deficiency is prevalent |
| Rotavirus vaccination | prevention |
| Hand washing, safe water and sanitation | the underlying solution |

> **Key point:** Oral rehydration therapy is one of the most effective public health interventions ever devised, and antimotility drugs have no place in childhood diarrhoea. Food should be continued, not withheld.

## Assessing dehydration

Alertness, thirst, skin turgor, capillary refill, sunken eyes, dry mucous membranes, urine output and weight change guide the degree of dehydration and whether oral or intravenous treatment is needed.', '{"0": "Intravenous fluids are reserved for severe dehydration, shock or persistent vomiting; oral rehydration works in the great majority and avoids the risks and cost of cannulation.\n\n**Would be correct if** the child had been in shock or unable to drink.", "2": "Antimotility drugs are contraindicated in childhood diarrhoea: they cause ileus and drowsiness and mask continuing fluid loss.\n\n**Would be correct if** the patient had been an adult with non-infective diarrhoea and no fever or blood in the stool.", "3": "Most acute watery diarrhoea is viral and self-limiting; routine antibiotics add resistance and C difficile risk without benefit.\n\n**Would be correct if** the child had had bloody dysentery, suspected cholera, or severe acute malnutrition.", "4": "Withholding feeds prolongs recovery, worsens nutritional status and is specifically advised against; feeding is continued throughout.\n\n**Would be correct if** the child had been vomiting persistently and unable to tolerate anything orally, where intravenous fluids are used and feeding restarted as soon as possible."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0161' AND 'PHA-0180';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 180) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 180);
