-- Doctors bank: serious errors from the deep audit (11 Dec 2026).
-- MED-0195 key now 12 months (a thickened nerve makes leprosy multibacillary); CMD-0071 no intrauterine device at 3 weeks,
-- DMPA from 6 weeks; MIC-0101 WHO hyperparasitaemia over 10%; MIC-0177 co-trimoxazole bactericidal; CMD-0108 mnemonic;
-- PHA-0072 absolute vs correct-first bars; MED-0024 Wells 4.5; MED-0023 no recent surgery; MED-0248, MED-0150 stems;
-- wrong-option notes that contradicted their option (MED-0136, 0166, 0234, ANA-0214, PHS-0205); PHA-0024, PHA-0192, PAT-0006.
UPDATE questions SET options = '["Dapsone alone for 2 years", "Rifampicin, dapsone and clofazimine for 6 months", "Oral isoniazid for 6 months", "Rifampicin, dapsone and clofazimine for 12 months", "No treatment is needed because the smear is negative"]', why = '## Leprosy (Hansen disease)

```flow
Mycobacterium leprae: grows in COOL areas (skin, peripheral nerves)
   -> ANAESTHETIC hypopigmented/red patches
   -> THICKENED NERVES (ulnar, common peroneal, great auricular)
   -> neuropathy -> injuries, ulcers, deformity (claw hand, foot drop)
   Spectrum: TUBERCULOID (good cell immunity, few lesions) ->
             LEPROMATOUS (poor immunity, many bacilli, leonine facies)
WHO classification:
   PAUCIBACILLARY: 1 to 5 lesions, no nerve involvement, smear negative
   MULTIBACILLARY: over 5 lesions, OR nerve involvement, OR smear positive
   => WHO 2018: SAME 3 drugs for both:
      RIFAMPICIN + DAPSONE + CLOFAZIMINE
      PB: 6 months | MB: 12 months
   => reactions (type 1 reversal, type 2 ENL): PREDNISOLONE,
      thalidomide for ENL
   => nerve care, eye care, footwear; contacts: single-dose rifampicin
```

This man has only 3 patches and a negative smear, but the thickened ulnar nerve is nerve involvement, and any one of the three criteria makes the disease multibacillary. So he needs the 12-month course.

