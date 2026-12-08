-- PGET Paper I and FCPS Part 1: Pharmacology, Antimicrobials, 20 questions (PHA-0121 to PHA-0140).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0121', 'Pharmacology', 'Antimicrobials', 'Beta-lactams', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with a hospital-acquired infection has a Klebsiella isolate producing an extended spectrum beta-lactamase. Which antibiotic is most likely to remain effective?', '["Ceftriaxone, a third-generation cephalosporin", "Co-amoxiclav, because clavulanic acid inhibits all beta-lactamases", "Cefuroxime, a second-generation cephalosporin", "Meropenem, a carbapenem that resists hydrolysis by extended spectrum beta-lactamases", "Ampicillin, which is unaffected by beta-lactamases"]', 3, 3, '## Resistance mechanisms in Gram-negative organisms

```flow
Beta-lactamase hydrolyses the beta-lactam ring
   Narrow spectrum (staphylococcal penicillinase)
      -> defeated by flucloxacillin, or by adding clavulanic acid
   Extended spectrum (ESBL)
      -> hydrolyses penicillins AND cephalosporins including 3rd generation
      -> clavulanic acid is unreliable in vivo
      -> CARBAPENEMS remain active
   Carbapenemase (NDM-1, OXA-48, KPC)
      -> defeats carbapenems too
      -> colistin, tigecycline, ceftazidime-avibactam, fosfomycin
```

| Agent | Spectrum note |
|---|---|
| Benzylpenicillin | streptococci, meningococcus, syphilis, Clostridium |
| Flucloxacillin | beta-lactamase stable: staphylococci (not MRSA) |
| Amoxicillin | adds some Gram-negative cover; destroyed by beta-lactamase |
| Co-amoxiclav | adds beta-lactamase producers and anaerobes |
| Piperacillin-tazobactam | broad including Pseudomonas |
| Ceftriaxone | good CSF penetration: meningitis, gonorrhoea |
| Ceftazidime | antipseudomonal cephalosporin |
| Meropenem | very broad, including ESBL producers and anaerobes |
| Aztreonam | Gram-negative only; safe in true penicillin anaphylaxis |

> **Key point:** All beta-lactams share the same mechanism: they bind penicillin-binding proteins and block transpeptidase cross-linking of peptidoglycan, so they are bactericidal and act best on dividing cells. MRSA resistance is different again: an altered target (PBP2a, encoded by mecA), so no beta-lactamase inhibitor helps.

## Carbapenem cautions