> Key point: under the WHO rule a single thickened nerve makes leprosy multibacillary, even with few patches and a negative smear, so the course is 12 months of rifampicin, dapsone and clofazimine.', wrong = '{"0": "Dapsone monotherapy led to widespread resistance and is no longer used.\n\n**Would be correct if** he had dermatitis herpetiformis needing itch control.", "1": "Six months is the paucibacillary course. With 3 patches and a negative smear this looks paucibacillary, but the thickened ulnar nerve is nerve involvement, which makes the disease multibacillary under the WHO rule.\n\n**Would be correct if** he had the same 3 anaesthetic patches with no thickened nerve and a negative smear.", "2": "Isoniazid treats tuberculosis, not leprosy.\n\n**Would be correct if** he had latent TB infection.", "4": "A negative smear does not rule leprosy out: anaesthetic patches with a thickened nerve are diagnostic and need treatment.\n\n**Would be correct if** these were simple pityriasis alba patches with normal sensation in a child."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0195';
UPDATE questions SET options = '["A progestogen-only method, such as a progestogen implant or the progestogen-only pill", "A combined oral contraceptive pill started today", "Reliance on the lactational amenorrhoea method for the next two years", "A combined injectable contraceptive given monthly", "No method for six months, since breastfeeding provides complete protection"]', why = '## Why progestogen-only

Combined hormonal methods contain oestrogen, which reduces milk volume and is also prothrombotic in the early puerperium. Progestogen-only methods do neither.

| Method | Earliest start after delivery, breastfeeding |
|---|---|
| Progestogen-only pill, implant | immediately, any time |
| DMPA injection | from 6 weeks (WHO; UK guidance allows earlier) |
| Levonorgestrel IUS or copper IUD | within 48 hours, or from 4 weeks (not between) |
| Combined pill, patch, ring, combined injectable | **from 6 months** while breastfeeding |
| Male or female condom | immediately |
| Female or male sterilisation | immediately or at 6 weeks, if family complete |

At three weeks, with exclusive breastfeeding and a wish to space for three years, a long-acting reversible method is the best fit, and the one she can have today is the implant: it lasts 3 to 5 years, is reversible and needs nothing from her each day. An intrauterine device cannot go in at three weeks (the window is the first 48 hours, then again from 4 weeks), so it is offered at a visit from 4 weeks. In Pakistan''s public sector the copper IUCD (often placed within 48 hours of delivery) and the implant are what is usually available; the levonorgestrel system is rarely stocked.

```flow
Breastfeeding + wants spacing, not limiting
-> avoid oestrogen before 6 months
-> LARC: implant today
-> intrauterine device (copper IUD or IUS) from 4 weeks
-> highest effectiveness, lowest user burden
```

| Method | Typical-use failure per 100 women-years |
|---|---|
| Implant | 0.05 |
| Levonorgestrel IUS | 0.2 |
| Copper IUD | 0.8 |
| DMPA injection | 4 |
| Combined pill | 7 |
| Male condom | 13 |
| Withdrawal | 20 |
| Lactational amenorrhoea, conditions met | 2 |

> Key point: the gap between perfect use and typical use is the whole argument for long-acting reversible contraception. Methods that require nothing of the user each day or each month have typical-use failure rates close to their perfect-use rates.

## Why spacing matters medically

Short birth intervals, under 24 months, raise the risk of preterm birth, low birth weight, small size for gestational age and neonatal and maternal death. WHO advises waiting at least 24 months after a live birth before the next conception. Contraception is therefore not only a matter of choice but a maternal and child survival intervention.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0071';
UPDATE questions SET options = '["Oral chloroquine", "Oral primaquine", "Intravenous artesunate", "Oral doxycycline alone", "Intravenous quinine"]', why = 'This is **severe falciparum malaria**: impaired consciousness (**cerebral malaria**), jaundice, **haemoglobinuria**. Any one of these makes the disease severe. His 8% parasitaemia is below the WHO hyperparasitaemia cut-off (**over 10%**); lower cut-offs are used in non-endemic countries (5% in the USA, 2% in the UK). **Banana-shaped (crescent) gametocytes** and **multiple rings per cell** are typical of **P. falciparum**.

**IV artesunate** is the drug of choice (lower mortality than quinine), followed by a full oral **artemisinin-based combination therapy (ACT)**.

## Why falciparum is dangerous
- Infects **red cells of all ages** (high parasitaemia)
- **PfEMP1** knobs make infected cells stick to endothelium (**cytoadherence**) in brain, kidney, placenta
- **No hypnozoites**, so no relapses

## Features of severe malaria
Cerebral malaria, severe anaemia, **hypoglycaemia** (also from quinine), acidosis, AKI, ARDS, shock, bleeding.

> Severe falciparum malaria: IV artesunate, then a full ACT course.', wrong = '{"0": "P. falciparum in Pakistan is largely chloroquine-resistant, and oral drugs are not suitable for severe disease.\n\n**Would be correct if** a patient had **uncomplicated P. vivax** malaria in an area without chloroquine resistance.", "1": "Primaquine kills hypnozoites and gametocytes but does not treat the blood-stage of severe malaria.\n\n**Would be correct if** the question asked about **radical cure of vivax** after G6PD testing, or a single low dose to block falciparum transmission.", "3": "Doxycycline is a slow-acting partner drug and never used alone for severe malaria.\n\n**Would be correct if** the question asked about **malaria chemoprophylaxis** for a traveller.", "4": "Quinine is the alternative only if artesunate is unavailable: artesunate has the lower mortality, and quinine causes hypoglycaemia and cinchonism.\n\n**Would be correct if** **artesunate were not available** in the hospital."}', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0101';
UPDATE questions SET why = 'The **minimum inhibitory concentration (MIC)** is the **lowest concentration of a drug that prevents visible growth** after standard incubation. The **minimum bactericidal concentration (MBC)** is the lowest concentration that **kills 99.9%** of the inoculum. For **bactericidal** drugs the MBC is close to the MIC; for **bacteriostatic** drugs it is much higher.

## Susceptibility testing
| Method | Output |
|---|---|
| **Broth microdilution** | **MIC** (reference method) |
| **Disc diffusion (Kirby-Bauer)** | **Zone diameter**, interpreted against standards |
| **E-test** (gradient strip) | MIC |
| Automated systems | MIC |

Results are reported as **susceptible, intermediate or resistant** by comparing the MIC with **breakpoints**, which take into account the concentrations achievable at the site of infection.

## Bactericidal vs bacteriostatic
| Bactericidal | Bacteriostatic |
|---|---|
| β-lactams, **aminoglycosides**, fluoroquinolones, vancomycin, metronidazole, rifampicin, co-trimoxazole (the combination) | **Macrolides**, **clindamycin**, tetracyclines, a sulfonamide or trimethoprim alone, chloramphenicol, linezolid |

Bactericidal drugs are preferred in **endocarditis, meningitis, neutropenia and osteomyelitis**.

> MIC = lowest concentration that stops visible growth.', updated_at = unixepoch() * 1000 WHERE id = 'MIC-0177';
UPDATE questions SET why = '## The toxidrome

The combination of pinpoint pupils, salivation, bronchorrhoea, bradycardia, vomiting and fasciculation is organophosphate (or carbamate) poisoning.

```flow
Organophosphate
-> phosphorylates acetylcholinesterase
-> enzyme inactivated
-> acetylcholine accumulates at all cholinergic synapses
-> MUSCARINIC + NICOTINIC + central effects
```

| Receptor class | Effects | Mnemonic |
|---|---|---|
| Muscarinic | **D**iarrhoea, **U**rination, **M**iosis, **B**ronchorrhoea/**B**radycardia, **E**mesis, **L**acrimation, **S**alivation | DUMBELS |
| Nicotinic | **M**ydriasis, **T**achycardia, **W**eakness, **H**ypertension, **F**asciculation | MTWHF (the weekdays) |
| Central | confusion, seizures, coma, respiratory depression | - |

Death is from respiratory failure: bronchorrhoea and bronchospasm flood the airway, the respiratory muscles are paralysed by depolarising blockade, and the central respiratory drive is depressed.

## Treatment

| Drug | Action | Endpoint |
|---|---|---|
| **Atropine** | competitively blocks muscarinic receptors | **a clear chest** (dry secretions), with dry skin, systolic pressure over 80 and heart rate over 80; do not wait for dilated pupils, and tachycardia alone is not a reason to stop; doubling doses until achieved, then infusion |
| **Pralidoxime (or obidoxime)** | reactivates acetylcholinesterase before it "ages" | nicotinic effects, muscle weakness |
| Diazepam | seizure control, reduces central toxicity | seizures |
| Oxygen, airway, ventilation | treats respiratory failure, the cause of death | - |
| Decontamination: remove clothing, wash skin | stops ongoing absorption; staff need gloves | - |

> Key point: the endpoint for atropine is **clearing of bronchial secretions**, because that is what kills. Chasing a dilated pupil leads to gross over-atropinisation, and stopping when the heart rate rises leads to fatal under-treatment. Doses required are often enormous, far beyond ordinary clinical experience.

## Why pralidoxime must be early

Once the phosphorylated enzyme "ages" by losing an alkyl group, it becomes resistant to reactivation. Oximes therefore work best in the first hours and are of little use late. Carbamates, by contrast, bind reversibly and do not age, so atropine alone usually suffices and oximes are often considered unnecessary.

## Prevention: the real answer

| Measure |
|---|
| Ban or restrict the most hazardous formulations (WHO class Ia and Ib) |
| Safer alternatives and integrated pest management |
| Closed transfer systems and protective equipment, with training in the local language |
| Secure storage away from the home, to prevent accidental and self-poisoning |
| Restrict access to highly toxic pesticides: a proven means-restriction suicide prevention measure |
| Re-entry intervals after spraying; no spraying in high wind |
| Cholinesterase monitoring of regularly exposed workers |

The means-restriction point matters greatly: pesticide self-poisoning is among the commonest methods of suicide in rural South Asia, and national bans on the most lethal compounds have produced measurable falls in overall suicide rates.', updated_at = unixepoch() * 1000 WHERE id = 'CMD-0108';
UPDATE questions SET why = '## How alteplase works and when it is barred

```flow
Alteplase (recombinant tissue plasminogen activator)
   -> converts plasminogen to plasmin
   -> plasmin degrades fibrin
   -> clot lysis
   -> but also lyses haemostatic plugs anywhere
   -> bleeding risk, above all intracranial
```

| Absolute contraindications | Note |
|---|---|
| Intracranial haemorrhage, now or ever | - |
| Suspected subarachnoid haemorrhage | - |
| Known intracranial neoplasm, aneurysm or arteriovenous malformation | - |
| Recent significant head trauma or stroke (within 3 months) | - |
| Active bleeding or bleeding diathesis; platelets below 100 | - |
| Recent major surgery, or arterial puncture at a non-compressible site | - |
| Beyond the time window (4.5 h for intravenous alteplase) | thrombectomy may still apply |

| Correct first, then treat | Note |
|---|---|
| Blood pressure above 185/110 | lowered (for example with labetalol), then alteplase can be given |
| Glucose below 2.7 mmol/L (50 mg/dL) | treat the hypoglycaemia; it can mimic a stroke |
| Glucose above 22 mmol/L (400 mg/dL) | can also mimic a stroke; correct and reassess |

> **Key point:** A non-contrast CT head excluding haemorrhage is mandatory before thrombolysis. Blood pressure above 185/110 is a relative bar that is actively treated to allow treatment, whereas haemorrhage on the scan ends the discussion.

## After thrombolysis

No antiplatelet or anticoagulant for 24 hours, neurological observations frequently, and a repeat scan if the patient deteriorates (suggesting haemorrhagic transformation, treated with cryoprecipitate and tranexamic acid).', wrong = '{"0": "A glucose of 7.8 mmol/L (140 mg/dL) is normal or mildly raised and is no bar to treatment; only a glucose below 2.7 mmol/L (50 mg/dL), or a very high level causing a mimic, matters.\n\n**Would be correct if** the glucose had been 2.0 mmol/L (36 mg/dL), where hypoglycaemia must be corrected and may be the whole explanation for the deficit.", "2": "Advanced age is not a contraindication; thrombolysis benefits patients over 80 and age alone must not exclude them.\n\n**Would be correct if** the question had asked which group was excluded from the original trials, which is a historical rather than a clinical answer.", "3": "162/94 is below the 185/110 threshold and needs no intervention before treatment.\n\n**Would be correct if** the blood pressure had been 200/120 and had not responded to treatment.", "4": "A history of migraine is not a contraindication, although hemiplegic migraine can be a stroke mimic and the diagnosis must be reconsidered on clinical grounds.\n\n**Would be correct if** the current episode had been a clear-cut typical migraine aura, where the diagnosis of stroke itself would be in doubt."}', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0072';
UPDATE questions SET stem = 'A 34-year-old woman on the combined oral contraceptive pill has had pleuritic chest pain and breathlessness for a day. Her heart rate is 108, her blood pressure is 124/80 mmHg and her SpO2 is 94% on air. PE is the most likely diagnosis, giving a Wells score of 4.5. CT pulmonary angiography is not available until the next morning. Her renal function is normal and she has no bleeding risk. What should be done now?', why = '## Using the Wells score

```flow
Suspected PE -> two-level Wells score
   PE LIKELY (more than 4)
        -> CTPA straight away (NO D-dimer needed)
        -> scan delayed? -> INTERIM ANTICOAGULATION (DOAC such as apixaban or rivaroxaban, or LMWH)
   PE UNLIKELY (4 or less)
        -> D-DIMER
        -> negative: PE effectively excluded
        -> positive: CTPA (interim anticoagulation if delayed)
   => positive CTPA, stable -> DOAC for at least 3 months
      (provoked by the pill: stop the pill, 3 months; unprovoked: consider long term)
```

| Wells criteria | Points |
|---|---|
| Clinical signs of DVT | 3 |
| PE the most likely diagnosis | 3 |
| Heart rate above 100 | 1.5 |
| Immobilisation or surgery in previous 4 weeks | 1.5 |
| Previous DVT/PE | 1.5 |
| Haemoptysis | 1 |
| Cancer | 1 |

Her score is 3 (PE the most likely diagnosis) + 1.5 (heart rate above 100) = 4.5. The pill raises her risk but is not a Wells item.

> Key point: PE likely and the scan delayed = anticoagulate now. A D-dimer is used only when PE is unlikely.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0024';
UPDATE questions SET options = '["Allopurinol", "Rasburicase", "Probenecid", "Colchicine", "Febuxostat"]', wrong = '{"0": "Allopurinol stops NEW uric acid production but does not remove the uric acid already present.\n\n**Would be correct if** this were PREVENTION in a low or intermediate risk patient before starting chemotherapy.", "2": "Uricosurics increase urinary uric acid and would worsen urate nephropathy.\n\n**Would be correct if** a patient with gout who under-excretes urate had normal kidney function and no stones.", "3": "Colchicine treats gout inflammation, not hyperuricaemia, and is toxic in AKI.\n\n**Would be correct if** a patient had an acute gout attack with normal renal function.", "4": "Febuxostat is another xanthine oxidase inhibitor: like allopurinol it stops new uric acid forming but does not remove the uric acid already present, so it is too slow here.\n\n**Would be correct if** a patient intolerant of allopurinol needed tumour lysis prevention or long-term gout control."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0136';
UPDATE questions SET wrong = '{"0": "Methotrexate and sulfasalazine do not work for axial disease.\n\n**Would be correct if** he had peripheral arthritis, for example psoriatic arthritis with swollen small joints, where methotrexate helps.", "1": "Systemic steroids have little role in axial spondyloarthritis, and long-term use brings osteoporosis to a spine that is already at risk of fracture.\n\n**Would be correct if** he had polymyalgia rheumatica, an older patient with shoulder and hip girdle stiffness and a high ESR, where long-term low-dose oral prednisolone is the treatment.", "2": "Rest worsens inflammatory back pain; exercise improves it, which is one of the features that marks the pain as inflammatory.\n\n**Would be correct if** nothing: no form of back pain is treated with bed rest now, and even after an acute strain staying active is advised.", "3": "Surgery is for severe fixed deformity or spinal fracture, not early disease.\n\n**Would be correct if** he had severe fixed kyphosis limiting forward vision decades later."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0166';
UPDATE questions SET wrong = '{"0": "Paracetamol lowers a raised hypothalamic set point (fever); in heat stroke the set point is normal.\n\n**Would be correct if** he had fever from an infection such as malaria.", "1": "Dantrolene has no proven benefit in heat stroke.\n\n**Would be correct if** this were malignant hyperthermia during anaesthesia.", "2": "Delay in cooling increases death and organ damage: the time spent above 40 °C is what injures the brain, kidneys and liver.\n\n**Would be correct if** he had chronic severe hyponatraemia, the classic condition where correction must be slow (over 24 hours or more) to avoid harm; heat stroke is the opposite, where speed saves lives.", "4": "Aspirin is not a cooling agent and adds bleeding risk in DIC.\n\n**Would be correct if** he had an acute coronary syndrome."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0234';
UPDATE questions SET why = '## Choosing the agent

Beta 1 selectivity matters when the lungs, the pancreas or the peripheral circulation are at risk.

| Agent | Selectivity | Note |
|---|---|---|
| Bisoprolol, metoprolol, atenolol | beta 1 selective | preferred in asthma, diabetes, peripheral vascular disease |
| Propranolol, timolol, nadolol | non-selective | avoid in asthma; propranolol used in thyrotoxicosis, tremor, migraine, variceal prophylaxis |
| Carvedilol, labetalol | non-selective + alpha 1 block | heart failure (carvedilol), pregnancy (labetalol) |
| Sotalol | non-selective + class III | antiarrhythmic; QT prolongation |
| Nebivolol | beta 1 + nitric oxide release | vasodilating |

```flow
Any beta blocker in a patient on insulin
   -> masks the tachycardia and palpitations of hypoglycaemia (beta 1)
   -> sweating is preserved (cholinergic)
Non-selective agents also
   -> blunt tremor (beta 2)
   -> impair hepatic glycogenolysis, so glucose recovers more slowly (beta 2)
   -> narrow the airways (beta 2)
So: choose a beta 1 selective drug
```

> **Key point:** After myocardial infarction the mortality benefit of beta blockade is large, so mild or well-controlled asthma is a relative, not absolute, contraindication. A cardioselective agent is started at a low dose with monitoring, and the patient is warned that sweating may be the only remaining warning of a low glucose.

## Other key cautions

Beta blockers are avoided in severe bradycardia or high-grade AV block, decompensated heart failure, and together with verapamil or diltiazem, which can cause profound bradycardia and asystole.', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0024';
UPDATE questions SET options = '["Clarithromycin induces theophylline metabolism, causing withdrawal symptoms", "The hypokalaemia is unrelated to theophylline", "Calcium gluconate is the specific antidote", "Atropine should be given for the tachycardia", "Clarithromycin inhibits CYP3A4, raising theophylline levels; treatment is supportive with benzodiazepines, potassium replacement, a beta blocker for tachyarrhythmia in selected cases, multiple-dose charcoal and dialysis if severe"]', why = '## Theophylline: a narrow therapeutic index drug

```flow
Theophylline is a non-selective phosphodiesterase inhibitor and
adenosine receptor antagonist
   -> therapeutic range 10 to 20 mg/L; toxicity often above 25
   -> metabolised by CYP1A2 (and CYP3A4)
INHIBITORS raise the level:  ciprofloxacin, macrolides, cimetidine,
   fluvoxamine, allopurinol, oral contraceptives, verapamil,
   HEART FAILURE and LIVER DISEASE, viral infection, STOPPING SMOKING
INDUCERS lower it: smoking, rifampicin, phenytoin, carbamazepine, alcohol
```

| Toxic feature | Mechanism |
|---|---|
| Vomiting, agitation, tremor | adenosine antagonism and catecholamine release |
| Tachycardia, supraventricular and ventricular arrhythmia | beta stimulation |
| HYPOKALAEMIA (often profound), hypomagnesaemia, hypophosphataemia | catecholamine-driven intracellular shift |
| Hyperglycaemia, metabolic acidosis | - |
| SEIZURES | often difficult to control; a marker of severe toxicity |

| Treatment | Detail |
|---|---|
| Multiple-dose activated charcoal | theophylline is well adsorbed and recirculates |
| Benzodiazepines for seizures | phenytoin is ineffective |
| Potassium and magnesium replacement | the shift reverses, so replace cautiously and recheck |
| Beta blocker (short acting, e.g. esmolol) | for tachyarrhythmia with hypotension, under specialist supervision |
| Haemodialysis | severe toxicity, seizures, arrhythmia, very high level, or chronic toxicity in the elderly |

> **Key point:** Chronic toxicity in an older patient is more dangerous at a lower level than acute overdose in a young one, because the drug is already distributed into tissues; the level alone must not be used to judge severity.

## Which inhibitor matters most

Theophylline is cleared mainly by CYP1A2, so the strongest interactions come from CYP1A2 inhibitors: ciprofloxacin and fluvoxamine. Clarithromycin and erythromycin act on CYP3A4, the minor route; the rise is smaller but can still tip a patient at the top of the range into toxicity.

## Smoking cessation is a drug interaction

Stopping smoking removes CYP1A2 induction and raises theophylline (and clozapine and olanzapine) levels within days, which is a frequently missed cause of toxicity in hospital.', wrong = '{"0": "Clarithromycin inhibits rather than induces CYP3A4, and theophylline has no withdrawal syndrome of this kind.\n\n**Would be correct if** the added drug had been rifampicin or the patient had started smoking, both of which lower the level and risk loss of asthma control.", "1": "Hypokalaemia is a characteristic and often profound feature of theophylline toxicity, caused by catecholamine-driven intracellular potassium shift.\n\n**Would be correct if** the potassium had been low from an unrelated cause such as a diuretic, which would be an additional rather than the primary explanation.", "2": "There is no specific antidote; treatment is supportive with charcoal and, in severe cases, dialysis.\n\n**Would be correct if** the poisoning had been with a calcium channel blocker, where calcium is used.", "3": "Atropine would increase the heart rate further; the tachycardia is sympathetically driven and a short-acting beta blocker is used in selected cases.\n\n**Would be correct if** the patient had been bradycardic from organophosphate or beta blocker poisoning."}', updated_at = unixepoch() * 1000 WHERE id = 'PHA-0192';
UPDATE questions SET wrong = '{"0": "Malrotation can block the duodenum with Ladd''s bands, and some gas often passes further down.\n\n**Would be correct if** the DJ flexure lay on the **right** with risk of volvulus.", "1": "Failed neural crest migration causes **Hirschsprung disease**: delayed meconium and distension.\n\n**Would be correct if** the baby had **not passed meconium** and had a distended abdomen.", "3": "A persistent vitelline duct forms a **Meckel''s diverticulum** or umbilical fistula.\n\n**Would be correct if** **meconium leaked from the umbilicus**.", "4": "Failure of the dorsal and ventral buds to fuse gives **pancreas divisum**, which is usually silent or causes recurrent pancreatitis in adults; it does not block the duodenum. Annular pancreas, the other cause of a double bubble, comes from a split ventral bud wrapping round the duodenum, not from failed fusion.\n\n**Would be correct if** an adult with recurrent pancreatitis was found on MRCP to drain most of the pancreas through the minor papilla."}', updated_at = unixepoch() * 1000 WHERE id = 'ANA-0214';
UPDATE questions SET why = '**Fatty change (steatosis)** is the accumulation of **triglyceride** in parenchymal cells (liver most often, also heart and kidney). In alcohol: metabolism by alcohol and aldehyde dehydrogenases makes excess **NADH**. A high NADH/NAD+ ratio **blocks fatty acid oxidation**, pushes **glycerol-3-phosphate** synthesis and favours triglyceride formation. Alcohol also impairs **apoprotein** synthesis and lipoprotein export.

## Causes of fatty liver
| Mechanism | Example |
|---|---|
| More fatty acids delivered | Starvation, diabetes, obesity, steroids |
| Less oxidation, more synthesis | **Alcohol** (NADH ↑), **hypoxia** (oxidation needs oxygen) |
| Less apoprotein made, so less exported | **Kwashiorkor** (protein lack), **CCl4** (ribosomes detach) |

Fatty change is **reversible** if the cause stops. Stains for fat: **Oil red O, Sudan black** on frozen sections (routine processing dissolves fat, leaving clear spaces).

> Alcohol: NADH ↑ → fat made, not burned → steatosis (reversible).', updated_at = unixepoch() * 1000 WHERE id = 'PAT-0006';
UPDATE questions SET wrong = '{"0": "Factors V and VIII are not vitamin K-dependent; proline hydroxylation is a **vitamin C** reaction (collagen).\n\n**Would be correct if** the question asked about **scurvy** (vitamin C) and collagen hydroxylation.", "1": "Neither fibrinogen nor factor XIII is vitamin K-dependent. Fibrinogen is made in the liver; factor XIII cross-links fibrin to stabilise the clot.\n\n**Would be correct if** a newborn who had been given vitamin K bled from the umbilical stump with a normal PT, APTT and platelet count, the classic picture of factor XIII deficiency, which the routine clotting screen does not detect.", "2": "vWF is made by endothelium and megakaryocytes and is not vitamin K-dependent.\n\n**Would be correct if** the question asked about **von Willebrand disease** type 2A (loss of large multimers).", "3": "Antithrombin is not vitamin K-dependent; heparin enhances its activity.\n\n**Would be correct if** the question asked how **heparin** works."}', updated_at = unixepoch() * 1000 WHERE id = 'PHS-0205';
UPDATE questions SET stem = 'A 40-year-old man with known rheumatic mitral regurgitation has 3 weeks of fever, night sweats and weight loss. He has splinter haemorrhages and a new aortic regurgitant murmur. Three sets of blood cultures have been taken. He is stable, but the team decides to start empirical treatment rather than wait for the results. Which regimen is appropriate (native valve, community-acquired)?', options = '["IV amoxicillin with gentamicin", "Oral ciprofloxacin", "IV vancomycin plus rifampicin plus gentamicin as standard native valve cover", "No antibiotics until cultures are positive, even if he becomes unstable", "Oral doxycycline for 2 weeks"]', why = '## Infective endocarditis

```flow
MODIFIED DUKE criteria
   MAJOR: positive blood cultures (typical organism, 2 separate sets)
          + evidence of endocardial involvement (vegetation on ECHO,
          new regurgitation)
   MINOR: predisposition, fever over 38, vascular (emboli, Janeway),
          immunological (Osler, Roth, GN), atypical culture
   Definite: 2 major, or 1 major + 3 minor, or 5 minor
   => 3 SETS of blood cultures BEFORE antibiotics
   => TTE then TOE
   => empirical (native valve, stable): AMOXICILLIN + GENTAMICIN
      (+ flucloxacillin / vancomycin per local guidance and risk)
   => targeted: viridans strep -> benzylpenicillin 4 weeks;
      S. aureus -> flucloxacillin 4 to 6 weeks
   => SURGERY: heart failure, uncontrolled infection/abscess,
      large vegetations with emboli
```

| Organism | Context |
|---|---|
| S. aureus | Commonest overall, IVDU, acute |
| Viridans streptococci | Dental, subacute, damaged native valves |
| S. bovis/gallolyticus | Colorectal cancer: colonoscopy |
| Coagulase-negative staph | Prosthetic valves (early) |

In a stable patient with subacute features, antibiotics can reasonably be withheld until the cultures report, so that treatment is aimed at the organism. When empirical treatment is judged necessary, as here, the native valve regimen is IV amoxicillin with gentamicin; local guidance may add flucloxacillin or vancomycin where staphylococci are likely.

> Key point: after 3 sets of blood cultures, empirical native valve endocarditis treatment is IV amoxicillin with gentamicin; a stable subacute patient may instead wait for the culture result.', wrong = '{"1": "Oral ciprofloxacin is inadequate for endocarditis, which needs prolonged high-dose IV bactericidal therapy.\n\n**Would be correct if** he had a simple uncomplicated pyelonephritis with a sensitive Gram-negative organism.", "2": "Rifampicin-containing triple therapy is for PROSTHETIC valve endocarditis or suspected MRSA, not routine native valve cover.\n\n**Would be correct if** he had a prosthetic valve inserted within the last year (coagulase-negative staphylococci, MRSA risk).", "3": "Waiting is reasonable in a stable subacute patient, but not \"even if he becomes unstable\": a patient who deteriorates needs antibiotics at once, and here the team has already decided to treat.\n\n**Would be correct if** the option had said only \"wait 24 to 48 hours for the culture results while he stays stable\", the approach Davidson describes for subacute presentations.", "4": "Doxycycline treats Q fever or Bartonella endocarditis only in combination and for months, not empirically.\n\n**Would be correct if** culture-negative endocarditis were proven to be Q fever (doxycycline + hydroxychloroquine for 18 months)."}', updated_at = unixepoch() * 1000 WHERE id = 'MED-0248';
UPDATE questions SET stem = 'A 70-year-old woman has been largely in bed for ten days with a below-knee plaster cast for an ankle fracture treated without surgery. She suddenly becomes breathless and collapses. Her blood pressure is 76/48 mmHg despite a 500 mL fluid bolus, her heart rate is 128, and her JVP is raised. Bedside echocardiography shows a dilated, poorly moving right ventricle. She has no history of bleeding or stroke. What is the most appropriate treatment?', why = '## Risk-stratifying pulmonary embolism

```flow
Suspected PE -> HAEMODYNAMICALLY UNSTABLE? (SBP under 90 for 15 minutes, needing pressors, arrest)
   YES = HIGH-RISK (MASSIVE) PE
        -> bedside ECHO: RV dilatation supports the diagnosis if CT is unsafe
        -> unfractionated heparin bolus
        -> SYSTEMIC THROMBOLYSIS (alteplase 100 mg over 2 hours, or 50 mg bolus in arrest)
        -> contraindicated or failed -> surgical embolectomy or catheter-directed therapy
   NO -> CTPA to confirm -> anticoagulate (DOAC or LMWH)
        -> intermediate-high risk (RV strain + raised troponin): monitor, rescue thrombolysis if collapse
```

She has had no surgery, stroke or bleeding, so nothing bars thrombolysis. Had she had major surgery within the last 3 weeks, current guidance counts that as a contraindication, and surgical embolectomy or catheter-directed treatment would be preferred where available.

> Key point: PE with shock = thrombolyse. Stable PE = anticoagulate.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0023';
UPDATE questions SET stem = 'A 70-year-old woman with a urinary tract infection is confused, with temperature 38.9 °C, pulse 118, respiratory rate 26, BP 84/50 mmHg and lactate 4.6 mmol/L. Which set of actions should be started within the first hour?', why = '## Hour-1 sepsis bundle (Surviving Sepsis Campaign)

```flow
Suspected infection + organ dysfunction (SOFA/qSOFA, NEWS2 5+)
   1. Measure LACTATE (repeat if over 2)
   2. BLOOD CULTURES before antibiotics (do not delay them)
   3. Broad-spectrum IV ANTIBIOTICS within 1 hour
   4. 30 mL/kg IV CRYSTALLOID for hypotension or lactate 4 or more
   5. VASOPRESSOR (NORADRENALINE) if MAP under 65 during/after fluids
   + source control (drain abscess, relieve obstruction: obstructed
     infected kidney -> nephrostomy)
   SEPTIC SHOCK = vasopressors for MAP 65 + lactate over 2
   despite adequate fluid
```

The bundle asks for these to be started within the hour; the full 30 mL/kg may take longer to run in (the 2021 guideline allows the first 3 hours). The UK "Sepsis Six" is a close cousin: oxygen, blood cultures, IV antibiotics, lactate, IV fluids and urine output monitoring.

Hydrocortisone is added only for shock needing ongoing vasopressors.

> Key point: in sepsis, within an hour: lactate, blood cultures, IV antibiotics, 30 mL/kg crystalloid, and noradrenaline if hypotension persists.', updated_at = unixepoch() * 1000 WHERE id = 'MED-0150';