Carbapenems lower the seizure threshold, particularly imipenem; ertapenem does not cover Pseudomonas; and meropenem markedly reduces valproate levels, risking breakthrough seizures.', '{"0": "Third-generation cephalosporins are precisely the drugs that extended spectrum beta-lactamases are defined by hydrolysing.\n\n**Would be correct if** the organism had been a non-ESBL Enterobacteriaceae, or the diagnosis had been meningitis or gonorrhoea.", "1": "Clavulanic acid does not reliably overcome extended spectrum beta-lactamases in clinical practice, partly because of high enzyme production and co-existing resistance mechanisms.\n\n**Would be correct if** the organism had produced only a narrow-spectrum beta-lactamase, such as many Haemophilus or Moraxella isolates.", "2": "Second-generation cephalosporins are hydrolysed by extended spectrum beta-lactamases just as the third generation are.\n\n**Would be correct if** the infection had been a susceptible community-acquired organism.", "4": "Ampicillin is readily destroyed by beta-lactamases, which is why it is combined with an inhibitor or replaced.\n\n**Would be correct if** the organism had been Listeria or an ampicillin-susceptible enterococcus."}'),
  ('PHA-0122', 'Pharmacology', 'Antimicrobials', 'Aminoglycosides', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on gentamicin for Gram-negative sepsis develops oscillopsia and unsteadiness with normal hearing. Which toxicity is this, and what dosing strategy reduces the risk?', '["Cochlear ototoxicity, which always recovers on stopping the drug", "Peripheral neuropathy, prevented by pyridoxine", "Cerebellar toxicity, prevented by magnesium supplementation", "Vestibular ototoxicity, which is irreversible; once-daily (extended-interval) dosing with trough monitoring reduces the risk", "Benign positional vertigo, unrelated to the drug"]', 3, 3, '## Aminoglycoside toxicity

```flow
Aminoglycoside accumulates in
   -> inner ear hair cells (cochlear and VESTIBULAR)
      -> irreversible destruction
      -> gentamicin and streptomycin: mainly VESTIBULAR
         (oscillopsia, unsteadiness, loss of vestibulo-ocular reflex, Dandy syndrome)
      -> amikacin and neomycin: mainly COCHLEAR (high-frequency hearing loss)
   -> proximal tubular cells
      -> non-oliguric acute kidney injury, usually REVERSIBLE
   -> neuromuscular junction
      -> prolongs neuromuscular blockade, can unmask myasthenia
```

| Why once-daily dosing helps | Detail |
|---|---|
| Bactericidal effect is concentration dependent | a high peak kills more effectively |
| Toxicity is time dependent (uptake is saturable) | a low trough lets tissues clear the drug |
| Post-antibiotic effect | killing continues after levels fall |
| Monitoring | trough level before the next dose (pre-dose), aiming below about 1 mg/L; peak levels are used in endocarditis-type divided regimens |

| Avoid or adjust in | Reason |
|---|---|
| Renal impairment | cleared entirely by glomerular filtration |
| Concurrent loop diuretic, vancomycin, cisplatin, amphotericin | additive toxicity |
| Myasthenia gravis | neuromuscular blockade |
| Pregnancy | fetal ototoxicity |

> **Key point:** Vestibular damage from gentamicin is permanent. It presents with unsteadiness and oscillopsia rather than deafness, and audiometry can be normal, so the symptoms must be sought actively and the drug stopped at once.

## Mechanism and spectrum

Aminoglycosides bind the 30S ribosomal subunit, causing misreading of mRNA; uptake into the bacterium is oxygen dependent, so they are ineffective against anaerobes and in abscesses, and their activity falls at acid pH.', '{"0": "Cochlear toxicity is also irreversible, and this patient has normal hearing with vestibular symptoms, so it is not the cochlear pattern.\n\n**Would be correct if** the patient had developed high-frequency hearing loss on amikacin, although even then it would not recover.", "1": "Peripheral neuropathy with pyridoxine prevention describes isoniazid, not gentamicin.\n\n**Would be correct if** the patient had been on antituberculous treatment and had developed glove-and-stocking sensory symptoms.", "2": "Aminoglycosides do not cause cerebellar toxicity, and magnesium actually worsens their neuromuscular blocking effect.\n\n**Would be correct if** the drug had been phenytoin at toxic levels, which causes cerebellar signs.", "4": "The temporal association with gentamicin and the combination of oscillopsia with continuous unsteadiness point to drug-induced bilateral vestibular failure, not positional vertigo, which causes brief episodes on head movement.\n\n**Would be correct if** the patient had had brief rotatory vertigo on turning in bed with a positive Dix-Hallpike test."}'),
  ('PHA-0123', 'Pharmacology', 'Antimicrobials', 'Antituberculous drugs', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on standard four-drug antituberculous therapy develops jaundice with an ALT of 450 U/L. Which drugs are the most likely cause, and what is the correct immediate action?', '["Ethambutol is the cause; stop ethambutol alone and continue the rest", "Isoniazid, rifampicin and pyrazinamide are all hepatotoxic; stop all drugs, support with a non-hepatotoxic regimen if needed, and reintroduce sequentially once liver function recovers", "Continue all four drugs, since transaminitis always settles", "Stop rifampicin alone, since it is the only hepatotoxic agent", "Stop isoniazid and give high-dose pyridoxine, continuing the other three"]', 1, 1, '## The four first-line drugs

| Drug | Key toxicity | Monitoring or prevention |
|---|---|---|
| Isoniazid | HEPATITIS, peripheral neuropathy | pyridoxine 10 to 25 mg daily; LFTs |
| Rifampicin | HEPATITIS (cholestatic), orange secretions, potent enzyme INDUCER | LFTs; warn about contact lenses and contraception failure |
| Pyrazinamide | HEPATITIS, hyperuricaemia and gout, arthralgia | LFTs, urate |
| Ethambutol | OPTIC NEURITIS: loss of acuity and red-green colour vision | baseline and periodic visual acuity and colour testing |
| Streptomycin (if used) | vestibular toxicity, nephrotoxicity | levels |

```flow
Drug-induced liver injury on TB therapy
   ALT more than 3x upper limit WITH symptoms or jaundice,
   or more than 5x without symptoms
   -> STOP ALL potentially hepatotoxic drugs (H, R, Z)
   -> if TB is severe, cover with a non-hepatotoxic regimen
      (ethambutol + a fluoroquinolone + an aminoglycoside)
   -> wait for ALT to fall below 2x and bilirubin to normalise
   -> REINTRODUCE one at a time, several days apart, with LFT checks
      (usually rifampicin first, then isoniazid, then pyrazinamide)
```

> **Key point:** Three of the four first-line drugs are hepatotoxic, so a patient with hepatitis cannot simply have one drug withdrawn. Ethambutol is the drug whose toxicity is ocular rather than hepatic, which is why it is part of the holding regimen.

## Rifampicin as an inducer

Rifampicin induces CYP enzymes powerfully, reducing the effect of combined oral contraceptives (alternative contraception needed), warfarin, corticosteroids, antiretrovirals, ciclosporin, statins and many antiepileptics.', '{"0": "Ethambutol is not hepatotoxic; its characteristic toxicity is optic neuritis, and stopping it alone would leave three hepatotoxic drugs in place.\n\n**Would be correct if** the patient had lost visual acuity or red-green colour discrimination.", "2": "Continuing in the face of jaundice with a markedly raised ALT risks fulminant hepatic failure; this degree of injury requires the drugs to be stopped.\n\n**Would be correct if** the ALT had been mildly raised, below three times normal, without symptoms, where careful continuation with monitoring is acceptable.", "3": "Rifampicin is hepatotoxic, but so are isoniazid and pyrazinamide; all three must be stopped.\n\n**Would be correct if** the picture had been isolated asymptomatic hyperbilirubinaemia without transaminitis, which rifampicin can cause by competing for bilirubin uptake.", "4": "Pyridoxine prevents isoniazid neuropathy, not hepatitis, and leaving rifampicin and pyrazinamide running would continue the liver injury.\n\n**Would be correct if** the patient had developed a peripheral neuropathy rather than hepatitis."}'),
  ('PHA-0124', 'Pharmacology', 'Antimicrobials', 'Antifungal drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with invasive aspergillosis is treated with voriconazole. Which interaction and which monitoring requirement are most important?', '["It has no significant interactions because it is cleared renally unchanged", "It requires monitoring for nephrotoxicity as its principal toxicity, like amphotericin", "It is a potent CYP inhibitor that raises levels of ciclosporin, tacrolimus, warfarin and statins; visual disturbance, hepatotoxicity and drug levels need monitoring", "It is a cell wall synthesis inhibitor and does not interact with CYP enzymes", "It needs no monitoring because its therapeutic range is very wide"]', 2, 2, '## Classes of antifungal and their problems

| Class | Mechanism | Key toxicity and interactions |
|---|---|---|
| Azoles (fluconazole, itraconazole, voriconazole, posaconazole) | inhibit 14-alpha demethylase, blocking ergosterol synthesis | CYP INHIBITION (many interactions), hepatotoxicity, QT prolongation (except voriconazole, which shortens it less predictably), visual disturbance with voriconazole |
| Polyenes (amphotericin B) | bind ergosterol, forming membrane pores | NEPHROTOXICITY, hypokalaemia, hypomagnesaemia, infusion reactions; liposomal forms less toxic |
| Echinocandins (caspofungin, anidulafungin) | inhibit beta-1,3-glucan synthesis (cell WALL) | very well tolerated, few interactions; no activity against Cryptococcus |
| Flucytosine | converted to 5-fluorouracil, inhibits DNA synthesis | marrow suppression; used with amphotericin in cryptococcal meningitis |
| Terbinafine | squalene epoxidase inhibition | hepatotoxicity, taste disturbance |

```flow
Voriconazole
   -> inhibits CYP2C9, CYP2C19 and CYP3A4
   -> raises ciclosporin, tacrolimus, sirolimus, warfarin, statins, benzodiazepines
   -> contraindicated with rifampicin, carbamazepine, St John''s wort (which destroy its own level)
   -> ITS OWN metabolism is polymorphic (CYP2C19)
      -> wide variation between patients
      -> THERAPEUTIC DRUG MONITORING is standard
   -> visual disturbance (altered colour vision, photopsia), hepatotoxicity,
      photosensitivity and skin cancer with long use, periostitis (fluoride)
```

> **Key point:** Voriconazole is the drug of choice for invasive aspergillosis, and its CYP2C19 polymorphism makes level monitoring routine: too low risks treatment failure, too high causes hepatotoxicity, visual symptoms and encephalopathy.

## Itraconazole''s own quirk

Itraconazole capsules need acid for absorption, so they must not be taken with a proton pump inhibitor, whereas the oral solution is better absorbed on an empty stomach. Itraconazole is also negatively inotropic and avoided in heart failure.', '{"0": "Voriconazole is extensively metabolised by cytochrome P450 enzymes and is one of the most interaction-prone antifungals.\n\n**Would be correct if** the drug had been fluconazole at low dose, which is largely renally cleared, although even that inhibits CYP2C9.", "1": "Nephrotoxicity is the hallmark of amphotericin B, not of voriconazole; indeed the intravenous vehicle rather than the drug is the renal consideration with voriconazole.\n\n**Would be correct if** the drug had been conventional amphotericin B, which needs potassium, magnesium and creatinine monitoring.", "3": "Cell wall synthesis inhibition describes the echinocandins; the azoles act on the cell membrane through ergosterol synthesis and do interact with CYP enzymes.\n\n**Would be correct if** the drug had been caspofungin, which has few interactions.", "4": "Voriconazole has a narrow effective range with wide interpatient variability, which is exactly why monitoring is required.\n\n**Would be correct if** the drug had been an echinocandin, which needs no routine level monitoring."}'),
  ('PHA-0125', 'Pharmacology', 'Antimicrobials', 'Antiviral drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with suspected herpes simplex encephalitis is given high-dose intravenous aciclovir. Which precaution prevents the main renal complication?', '["Co-administration of probenecid to speed renal clearance", "Giving the dose as a rapid bolus to shorten renal exposure", "Restricting fluids to concentrate the drug in cerebrospinal fluid", "Giving a loop diuretic with each dose", "Generous intravenous hydration and a slow infusion, because aciclovir crystallises in the renal tubules"]', 0, 4, '## Crystal nephropathy

```flow
Aciclovir is poorly soluble in urine
   -> high dose + concentrated urine + rapid infusion
   -> needle-shaped crystals precipitate in the renal tubules
   -> obstructive crystal nephropathy, acute kidney injury
   => prevent with generous intravenous fluids
   => infuse over at least 1 hour
   => reduce the dose for renal impairment
   => check creatinine and urine output
```

| Antiviral | Mechanism | Key toxicity |
|---|---|---|
| Aciclovir | viral thymidine kinase activates it; inhibits viral DNA polymerase | crystal nephropathy, neurotoxicity (confusion, myoclonus) especially in renal failure |
| Ganciclovir, valganciclovir | as above, for CMV | MYELOSUPPRESSION |
| Foscarnet | pyrophosphate analogue, no kinase needed (so works in thymidine kinase mutants) | nephrotoxicity, hypocalcaemia, hypomagnesaemia |
| Cidofovir | nucleotide analogue | severe nephrotoxicity (probenecid and fluids given with it) |
| Oseltamivir | neuraminidase inhibitor | nausea, neuropsychiatric effects |
| Remdesivir | RNA polymerase inhibitor | transaminitis |

> **Key point:** Aciclovir requires viral thymidine kinase to be activated, which is why it is selective for infected cells and has such a wide safety margin, and why resistance arises through thymidine kinase mutation, calling for foscarnet instead.

## Herpes encephalitis timing

Aciclovir is started on clinical suspicion, before lumbar puncture or PCR confirmation, because mortality rises sharply with delay. Treatment is given for 14 to 21 days.', '{"0": "Probenecid blocks tubular secretion and would raise aciclovir levels, increasing toxicity; it is used deliberately with cidofovir for a different, protective purpose.\n\n**Would be correct if** the drug had been cidofovir, where probenecid is co-administered to protect the tubules.", "1": "A rapid bolus produces a high peak concentration in the tubular fluid and is exactly what precipitates crystals; the infusion must be slow.\n\n**Would be correct if** the question had asked what causes the nephrotoxicity rather than what prevents it.", "2": "Fluid restriction concentrates the urine and promotes crystallisation; cerebrospinal fluid penetration is adequate at standard doses with full hydration.\n\n**Would be correct if** the problem had been raised intracranial pressure from hyponatraemia, which is managed quite differently.", "3": "A loop diuretic causes volume depletion and concentrates the tubular fluid, worsening the risk.\n\n**Would be correct if** the patient had developed fluid overload during hydration, where cautious diuresis may be needed alongside dose adjustment."}'),
  ('PHA-0126', 'Pharmacology', 'Antimicrobials', 'Macrolides and QT', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on citalopram and amiodarone is prescribed clarithromycin and collapses with torsades de pointes. Which mechanism explains this, and what is the immediate treatment?', '["Additive sodium channel blockade; sodium bicarbonate is given", "Additive calcium channel blockade; calcium gluconate is given", "Beta blockade overdose; glucagon is given", "Additive QT prolongation through blockade of the hERG potassium channel; intravenous magnesium sulphate is given immediately", "Hypokalaemia alone; potassium replacement is the only treatment"]', 3, 3, '## QT prolongation and torsades

```flow
Multiple drugs blocking the hERG (IKr) potassium channel
   -> delayed ventricular repolarisation
   -> QT interval prolongs
   -> early afterdepolarisations
   -> TORSADES DE POINTES (polymorphic VT with a twisting axis)
   -> ventricular fibrillation, sudden death
IMMEDIATE treatment: magnesium sulphate 2 g IV, even if magnesium is normal
   -> then correct potassium (aim high-normal) and calcium
   -> stop every offending drug
   -> overdrive pacing or isoprenaline for bradycardia-dependent torsades
   -> DEFIBRILLATE if it degenerates to VF
   -> AVOID class Ia and III antiarrhythmics: they worsen it
```

| Drug class | Examples |
|---|---|
| Macrolides | clarithromycin, erythromycin, azithromycin |
| Fluoroquinolones | moxifloxacin, levofloxacin |
| Antifungals | fluconazole, itraconazole |
| Antipsychotics | haloperidol, quetiapine, amisulpride |
| Antidepressants | citalopram, escitalopram, tricyclics |
| Antiarrhythmics | amiodarone, sotalol, quinidine |
| Antiemetics | ondansetron, domperidone |
| Others | methadone, hydroxychloroquine, pentamidine |

| Electrolyte risk factor | Effect |
|---|---|
| Hypokalaemia, hypomagnesaemia, hypocalcaemia | all prolong the QT |

> **Key point:** Magnesium is given first in torsades regardless of the serum magnesium level, and class Ia and III antiarrhythmics must be avoided because they prolong the QT further. Risk is highest in women, the elderly, bradycardia, heart failure and congenital long QT syndrome.

## Clarithromycin''s other problem

It is a potent CYP3A4 inhibitor, raising levels of simvastatin (rhabdomyolysis), warfarin, ciclosporin, tacrolimus, calcium channel blockers and colchicine.', '{"0": "Sodium channel blockade widens the QRS rather than prolonging the QT, and sodium bicarbonate is the treatment for tricyclic or local anaesthetic toxicity.\n\n**Would be correct if** the overdose had been with a tricyclic antidepressant showing a broad QRS.", "1": "Calcium channel blockade causes bradycardia and hypotension rather than torsades, and calcium is its antidote.\n\n**Would be correct if** the patient had taken an overdose of verapamil or diltiazem.", "2": "None of these drugs is a beta blocker, and glucagon is the receptor-independent inotrope used in beta blocker overdose.\n\n**Would be correct if** the patient had taken an overdose of propranolol.", "4": "Hypokalaemia contributes and must be corrected, but it is not the mechanism here and potassium alone does not treat torsades; magnesium comes first.\n\n**Would be correct if** the question had asked about one contributing factor rather than the mechanism and the immediate treatment."}'),
  ('PHA-0127', 'Pharmacology', 'Antimicrobials', 'Antibiotic adverse effects', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient develops profuse diarrhoea five days into a course of co-amoxiclav. Stool tests confirm Clostridioides difficile toxin. Which treatment is first line, and which drug class most commonly precipitates this?', '["Oral vancomycin, with loperamide added to control the diarrhoea", "Intravenous vancomycin, which reaches the colonic lumen effectively", "Continuing co-amoxiclav alongside metronidazole", "Oral nystatin, since the organism is a yeast", "Oral vancomycin or fidaxomicin; broad-spectrum agents such as cephalosporins, co-amoxiclav, clindamycin and fluoroquinolones are the commonest precipitants"]', 0, 4, '## Antibiotic-associated colitis

```flow
Broad-spectrum antibiotic
   -> colonic flora disrupted
   -> C difficile overgrows
   -> toxins A and B
   -> colitis, pseudomembranes
   -> diarrhoea, fever, raised white cell count, abdominal pain
   -> toxic megacolon and perforation in severe disease
```

| Step | Action |
|---|---|
| 1 | STOP the precipitating antibiotic if at all possible |
| 2 | isolate the patient; hand washing with soap and water (alcohol gel does not kill spores) |
| 3 | oral vancomycin 125 mg four times daily for 10 days, or fidaxomicin (lower recurrence) |
| 4 | severe or fulminant disease: oral vancomycin at higher dose plus intravenous metronidazole; surgical review |
| 5 | recurrent disease: fidaxomicin, bezlotoxumab, or faecal microbiota transplantation |

| Avoid | Reason |
|---|---|
| Antimotility agents (loperamide, codeine) | risk of toxic megacolon by retaining toxin |
| Intravenous vancomycin | does not reach the colonic lumen; oral vancomycin works because it is NOT absorbed |
| Proton pump inhibitors | associated with higher risk; review the indication |

> **Key point:** Oral vancomycin works precisely because it is not absorbed from the gut, so it reaches high luminal concentrations. The same drug given intravenously is useless for this infection, and intravenous metronidazole is added only in severe disease because it does reach the lumen through inflamed mucosa.

## Severity markers

White cell count above 15, a rising creatinine, a temperature above 38.5, albumin below 25, and evidence of colitis on imaging all indicate severe disease.', '{"0": "Loperamide and other antimotility drugs retain toxin in the colon and risk toxic megacolon; they are contraindicated.\n\n**Would be correct if** the diarrhoea had been a simple non-infective or secretory diarrhoea with no toxin present.", "1": "Intravenous vancomycin achieves poor luminal concentrations and is ineffective; the oral route works because the drug is not absorbed.\n\n**Would be correct if** the indication had been MRSA bacteraemia or endocarditis, where the intravenous route is essential.", "2": "The precipitating antibiotic should be stopped wherever clinically possible, since continuing it perpetuates the disruption of flora.\n\n**Would be correct if** the original infection had been life-threatening and no alternative agent existed, where the decision is taken with microbiology advice.", "3": "C difficile is a Gram-positive anaerobic spore-forming bacillus, not a yeast; nystatin treats Candida.\n\n**Would be correct if** the patient had had oral or oesophageal candidiasis after broad-spectrum antibiotics or inhaled steroids."}'),
  ('PHA-0128', 'Pharmacology', 'Antimicrobials', 'Antimalarials', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient returning from a rural area of Pakistan has Plasmodium vivax malaria. Which drug eradicates the liver hypnozoites, and which test must be done before giving it?', '["Chloroquine; a full blood count must be checked", "Artemether-lumefantrine; renal function must be checked", "Primaquine; glucose 6 phosphate dehydrogenase activity must be measured because it causes oxidative haemolysis in deficiency", "Doxycycline; liver function must be checked", "Quinine; an electrocardiogram must be done for QT prolongation"]', 2, 2, '## Clearing the two stages of vivax malaria

```flow
P vivax and P ovale form DORMANT LIVER HYPNOZOITES
   -> blood-stage treatment (chloroquine or an ACT) clears the illness
   -> but relapse occurs weeks to months later unless the liver stage is treated
PRIMAQUINE (or tafenoquine) = radical cure, kills hypnozoites
   -> an 8-aminoquinoline: generates oxidative stress
   -> in G6PD DEFICIENCY -> acute haemolysis
   => MEASURE G6PD activity first
   => also avoided in pregnancy (fetal G6PD status unknown)
```

| Species | Blood-stage treatment | Liver stage |
|---|---|---|
| P falciparum | artemisinin combination therapy; IV artesunate for severe disease | none (no hypnozoites) |
| P vivax, P ovale | chloroquine or an ACT | primaquine or tafenoquine |
| P malariae, P knowlesi | chloroquine or an ACT | none |

| Severe falciparum malaria features | - |
|---|---|
| Impaired consciousness or seizures, parasitaemia above 2%, acidosis, hypoglycaemia, renal failure, pulmonary oedema, haemoglobin below 8, shock, DIC, haemoglobinuria |

> **Key point:** Intravenous artesunate is the treatment of choice for severe falciparum malaria and is superior to quinine. Patients need follow-up for post-artesunate delayed haemolysis, and quinine itself causes hypoglycaemia (it stimulates insulin release), cinchonism, QT prolongation and rarely thrombotic thrombocytopenic purpura.

## Prophylaxis

Options include atovaquone-proguanil, doxycycline and mefloquine, chosen by destination resistance pattern, duration and contraindications; mefloquine is avoided in those with epilepsy or psychiatric illness, and doxycycline causes photosensitivity and is avoided in pregnancy and in children under 12.', '{"0": "Chloroquine clears the blood stage of vivax but does not touch the hypnozoites, so relapse follows; a blood count is not the critical pre-treatment test.\n\n**Would be correct if** the question had asked about treating the acute blood-stage infection in a chloroquine-sensitive area.", "1": "Artemisinin combinations act on blood stages only and have no effect on hypnozoites.\n\n**Would be correct if** the infection had been falciparum malaria, where no liver stage exists and an artemisinin combination is first line.", "3": "Doxycycline is used for prophylaxis and as an adjunct in treatment but does not eradicate hypnozoites.\n\n**Would be correct if** the question had asked about a prophylactic option for a traveller.", "4": "Quinine treats blood stages and does prolong the QT, but it has no action against the liver stage.\n\n**Would be correct if** artesunate had been unavailable for severe falciparum malaria, where quinine remains an alternative needing cardiac and glucose monitoring."}'),
  ('PHA-0129', 'Pharmacology', 'Antimicrobials', 'Antiretroviral therapy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient newly diagnosed with HIV is to start antiretroviral therapy. Which statement about the standard approach is correct?', '["Treatment is deferred until the CD4 count falls below 200 cells per microlitre", "Combination therapy with at least three active drugs is started regardless of CD4 count, because monotherapy leads to rapid resistance", "A single potent drug is used first to reduce the pill burden", "Treatment is given for a fixed 12-month course and then stopped", "Resistance testing is unnecessary before starting treatment"]', 1, 1, '## Why combinations, and why immediately

```flow
HIV reverse transcriptase has a very high error rate
   -> enormous viral diversity
   -> a single drug selects a resistant variant within weeks
   => at least three active agents from two or more classes
   => suppression of viral load to undetectable
   => immune recovery, and treatment as prevention
      (undetectable viral load means the virus is not transmitted sexually)
Start at diagnosis whatever the CD4 count: earlier treatment
   reduces AIDS events, non-AIDS morbidity and transmission
Treatment is LIFELONG: stopping allows rebound and resistance
```

| Class | Examples | Key toxicity |
|---|---|---|
| NRTI | tenofovir, abacavir, emtricitabine, lamivudine | tenofovir: renal tubular injury and bone loss; abacavir: hypersensitivity (HLA-B*5701 testing is MANDATORY); zidovudine: anaemia, myopathy |
| NNRTI | efavirenz, rilpivirine, doravirine | efavirenz: vivid dreams, psychiatric effects; rash; CYP interactions |
| Integrase inhibitor | dolutegravir, bictegravir, raltegravir | weight gain, insomnia; preferred third agent in most regimens |
| Protease inhibitor | darunavir, atazanavir (boosted with ritonavir or cobicistat) | dyslipidaemia, gastrointestinal effects, many CYP interactions |
| Entry and others | maraviroc (needs CCR5 tropism testing), enfuvirtide | - |

> **Key point:** HLA-B*5701 testing before abacavir is mandatory because the hypersensitivity reaction is potentially fatal and never rechallenged. Baseline resistance testing is routine, and rifampicin markedly lowers levels of many antiretrovirals, which matters greatly where tuberculosis is co-endemic.

## Immune reconstitution

Starting treatment in advanced disease can unmask or worsen an existing opportunistic infection (immune reconstitution inflammatory syndrome), which is why active tuberculosis and cryptococcal meningitis are treated first, with antiretrovirals timed carefully.', '{"0": "Universal treatment at diagnosis is now standard: deferring until the CD4 falls below 200 increases AIDS events, non-AIDS morbidity and transmission.\n\n**Would be correct if** the question had described practice from two decades ago, which trials have since overturned.", "2": "Monotherapy allows rapid selection of resistant virus and is never used for initial treatment; modern regimens are often a single tablet containing three drugs.\n\n**Would be correct if** the question had asked about single-tablet regimens, which contain several drugs in one pill rather than a single drug.", "3": "Treatment is lifelong; structured interruption trials showed worse outcomes and resistance on rebound.\n\n**Would be correct if** the therapy had been post-exposure prophylaxis, which is a defined 28-day course.", "4": "Baseline resistance testing is standard practice and guides the choice of regimen, particularly where transmitted resistance is prevalent.\n\n**Would be correct if** no resistance testing had been available, where a regimen with a high resistance barrier such as a boosted protease inhibitor or dolutegravir is chosen empirically."}'),
  ('PHA-0130', 'Pharmacology', 'Antimicrobials', 'Antibiotic mechanisms and resistance', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with MRSA bacteraemia is treated with vancomycin. Which mechanism does vancomycin use, and why does it not work against Gram-negative bacteria?', '["It binds the D-alanyl-D-alanine terminus of peptidoglycan precursors, blocking cross-linking; it is too large to cross the Gram-negative outer membrane", "It inhibits the 50S ribosomal subunit, and Gram-negative organisms lack ribosomes of that type", "It inhibits DNA gyrase, which Gram-negative bacteria do not possess", "It disrupts the cell membrane, and Gram-negative bacteria have no membrane", "It inhibits folate synthesis, which Gram-negative bacteria obtain preformed"]', 0, 0, '## Mechanism and the outer membrane barrier

```flow
Vancomycin binds the D-Ala-D-Ala terminus of the
peptidoglycan precursor (NOT the enzyme)
   -> transpeptidase and transglycosylase cannot act
   -> cross-linking fails -> cell wall weakens -> lysis
Gram-negative bacteria have an OUTER MEMBRANE
   -> vancomycin is a large glycopeptide (about 1,450 Da)
   -> cannot pass the porins
   => intrinsically resistant
VRE resistance: vanA/vanB change the terminus to D-Ala-D-LACTATE
   -> vancomycin can no longer bind
```

| Antibiotic target | Agents |
|---|---|
| Cell wall | beta-lactams (PBPs), glycopeptides (vancomycin, teicoplanin), bacitracin |
| 30S ribosome | aminoglycosides, tetracyclines |
| 50S ribosome | macrolides, clindamycin, chloramphenicol, linezolid |
| DNA gyrase and topoisomerase IV | fluoroquinolones |
| RNA polymerase | rifampicin |
| Folate synthesis | sulphonamides (dihydropteroate synthase), trimethoprim (dihydrofolate reductase) |
| Cell membrane | polymyxins/colistin, daptomycin |

| Vancomycin monitoring | Detail |
|---|---|
| Trough levels (or AUC-guided dosing) | nephrotoxicity and treatment failure both matter |
| Nephrotoxicity and ototoxicity | worse with aminoglycosides or loop diuretics |
| Rapid infusion reaction | "red man syndrome": direct histamine release, not allergy; slow the infusion and give an antihistamine |

> **Key point:** Red man syndrome is an infusion-rate phenomenon caused by direct mast cell degranulation, not an IgE allergy, so vancomycin can be continued more slowly rather than abandoned. This distinction is frequently examined.

## Alternatives in MRSA

Teicoplanin, daptomycin (not for pneumonia, since surfactant inactivates it), linezolid (marrow suppression, optic and peripheral neuropathy, serotonin syndrome with SSRIs) and ceftaroline.', '{"1": "Vancomycin does not act on ribosomes, and all bacteria have ribosomes; the 50S subunit is the target of macrolides and clindamycin.\n\n**Would be correct if** the drug had been erythromycin, clindamycin or linezolid.", "2": "DNA gyrase is present in Gram-negative bacteria and is the target of fluoroquinolones, which are highly active against them.\n\n**Would be correct if** the drug had been ciprofloxacin.", "3": "Gram-negative bacteria have both an inner and an outer membrane; membrane disruption is the mechanism of colistin and daptomycin.\n\n**Would be correct if** the drug had been colistin, which does act on the Gram-negative outer membrane.", "4": "Folate synthesis inhibition is the mechanism of sulphonamides and trimethoprim, and Gram-negative bacteria do synthesise their own folate, which is why those drugs work against them.\n\n**Would be correct if** the drug had been co-trimoxazole."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0131', 'Pharmacology', 'Antimicrobials', 'Antibiotics in pregnancy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A woman at 34 weeks of pregnancy has a urinary tract infection. Which antibiotic should be avoided at this stage, and why?', '["Cefalexin, because cephalosporins are teratogenic", "Amoxicillin, because penicillins cross the placenta", "Fosfomycin, because it causes fetal deafness", "Nitrofurantoin, because near term it can cause neonatal haemolysis", "All antibiotics, because asymptomatic infection should never be treated in pregnancy"]', 3, 3, '## Antibiotics and the trimesters

| Antibiotic | Pregnancy |
|---|---|
| Penicillins, cephalosporins | safe throughout: first choice |
| Nitrofurantoin | safe in the first and second trimesters; AVOID at term and in the third trimester near delivery (neonatal haemolysis, especially with G6PD deficiency) |
| Trimethoprim | avoid in the FIRST trimester (folate antagonist: neural tube defects) |
| Tetracyclines | avoid throughout (tooth discolouration, bone growth inhibition) |
| Fluoroquinolones | avoid (cartilage and tendon effects) |
| Aminoglycosides | avoid (fetal ototoxicity) |
| Chloramphenicol | avoid near term (grey baby syndrome) |
| Sulphonamides | avoid near term (kernicterus from bilirubin displacement) |
| Metronidazole | acceptable; avoid high single doses |

```flow
Timing matters as much as the drug:
   trimethoprim -> dangerous EARLY (folate antagonism)
   nitrofurantoin -> dangerous LATE (neonatal haemolysis)
   => the two urinary antibiotics have OPPOSITE windows of risk
```

> **Key point:** Asymptomatic bacteriuria in pregnancy must be treated, unlike in non-pregnant adults, because it progresses to pyelonephritis in a large minority and is associated with preterm birth and low birth weight.

## Grey baby syndrome

Neonates cannot glucuronidate chloramphenicol, so it accumulates and inhibits mitochondrial protein synthesis, causing vomiting, hypothermia, grey cyanosis, abdominal distension and cardiovascular collapse.', '{"0": "Cephalosporins are among the safest antibiotics in pregnancy and are a first-line choice for urinary infection at any stage.\n\n**Would be correct if** the patient had had a confirmed severe penicillin or cephalosporin allergy, which is an allergy issue rather than a pregnancy one.", "1": "Penicillins do cross the placenta but are not harmful; crossing the placenta is not in itself a reason to avoid a drug.\n\n**Would be correct if** the drug had been one whose placental transfer causes harm, such as warfarin or tetracycline.", "2": "Fosfomycin is considered acceptable in pregnancy and does not cause deafness; aminoglycosides are the ototoxic group.\n\n**Would be correct if** the drug had been gentamicin or streptomycin.", "4": "Asymptomatic bacteriuria is one of the few infections that must be treated even without symptoms in pregnancy, because of the risk of pyelonephritis and preterm birth.\n\n**Would be correct if** the patient had not been pregnant, where asymptomatic bacteriuria is usually left untreated."}'),
  ('PHA-0132', 'Pharmacology', 'Antimicrobials', 'Antibiotic stewardship', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A hospital reviews its antibiotic use. Which practice best reflects sound antimicrobial stewardship?', '["Taking cultures before starting antibiotics, treating empirically according to local guidance, then reviewing at 48 to 72 hours to narrow, switch to oral or stop", "Using the broadest available agent for every infection to guarantee cover", "Continuing every course for a standard 14 days regardless of the infection", "Avoiding cultures, since empirical treatment is always adequate", "Adding a second antibiotic whenever a patient does not improve within 24 hours"]', 0, 0, '## The stewardship sequence

```flow
1. Is this actually a bacterial infection? (avoid treating colonisation or viral illness)
2. CULTURES FIRST, where it will not delay treatment in sepsis
3. Empirical choice guided by LOCAL resistance patterns and the likely source
4. Right dose, right route, right duration
5. REVIEW AT 48 TO 72 HOURS with the culture result:
      stop / switch to oral / narrow the spectrum / continue / change
6. Document the indication, the review date and the planned duration
```

| Principle | Reason |
|---|---|
| Narrow spectrum where possible | less resistance, less C difficile, less collateral damage |
| Shortest effective duration | shorter courses are non-inferior for most infections |
| Intravenous to oral switch as soon as possible | fewer line infections, earlier discharge |
| Source control (drain the abscess, remove the line) | no antibiotic cures an undrained collection |
| Avoid treating asymptomatic bacteriuria | except in pregnancy and before urological instrumentation |

> **Key point:** Evidence now favours shorter courses for many infections: 5 days for community-acquired pneumonia, 7 days for most Gram-negative bacteraemia, 3 days for uncomplicated cystitis in women. Longer is not safer, and every extra day adds resistance and toxicity.

## Why resistance matters locally

Pakistan has among the highest rates of extensively drug-resistant typhoid and of carbapenem-resistant Gram-negative organisms, both driven in large part by unregulated antibiotic use, which makes stewardship a clinical priority rather than an administrative one.', '{"1": "Reflex use of the broadest agent drives resistance, C difficile infection and toxicity, and often provides no clinical advantage.\n\n**Would be correct if** the patient had been in septic shock with no identified source, where broad empirical cover is appropriate initially and then narrowed.", "2": "Duration is set by the infection, not by habit; most infections need far less than 14 days, while some (endocarditis, bone and joint infection) need much more.\n\n**Would be correct if** the infection had been one with an evidence-based long duration, such as osteomyelitis or endocarditis.", "3": "Cultures identify the organism and its susceptibilities, allow narrowing, and detect resistance; omitting them leaves treatment unguided.\n\n**Would be correct if** the illness had been a clearly viral upper respiratory infection, where no antibiotic and no culture are needed.", "4": "Most infections take 48 to 72 hours to show clinical improvement; adding drugs at 24 hours usually reflects impatience rather than treatment failure, and failure more often means an undrained collection or a wrong diagnosis.\n\n**Would be correct if** the patient had deteriorated with evidence of a resistant organism or a new site of infection."}'),
  ('PHA-0133', 'Pharmacology', 'Antimicrobials', 'Antihelminthic and antiprotozoal drugs', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with neurocysticercosis and multiple viable cysts is treated with albendazole. Which co-prescription is essential, and why?', '["An antibiotic, because albendazole causes bacterial overgrowth", "A proton pump inhibitor, because albendazole causes peptic ulceration", "An antihistamine, because albendazole commonly causes anaphylaxis", "A diuretic, because albendazole causes fluid retention", "A corticosteroid, because dying cysts provoke an inflammatory reaction that raises intracranial pressure"]', 0, 4, '## Treating a dying parasite inside the brain

```flow
Albendazole kills the cysticerci
   -> antigen release from dying cysts
   -> intense host inflammatory response (perilesional oedema)
   -> raised intracranial pressure, seizures, focal deficit
   => CORTICOSTEROID (dexamethasone or prednisolone) given with,
      and usually started before, the antiparasitic drug
   => ANTIEPILEPTIC for seizure control
   => fundoscopy or imaging to exclude OCULAR cysts (treatment can blind)
   => avoid antiparasitic treatment in untreated hydrocephalus or
      cysticercal encephalitis until pressure is controlled
```

| Drug | Main uses |
|---|---|
| Albendazole | neurocysticercosis, hydatid disease, ascaris, hookworm, pinworm, strongyloides |
| Mebendazole | intestinal nematodes |
| Praziquantel | schistosomiasis, tapeworms, liver flukes; also used in neurocysticercosis |
| Ivermectin | strongyloides, onchocerciasis, scabies; avoid in heavy Loa loa (encephalopathy) |
| Diethylcarbamazine | lymphatic filariasis |
| Metronidazole and tinidazole | amoebiasis, giardiasis, trichomoniasis, anaerobes |
| Paromomycin or diloxanide | luminal amoebic cysts after tissue treatment |

> **Key point:** Corticosteroids also raise albendazole levels while lowering praziquantel levels, which is another reason albendazole is often preferred in neurocysticercosis. Metronidazole''s own examinable point is the disulfiram-like reaction with alcohol and peripheral neuropathy with prolonged use.

## Treatment is not always indicated

Single calcified (dead) lesions need antiepileptic treatment only, not antiparasitic therapy, because the parasite is already dead and treatment only provokes inflammation.', '{"0": "Albendazole does not cause bacterial overgrowth, and antibiotics have no role here.\n\n**Would be correct if** the patient had had a bacterial brain abscess rather than cysticercosis.", "1": "Peptic ulceration is not a recognised albendazole effect; its concerns are hepatotoxicity and marrow suppression with prolonged courses.\n\n**Would be correct if** the drug had been an NSAID or a corticosteroid at high dose, where gastroprotection is considered.", "2": "Anaphylaxis is not a common albendazole effect; the inflammatory reaction here is local to the dying cysts, although anaphylaxis is a real risk if a hydatid cyst ruptures.\n\n**Would be correct if** the question had concerned spillage of hydatid cyst contents during surgery, where anaphylaxis must be anticipated.", "3": "Albendazole does not cause fluid retention; the problem is cerebral oedema, which is treated with a corticosteroid rather than a diuretic.\n\n**Would be correct if** the question had asked about mannitol for acutely raised intracranial pressure, which is a different measure from the routine co-prescription asked about here."}'),
  ('PHA-0134', 'Pharmacology', 'Antimicrobials', 'Drug penetration and site of infection', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with bacterial meningitis needs empirical treatment. Which property determines whether an antibiotic is suitable, and which agent is standard?', '["High protein binding, which carries the drug into the cerebrospinal fluid; vancomycin alone is standard", "Large molecular size, which traps the drug in the CSF; gentamicin is standard", "Renal clearance, which concentrates the drug centrally; nitrofurantoin is standard", "Oral bioavailability, since oral therapy is preferred; azithromycin is standard", "Good penetration of the blood-brain barrier, which improves with inflammation; ceftriaxone is standard, with amoxicillin added if Listeria is a concern"]', 0, 4, '## Getting a drug into the cerebrospinal fluid

```flow
Good CSF penetration requires
   -> small size
   -> lipid solubility
   -> LOW protein binding (only free drug crosses)
   -> not a P-glycoprotein substrate
Meningeal INFLAMMATION increases penetration
   -> which is why high-dose beta-lactams work in meningitis
   -> and why penetration falls as the inflammation settles
```

| Penetrates CSF well | Poorly |
|---|---|
| Chloramphenicol, co-trimoxazole, metronidazole, fluconazole, rifampicin, isoniazid, linezolid | aminoglycosides, first-generation cephalosporins, clindamycin |
| Third-generation cephalosporins and high-dose penicillins (adequate, especially with inflammation) | vancomycin (variable; adequate only at high dose) |

| Empirical treatment of bacterial meningitis | Reason |
|---|---|
| Ceftriaxone or cefotaxime | pneumococcus, meningococcus, Haemophilus |
| Add amoxicillin or ampicillin if over 50, pregnant or immunosuppressed | Listeria is NOT covered by cephalosporins |
| Add vancomycin where penicillin-resistant pneumococcus is prevalent | - |
| Dexamethasone with or just before the first antibiotic dose | reduces deafness and neurological sequelae in pneumococcal meningitis |
| Aciclovir if encephalitis is possible | herpes simplex |

> **Key point:** Listeria is intrinsically resistant to all cephalosporins, so amoxicillin or ampicillin must be added for neonates, adults over 50, pregnant women and the immunosuppressed. This is one of the most reliably examined facts in antimicrobial therapy.

## Do not delay

Antibiotics are given immediately when meningitis is suspected, before imaging or lumbar puncture if those would cause delay, and benzylpenicillin is given in the community before transfer when meningococcal disease is suspected.', '{"0": "High protein binding reduces rather than increases central nervous system penetration, because only unbound drug crosses, and vancomycin alone would miss Gram-negative organisms and Listeria.\n\n**Would be correct if** the organism had been a confirmed penicillin-resistant pneumococcus, where vancomycin is added rather than used alone.", "1": "Large molecules penetrate the blood-brain barrier poorly, and aminoglycosides have very poor cerebrospinal fluid penetration, which is why they are not used for meningitis.\n\n**Would be correct if** the question had asked which antibiotic class penetrates the central nervous system worst.", "2": "Nitrofurantoin concentrates in the urine and achieves no useful tissue or cerebrospinal fluid levels; it is only ever used for lower urinary tract infection.\n\n**Would be correct if** the infection had been uncomplicated cystitis.", "3": "Bacterial meningitis requires high-dose intravenous treatment; oral therapy is inadequate, and azithromycin has no role.\n\n**Would be correct if** the question had asked about treating atypical pneumonia or chlamydial infection."}'),
  ('PHA-0135', 'Pharmacology', 'Antimicrobials', 'Antibiotic allergy alternatives', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with confirmed severe penicillin anaphylaxis has a Gram-positive skin and soft tissue infection. Which antibiotic is a safe and appropriate choice?', '["Clindamycin, which has no beta-lactam ring and good Gram-positive and anaerobic cover", "Meropenem, since carbapenems never cross-react", "Cefazolin, since first-generation cephalosporins are always safe", "Co-amoxiclav, because clavulanic acid prevents the allergic reaction", "Piperacillin-tazobactam, because the combination masks the penicillin component"]', 0, 0, '## Non-beta-lactam options

```flow
TRUE penicillin anaphylaxis
   -> avoid all penicillins
   -> cephalosporin cross-reactivity is low (about 1 to 2%) and depends on
      SIDE CHAIN similarity, but in confirmed ANAPHYLAXIS a non-beta-lactam
      is the safer initial choice
   -> carbapenem cross-reactivity is very low (under 1%) but not zero
   -> aztreonam shares no side chain with penicillins (except ceftazidime)
      and is safe, but covers only Gram-negative organisms
```

| Infection type | Non-beta-lactam option |
|---|---|
| Gram-positive skin and soft tissue | clindamycin, doxycycline, co-trimoxazole, vancomycin, teicoplanin, linezolid |
| Gram-negative urinary | nitrofurantoin, trimethoprim, fosfomycin, aminoglycoside, ciprofloxacin |
| Severe Gram-negative sepsis | aztreonam plus an aminoglycoside, or a fluoroquinolone |
| Pneumonia | doxycycline, a macrolide, levofloxacin |
| Anaerobic or intra-abdominal | metronidazole plus a non-beta-lactam Gram-negative agent |

> **Key point:** Clindamycin covers streptococci, most staphylococci (including many community MRSA strains) and anaerobes, and it inhibits toxin production, which is why it is added in necrotising fasciitis and toxic shock syndrome. Its main hazard is C difficile infection.

## Confirming the allergy

Most penicillin allergy labels are inaccurate, and formal assessment allows the majority of patients to be given beta-lactams again. Confirmed anaphylaxis, Stevens-Johnson syndrome, toxic epidermal necrolysis and DRESS are permanent bars.', '{"1": "Carbapenem cross-reactivity is very low but not zero, and in confirmed anaphylaxis a non-beta-lactam is preferred where one covers the organism; a carbapenem is also unnecessarily broad for a skin infection.\n\n**Would be correct if** the patient had had a severe Gram-negative infection with no alternative and the carbapenem were given under careful supervision.", "2": "Cephalosporins are not always safe in confirmed anaphylaxis; cross-reactivity depends on side-chain similarity, and cefazolin is a beta-lactam.\n\n**Would be correct if** the history had been a mild delayed rash rather than anaphylaxis, where a cephalosporin with a dissimilar side chain is usually tolerated.", "3": "Co-amoxiclav contains amoxicillin and is strictly contraindicated; clavulanic acid inhibits bacterial enzymes, not allergic reactions.\n\n**Would be correct if** the question had asked which drug extends amoxicillin''s spectrum to beta-lactamase producers.", "4": "Piperacillin is a penicillin and is contraindicated; tazobactam does not mask or prevent allergy.\n\n**Would be correct if** the patient had had no penicillin allergy and needed broad cover including Pseudomonas."}'),
  ('PHA-0136', 'Pharmacology', 'Antimicrobials', 'Fluoroquinolones', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 70-year-old on long-term prednisolone is given ciprofloxacin and develops sudden heel pain while walking. Which adverse effect is this, and what other warnings apply to this class?', '["Myopathy from rhabdomyolysis, with creatine kinase monitoring required", "Tendinopathy and tendon rupture, with the risk increased by corticosteroids and age; aortic aneurysm, QT prolongation, seizures and peripheral neuropathy are other class warnings", "Gout, triggered by raised urate", "Avascular necrosis caused directly by the antibiotic", "Plantar fasciitis unrelated to the drug"]', 1, 1, '## Fluoroquinolone safety

```flow
Fluoroquinolones affect collagen and connective tissue
   -> TENDINOPATHY and RUPTURE (Achilles especially)
      -> risk multiplied by corticosteroids, age over 60, renal impairment,
         transplantation
      -> can occur after a single dose and up to months later
   -> AORTIC ANEURYSM and DISSECTION risk
      -> avoid in known aneurysm, Marfan or Ehlers-Danlos syndrome
   -> CARTILAGE effects -> historically avoided in children and pregnancy
```

| Other class effects | Note |
|---|---|
| QT prolongation | moxifloxacin especially |
| Seizures, confusion, delirium | lowers seizure threshold; avoid in epilepsy |
| Peripheral neuropathy | can be irreversible |
| C difficile infection | high risk |
| Dysglycaemia | both hypo- and hyperglycaemia, especially with sulphonylureas |
| Myasthenia gravis exacerbation | avoid |
| Photosensitivity | - |
| Absorption blocked by divalent cations | separate from calcium, iron, magnesium, antacids and dairy by 2 to 4 hours |

| Mechanism and spectrum | - |
|---|---|
| Inhibit DNA gyrase and topoisomerase IV | bactericidal |
| Ciprofloxacin | best Gram-negative cover including Pseudomonas; weak against pneumococcus |
| Levofloxacin, moxifloxacin | "respiratory" quinolones with pneumococcal and atypical cover |

> **Key point:** Because of the cumulative risk of disabling and potentially irreversible musculoskeletal and neurological effects, fluoroquinolones are now restricted to situations where other antibiotics are unsuitable, and should not be used for self-limiting or mild infections.

## Interaction to remember

Ciprofloxacin inhibits CYP1A2 and markedly raises theophylline levels, risking arrhythmia and seizures.', '{"0": "Rhabdomyolysis is a statin and fibrate problem, not a quinolone one; the tissue affected here is tendon, not muscle.\n\n**Would be correct if** the patient had been on simvastatin with clarithromycin and had diffuse muscle pain with a very high creatine kinase.", "2": "Fluoroquinolones do not raise urate, and acute gout affects joints rather than the Achilles tendon insertion in this way.\n\n**Would be correct if** the patient had had a hot swollen first metatarsophalangeal joint after a diuretic was started.", "3": "Avascular necrosis is associated with corticosteroids, sickle cell disease and alcohol, and affects bone (typically the femoral head), not the Achilles tendon.\n\n**Would be correct if** the patient had developed hip pain with restricted movement on long-term steroids.", "4": "The clear temporal association, the corticosteroid co-prescription and the well-documented class effect make this drug related; dismissing it risks a complete rupture.\n\n**Would be correct if** the pain had been long-standing, on the plantar surface, worst on first standing in the morning, and unrelated to any new drug."}'),
  ('PHA-0137', 'Pharmacology', 'Antimicrobials', 'Tetracyclines and chloramphenicol', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 7-year-old child with a rickettsial infection needs treatment. Which consideration applies to doxycycline in children?', '["Short courses of doxycycline are now accepted in children because tooth staining is dose and duration related, and it remains the treatment of choice for rickettsial infection", "Doxycycline is absolutely contraindicated at any age below 12, and no tetracycline may be used", "Doxycycline causes irreversible deafness in children", "Doxycycline is ineffective against rickettsial organisms", "Chloramphenicol is the only acceptable option in children at any age"]', 0, 0, '## Weighing a small risk against a serious disease

```flow
Tetracyclines chelate calcium
   -> deposit in developing teeth and bone
   -> permanent yellow-brown discolouration, enamel hypoplasia
   -> risk relates to DOSE and DURATION, and to the period of tooth formation
Doxycycline binds calcium LESS than older tetracyclines
   -> short courses (under about 21 days) show little or no staining
   -> rickettsial infection (scrub typhus, Rocky Mountain spotted fever,
      Mediterranean spotted fever) is potentially fatal and doxycycline
      is clearly the most effective treatment
   => doxycycline is used in children for these indications
```

| Tetracycline fact | Detail |
|---|---|
| Mechanism | binds the 30S ribosomal subunit, bacteriostatic |
| Spectrum | atypical pneumonia, rickettsia, brucella, chlamydia, Lyme disease, acne, malaria prophylaxis |
| Absorption | reduced by calcium, iron, magnesium, antacids and dairy |
| Oesophagitis | take upright with plenty of water |
| Photosensitivity | common; advise sun protection |
| Benign intracranial hypertension | rare; headache and visual symptoms |
| Renal impairment | avoid all except DOXYCYCLINE |
| Pregnancy | avoid |

> **Key point:** Doxycycline is the tetracycline that is safe in renal impairment, because it is excreted largely in the faeces rather than by the kidney, and it is also the one whose paediatric restriction has been relaxed for short courses in serious infection.

## Chloramphenicol''s place

Systemic chloramphenicol is reserved for severe infection where nothing else serves, because of aplastic anaemia (idiosyncratic, irreversible), dose-related marrow suppression and grey baby syndrome in neonates. Topical and eye preparations are widely and safely used.', '{"1": "The absolute prohibition has been relaxed for short courses in serious infection, and rickettsial disease is exactly such a situation.\n\n**Would be correct if** the indication had been a trivial or self-limiting infection, where the small risk would not be justified.", "2": "Deafness is caused by aminoglycosides and loop diuretics, not tetracyclines.\n\n**Would be correct if** the drug had been gentamicin or furosemide at high dose.", "3": "Doxycycline is the drug of choice for rickettsial infections and is highly effective.\n\n**Would be correct if** the organism had been one outside its spectrum, such as Pseudomonas.", "4": "Systemic chloramphenicol carries a risk of fatal aplastic anaemia and is reserved for situations where no safer drug exists; it is not preferred in children.\n\n**Would be correct if** no alternative had been available for a life-threatening infection, which is the only remaining role for systemic chloramphenicol."}'),
  ('PHA-0138', 'Pharmacology', 'Antimicrobials', 'Co-trimoxazole', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with HIV and a CD4 count of 90 is given high-dose co-trimoxazole for Pneumocystis pneumonia and develops a potassium of 6.0 mmol/L and a creatinine rise. Which mechanism explains these findings?', '["Sulfamethoxazole causes acute tubular necrosis in every patient at this dose", "Co-trimoxazole causes a true reduction in glomerular filtration rate equal to the creatinine rise", "Trimethoprim blocks the epithelial sodium channel like amiloride, reducing potassium secretion, and competes with creatinine for tubular secretion", "The hyperkalaemia is caused by haemolysis from G6PD deficiency", "Trimethoprim stimulates aldosterone release, retaining potassium"]', 2, 2, '## Two separate renal effects

```flow
TRIMETHOPRIM is structurally similar to AMILORIDE
   -> blocks the epithelial sodium channel in the distal nephron
   -> less sodium reabsorption -> less potassium secretion
   -> HYPERKALAEMIA (dose related: marked at Pneumocystis doses)
   -> risk multiplied by ACE inhibitors, ARBs, spironolactone, renal impairment

TRIMETHOPRIM also competes with CREATININE for tubular secretion
   -> measured creatinine RISES
   -> with no true fall in glomerular filtration rate
   -> a "pseudo" rise, reversible on stopping
```

| Co-trimoxazole adverse effect | Note |
|---|---|
| Hyperkalaemia | trimethoprim''s ENaC block |
| Creatinine rise | competition for tubular secretion |
| Rash, including Stevens-Johnson syndrome and toxic epidermal necrolysis | sulphonamide component |
| Marrow suppression, megaloblastic change | folate antagonism (folinic acid may be given) |
| Haemolysis in G6PD deficiency | sulphonamide |
| Hyponatraemia | at high dose |
| Interaction with methotrexate | additive antifolate: avoid |
| Interaction with warfarin | displacement plus CYP2C9 inhibition: INR rises |
| Kernicterus in neonates | bilirubin displacement |

> **Key point:** Co-trimoxazole is first-line both for treating Pneumocystis pneumonia (21 days, high dose, with prednisolone if the arterial oxygen is low) and for prophylaxis when the CD4 count is below 200. Both the hyperkalaemia and the creatinine rise are expected at treatment doses and are monitored rather than automatically treated as renal failure.

## Mechanism of the combination

Sulfamethoxazole blocks dihydropteroate synthase and trimethoprim blocks dihydrofolate reductase, two sequential steps in bacterial folate synthesis, giving synergistic bactericidal action.', '{"0": "Acute tubular necrosis is not the usual mechanism and certainly does not occur in every patient; interstitial nephritis is possible but less common than these two predictable effects.\n\n**Would be correct if** the patient had had an eosinophilic interstitial nephritis with rash, fever and urinary white cells.", "1": "Part of the creatinine rise is artefactual, caused by competition for tubular secretion rather than a genuine fall in filtration, which is why the rise often reverses promptly.\n\n**Would be correct if** the patient had been genuinely volume depleted or had developed interstitial nephritis, where the fall in filtration is real.", "3": "Haemolysis in G6PD deficiency causes anaemia and jaundice and can raise potassium modestly, but it is not the mechanism of the dose-dependent hyperkalaemia seen with trimethoprim.\n\n**Would be correct if** the patient had developed anaemia with jaundice, dark urine and bite cells on the film.", "4": "Trimethoprim does not stimulate aldosterone; it blocks the channel that aldosterone acts upon, producing a hypoaldosteronism-like picture.\n\n**Would be correct if** the question had asked which hormone''s action trimethoprim opposes, where aldosterone is the answer."}'),
  ('PHA-0139', 'Pharmacology', 'Antimicrobials', 'Antimicrobial prophylaxis', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient is to have an elective colorectal resection. Which approach to surgical antibiotic prophylaxis is correct?', '["A 5-day course of antibiotics starting the day before surgery", "A single intravenous dose within 60 minutes before the incision, covering Gram-negative organisms and anaerobes, repeated only for long operations or major blood loss", "Antibiotics started in recovery once the operation is complete", "No prophylaxis, since the bowel is cleaned mechanically", "A single oral dose on the morning of surgery, whatever the operation"]', 1, 1, '## Timing is the whole point

```flow
Aim: adequate TISSUE concentration at the moment of incision
   -> give intravenously within 60 min before incision
      (120 min for vancomycin or a fluoroquinolone, which infuse slowly)
   -> redose if the operation exceeds about 2 half-lives of the drug,
      or if blood loss exceeds about 1.5 litres
   -> STOP within 24 h (usually a single dose)
      -> prolonging it adds resistance and C difficile without reducing infection
```

| Surgery type | Prophylaxis |
|---|---|
| Clean (no viscus entered, e.g. hernia with mesh, joint replacement) | single dose covering staphylococci |
| Clean-contaminated (bowel, biliary, urinary, respiratory tract entered) | cover the expected flora |
| Colorectal | Gram-negative and anaerobic cover (e.g. a cephalosporin plus metronidazole, or co-amoxiclav) |
| Contaminated or dirty | this is TREATMENT, not prophylaxis, and continues postoperatively |

| Other measures that reduce surgical infection | - |
|---|---|
| Normothermia, glycaemic control, oxygenation | - |
| Hair removal with clippers, not razors | - |
| Chlorhexidine-alcohol skin preparation | - |
| Smoking cessation before surgery | - |

> **Key point:** Prophylaxis given after the incision is almost useless, and courses continued beyond 24 hours increase resistance and C difficile infection without further reducing wound infection. One well-timed dose is the standard of care.

## Endocarditis prophylaxis

Routine antibiotic prophylaxis for dental procedures is no longer recommended for most patients in many guidelines, although practice varies; good oral hygiene matters more.', '{"0": "Starting the day before and continuing for days increases resistance and C difficile without reducing surgical site infection; tissue levels at incision are what matter.\n\n**Would be correct if** the operation had been for established infection, which is treatment rather than prophylaxis.", "2": "Giving the antibiotic after the incision has closed misses the window entirely; bacteria contaminate the wound during the operation.\n\n**Would be correct if** the question had asked what constitutes ineffective practice.", "3": "Mechanical bowel preparation alone does not prevent surgical site infection; antibiotic prophylaxis is standard for colorectal surgery, and oral antibiotics with mechanical preparation reduce infection further.\n\n**Would be correct if** the procedure had been one where prophylaxis is genuinely not indicated, such as a simple diagnostic endoscopy.", "4": "Oral dosing cannot be relied upon to produce adequate tissue levels at a predictable time, and the choice of agent must match the expected flora of the specific operation.\n\n**Would be correct if** the regimen had been oral antibiotics given alongside mechanical bowel preparation the day before, which is an additional measure rather than a substitute for the intravenous dose."}'),
  ('PHA-0140', 'Pharmacology', 'Antimicrobials', 'Antimicrobial pharmacodynamics', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which dosing principle follows from the fact that beta-lactams are time dependent while aminoglycosides are concentration dependent?', '["Both classes should be given once daily to maximise the peak concentration", "Both classes should be given by continuous infusion to keep levels constant", "Beta-lactams work best when the concentration stays above the MIC for as long as possible, favouring frequent dosing or infusion; aminoglycosides work best with a high peak, favouring once-daily dosing", "Beta-lactams should be given once daily and aminoglycosides four times daily", "Dosing frequency makes no difference to either class, only the total daily dose"]', 2, 2, '## Two different kill patterns

```flow
TIME-DEPENDENT killing (beta-lactams, vancomycin, clindamycin, macrolides)
   -> what matters is the TIME above the MIC (T>MIC)
   -> raising the peak adds nothing once the MIC is exceeded
   -> => dose FREQUENTLY, or give by extended or continuous infusion
   -> e.g. benzylpenicillin 4-hourly, meropenem as an extended infusion

CONCENTRATION-DEPENDENT killing (aminoglycosides, fluoroquinolones,
metronidazole, daptomycin)
   -> what matters is the PEAK to MIC ratio (Cmax/MIC) or the AUC/MIC
   -> a high peak kills more, and a long trough-free interval reduces toxicity
   -> plus a POST-ANTIBIOTIC EFFECT: killing continues after levels fall
   -> => dose ONCE DAILY at a high dose
```

| Parameter | Drugs | Dosing goal |
|---|---|---|
| T above MIC | beta-lactams | frequent dosing, prolonged infusion |
| Cmax/MIC | aminoglycosides | high peak, once daily |
| AUC/MIC | fluoroquinolones, vancomycin, azithromycin | total exposure matters |

> **Key point:** This is the pharmacodynamic reason for two familiar practices that look contradictory: giving penicillin four to six times a day, and giving gentamicin once a day. Both maximise killing while minimising harm, but by opposite routes.

## Why it matters in sepsis

In critical illness the volume of distribution expands and renal clearance may be augmented, so standard doses often fail to achieve these targets. Loading doses, extended infusions of beta-lactams and therapeutic drug monitoring are used to compensate.', '{"0": "Once-daily dosing of a beta-lactam leaves long periods below the minimum inhibitory concentration, allowing regrowth, because its killing depends on time above the MIC rather than on the peak.\n\n**Would be correct if** both classes had been concentration dependent, which they are not.", "1": "Continuous infusion suits beta-lactams but defeats the purpose for aminoglycosides, where a constant mid-range level gives neither a high peak for killing nor a low trough to limit toxicity.\n\n**Would be correct if** the question had concerned beta-lactams alone, where extended or continuous infusion is increasingly used.", "3": "This reverses both principles and would be the worst of both worlds: poor killing and maximal toxicity.\n\n**Would be correct if** the pharmacodynamics of the two classes had been the opposite of what they are.", "4": "Dosing interval profoundly affects both efficacy and toxicity for both classes; the same total daily dose given differently gives very different outcomes.\n\n**Would be correct if** the drugs had shown neither time nor concentration dependence, which does not describe any clinically used antibiotic."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0121' AND 'PHA-0140';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 140) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 140);
