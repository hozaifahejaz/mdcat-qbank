-- PGET Paper I and FCPS Part 1: Pharmacology, Anticancer and immunosuppressant drugs, 20 questions (PHA-0141 to PHA-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0141', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Alkylating agents', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient receiving high-dose cyclophosphamide develops frank haematuria. Which metabolite is responsible, and what prevents it?', '["Phosphoramide mustard, neutralised by leucovorin", "Acrolein, which is neutralised by mesna together with generous hydration", "Acrolein, which is neutralised by N-acetylcysteine given orally", "4-hydroxycyclophosphamide, prevented by allopurinol", "Chloroacetaldehyde, prevented by dexrazoxane"]', 1, 1, '## Haemorrhagic cystitis

```flow
Cyclophosphamide is a PRODRUG
   -> hepatic CYP activation
   -> phosphoramide mustard (the cytotoxic alkylating moiety)
   -> ACROLEIN (a urotoxic by-product)
      -> concentrated in the bladder
      -> haemorrhagic cystitis, and later bladder fibrosis and
         transitional cell carcinoma
   => MESNA (sodium 2-mercaptoethane sulphonate)
      -> a free sulphydryl group binds acrolein in the urine
      -> plus generous hydration and frequent voiding
```

| Organ-specific cytotoxic toxicity | Drug | Protective measure |
|---|---|---|
| Haemorrhagic cystitis | cyclophosphamide, ifosfamide | mesna, hydration |
| Cardiomyopathy (dose-cumulative) | doxorubicin, daunorubicin | dexrazoxane, echocardiographic monitoring, lifetime dose limit |
| Pulmonary fibrosis | bleomycin, busulfan | lifetime dose limit, avoid high inspired oxygen |
| Peripheral neuropathy | vincristine, cisplatin, taxanes | dose modification |
| Nephrotoxicity and ototoxicity | cisplatin | hydration, magnesium, amifostine |
| Mucositis and myelosuppression | methotrexate | folinic acid rescue |
| Haemolytic uraemic syndrome | mitomycin, gemcitabine | monitoring |
| Encephalopathy | ifosfamide (chloroacetaldehyde) | methylene blue has been used |

> **Key point:** Vincristine is fatal if given intrathecally and is always labelled "for intravenous use only"; it is also the vinca alkaloid most associated with peripheral neuropathy, while vinblastine causes more myelosuppression.

## Cyclophosphamide''s non-oncological uses

Severe lupus nephritis, ANCA-associated vasculitis and other life- or organ-threatening autoimmune disease, where fertility preservation must be discussed because of gonadal toxicity.', '{"0": "Phosphoramide mustard is the cytotoxic moiety that produces the therapeutic effect, not the urotoxic one, and leucovorin (folinic acid) rescues methotrexate, not cyclophosphamide.\n\n**Would be correct if** the drug had been high-dose methotrexate, where folinic acid rescue is standard.", "2": "Acrolein is correctly identified, but N-acetylcysteine is the antidote for paracetamol; mesna is the specific uroprotectant here.\n\n**Would be correct if** the poisoning had been with paracetamol, where N-acetylcysteine replenishes glutathione.", "3": "4-hydroxycyclophosphamide is an intermediate in activation, and allopurinol is used for tumour lysis prophylaxis, not for cystitis.\n\n**Would be correct if** the question had asked about preventing hyperuricaemia in tumour lysis syndrome.", "4": "Chloroacetaldehyde is the ifosfamide metabolite associated with ENCEPHALOPATHY, and dexrazoxane protects against anthracycline cardiotoxicity.\n\n**Would be correct if** the patient had become confused on ifosfamide, or had been receiving an anthracycline with cardiac risk."}'),
  ('PHA-0142', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Antimetabolites', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with colorectal cancer on 5-fluorouracil develops severe mucositis, diarrhoea and profound neutropenia after the first cycle. Which enzyme deficiency should be suspected?', '["Thiopurine methyltransferase deficiency", "Glucose 6 phosphate dehydrogenase deficiency", "Dihydropyrimidine dehydrogenase deficiency, which prevents breakdown of 5-fluorouracil", "N-acetyltransferase 2 slow acetylator status", "Pseudocholinesterase deficiency"]', 2, 2, '## Pharmacogenetics of fluoropyrimidines

```flow
5-fluorouracil (and capecitabine, its oral prodrug)
   -> about 80% is INACTIVATED by dihydropyrimidine dehydrogenase (DPD)
   -> DPD deficiency (DPYD variants, around 3 to 8% of people partly deficient)
      -> drug accumulates
      -> severe mucositis, diarrhoea, neutropenia, neurotoxicity
      -> can be fatal after a single cycle
   => DPYD genotyping before treatment is now standard in many centres
   => dose reduction or an alternative agent for partial deficiency
```

| Drug | Enzyme or gene | Consequence of deficiency |
|---|---|---|
| 5-fluorouracil, capecitabine | DPD (DPYD) | severe toxicity |
| Azathioprine, mercaptopurine | TPMT, NUDT15 | profound myelosuppression |
| Irinotecan | UGT1A1 | neutropenia and diarrhoea |
| Tamoxifen | CYP2D6 | reduced conversion to endoxifen, less benefit |
| Codeine | CYP2D6 | no analgesia (poor metabolisers) or toxicity (ultrarapid) |
| Abacavir | HLA-B*5701 | hypersensitivity |
| Carbamazepine | HLA-B*1502 | Stevens-Johnson syndrome |

> **Key point:** 5-fluorouracil inhibits thymidylate synthase, and folinic acid is given WITH it to enhance that inhibition, which is the opposite of its role with methotrexate, where it rescues normal cells. This reversal is a classic examination point.

## Capecitabine specifics

Capecitabine is converted to 5-fluorouracil preferentially within tumour tissue; it causes hand-foot syndrome, diarrhoea and coronary vasospasm, and it markedly potentiates warfarin.', '{"0": "Thiopurine methyltransferase deficiency causes severe myelosuppression with azathioprine, mercaptopurine and thioguanine, not with fluoropyrimidines.\n\n**Would be correct if** the patient had been started on azathioprine and had developed profound neutropenia.", "1": "G6PD deficiency causes oxidative haemolysis with primaquine, dapsone, nitrofurantoin and sulphonamides, presenting with anaemia and jaundice rather than mucositis.\n\n**Would be correct if** the patient had developed haemolysis after primaquine or dapsone.", "3": "Slow acetylator status affects isoniazid, hydralazine, procainamide and dapsone, causing neuropathy or drug-induced lupus.\n\n**Would be correct if** the patient had developed a peripheral neuropathy on isoniazid or lupus on hydralazine.", "4": "Pseudocholinesterase deficiency causes prolonged apnoea after suxamethonium and has nothing to do with fluoropyrimidine metabolism.\n\n**Would be correct if** the patient had failed to breathe for hours after a short anaesthetic."}'),
  ('PHA-0143', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Tumour lysis syndrome', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with bulky Burkitt lymphoma begins chemotherapy and develops a potassium of 6.4 mmol/L, phosphate of 2.8 mmol/L, calcium of 1.7 mmol/L, urate of 780 micromol/L and a rising creatinine. Which prophylactic drug is preferred in high-risk patients, and what must be checked first?', '["Allopurinol, which is more effective than rasburicase at lowering an established urate level", "Calcium supplementation, which should be given routinely for the low calcium", "Sodium bicarbonate to alkalinise the urine, which is now standard practice", "A thiazide diuretic to increase urine output", "Rasburicase, which converts urate to allantoin; G6PD status must be checked because it causes severe haemolysis and methaemoglobinaemia in deficiency"]', 0, 4, '## Tumour lysis syndrome

```flow
Rapid tumour cell lysis
   -> intracellular contents released
      POTASSIUM up    -> arrhythmia
      PHOSPHATE up    -> binds calcium -> CALCIUM DOWN -> tetany, seizures
                      -> calcium phosphate deposits in tubules -> AKI
      NUCLEIC ACIDS   -> purines -> URATE up -> urate crystal nephropathy -> AKI
```

| Prophylaxis and treatment | Note |
|---|---|
| Aggressive intravenous hydration | the single most important measure |
| Allopurinol | xanthine oxidase inhibitor: PREVENTS new urate formation but does not remove existing urate |
| Rasburicase | recombinant urate oxidase: DEGRADES existing urate rapidly; for high risk or established syndrome |
| Check G6PD before rasburicase | hydrogen peroxide is produced; severe haemolysis and methaemoglobinaemia in deficiency |
| Treat hyperkalaemia | the most immediately lethal abnormality |
| Phosphate binders | for hyperphosphataemia |
| Calcium | ONLY for symptomatic hypocalcaemia: giving it with a high phosphate promotes calcification |
| Dialysis | refractory electrolyte disturbance or renal failure |
| Urinary alkalinisation | no longer recommended: it promotes calcium phosphate and xanthine precipitation |

> **Key point:** Allopurinol blocks formation of new urate but cannot remove what is already there; rasburicase destroys existing urate. Allopurinol also causes xanthine accumulation, which can itself crystallise, and it demands a dose reduction of azathioprine or mercaptopurine if the patient is on either.

## Highest-risk tumours

Burkitt lymphoma, acute lymphoblastic leukaemia, high-grade lymphoma and any bulky disease with a high LDH or pre-existing renal impairment.', '{"0": "Allopurinol prevents new urate formation but cannot clear an already raised level; rasburicase is the agent that degrades existing urate.\n\n**Would be correct if** the question had asked about low-risk prophylaxis before treatment, where allopurinol is appropriate.", "1": "Routine calcium replacement with a high phosphate promotes calcium phosphate deposition in tissues and kidneys; calcium is given only for symptomatic hypocalcaemia.\n\n**Would be correct if** the patient had been tetanic or fitting from hypocalcaemia.", "2": "Urinary alkalinisation is no longer recommended because it promotes calcium phosphate and xanthine precipitation; hydration alone is preferred.\n\n**Would be correct if** the poisoning had been salicylate overdose, where urinary alkalinisation is genuinely useful.", "3": "Thiazides reduce urate excretion and can precipitate urate nephropathy; volume expansion with saline, not diuresis, is the aim.\n\n**Would be correct if** the question had asked which diuretic class raises urate and should be avoided."}'),
  ('PHA-0144', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Targeted therapy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with HER2-positive breast cancer is to receive trastuzumab. Which monitoring is required, and why?', '["Pulmonary function testing, because it causes irreversible fibrosis", "Audiometry, because it is ototoxic", "Serial echocardiography or cardiac MRI, because trastuzumab causes a cardiomyopathy that is usually reversible on stopping", "Renal function alone, since the drug is renally cleared", "No monitoring, because monoclonal antibodies have no organ toxicity"]', 2, 2, '## Targeted agents and their signature toxicities

```flow
Trastuzumab blocks the HER2 (ERBB2) receptor
   -> HER2 is also expressed on cardiac myocytes
   -> impaired cardiomyocyte survival signalling
   -> reduction in ejection fraction, heart failure
   -> usually REVERSIBLE on stopping (unlike anthracycline damage)
   => baseline ejection fraction, then every 3 months during treatment
   => risk multiplied by prior or concurrent anthracycline: avoid concurrent use
```

| Targeted agent | Target | Signature toxicity |
|---|---|---|
| Trastuzumab | HER2 | cardiomyopathy (reversible) |
| Bevacizumab | VEGF | hypertension, proteinuria, bleeding, impaired wound healing, GI perforation |
| Imatinib | BCR-ABL, KIT | oedema, cytopenias, nausea; transformed CML outcomes |
| Erlotinib, gefitinib, osimertinib | EGFR | acneiform rash (correlates with response), diarrhoea, pneumonitis |
| Rituximab | CD20 | infusion reactions, hepatitis B reactivation, late neutropenia |
| Checkpoint inhibitors (pembrolizumab, nivolumab, ipilimumab) | PD-1, PD-L1, CTLA-4 | IMMUNE-RELATED adverse events: colitis, hepatitis, thyroiditis, hypophysitis, pneumonitis, myocarditis |
| Anthracyclines (for contrast) | topoisomerase II, free radicals | cardiomyopathy, cumulative and IRREVERSIBLE |

> **Key point:** Immune checkpoint inhibitor toxicities are autoimmune rather than cytotoxic: they can affect any organ, appear weeks to months after treatment, and are managed with corticosteroids and other immunosuppression rather than by dose reduction.

## Hepatitis B and rituximab

Any B-cell depleting therapy requires hepatitis B screening, because reactivation can be fulminant; antiviral prophylaxis is given to those with evidence of past infection.', '{"0": "Pulmonary fibrosis is the hallmark of bleomycin and busulfan, not trastuzumab.\n\n**Would be correct if** the drug had been bleomycin, where a lifetime cumulative dose limit and avoidance of high inspired oxygen apply.", "1": "Ototoxicity is associated with cisplatin, aminoglycosides and loop diuretics.\n\n**Would be correct if** the drug had been cisplatin, where audiometry is monitored.", "3": "Trastuzumab is a monoclonal antibody cleared by reticuloendothelial degradation, not renally, and renal monitoring is not the key requirement.\n\n**Would be correct if** the drug had been cisplatin or methotrexate, both of which demand renal monitoring.", "4": "Monoclonal antibodies have substantial and sometimes fatal organ toxicity, as this very example shows.\n\n**Would be correct if** no relevant target were expressed on healthy tissue, which is rarely the case."}'),
  ('PHA-0145', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Immunosuppression and infection risk', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on high-dose prednisolone with cyclophosphamide for ANCA-associated vasculitis develops progressive breathlessness with a dry cough and marked desaturation on exertion, with a near-normal chest examination. Which prophylaxis should have been given?', '["Fluconazole, to prevent oesophageal candidiasis", "Co-trimoxazole, to prevent Pneumocystis jirovecii pneumonia", "Aciclovir, to prevent herpes simplex pneumonitis", "Isoniazid, to prevent pneumococcal pneumonia", "Azithromycin, to prevent atypical pneumonia"]', 1, 1, '## Prophylaxis in iatrogenic immunosuppression

```flow
High-dose corticosteroid (about 20 mg prednisolone daily for 4 weeks or more)
 + a cytotoxic or other T-cell suppressing agent
   -> impaired cell-mediated immunity
   -> PNEUMOCYSTIS JIROVECII pneumonia
      -> subacute breathlessness, dry cough, EXERTIONAL DESATURATION
      -> chest examination often normal; bilateral perihilar infiltrates
      -> raised LDH; diagnosis on induced sputum or lavage PCR
   => prophylaxis: co-trimoxazole 480 mg daily or 960 mg three times weekly
   => treatment: high-dose co-trimoxazole 21 days, plus prednisolone
      if the arterial oxygen is low
```

| Who needs Pneumocystis prophylaxis | - |
|---|---|
| HIV with CD4 below 200 |
| Prolonged high-dose corticosteroid, especially with another immunosuppressant |
| Cyclophosphamide or rituximab regimens for vasculitis or connective tissue disease |
| Certain transplant and haematological regimens |

| Other prophylaxis to consider | Indication |
|---|---|
| Latent TB screening and treatment | TNF inhibitors, high-dose steroid, transplantation |
| Hepatitis B screening and antiviral cover | rituximab, TNF inhibitors |
| Strongyloides screening | before steroids in those from endemic areas (hyperinfection risk) |
| Bone protection, gastroprotection, vaccination | all long-term steroid patients |

> **Key point:** Exertional desaturation with a dry cough and a near-normal examination in an immunosuppressed patient should prompt immediate consideration of Pneumocystis pneumonia; waiting for classic signs costs lives, and co-trimoxazole prophylaxis prevents it.

## Steroids in Pneumocystis

Adjunctive corticosteroids improve survival in moderate to severe disease (arterial oxygen below about 9.3 kPa), because treatment itself provokes an inflammatory response as the organisms die.', '{"0": "Fluconazole prophylaxis prevents mucosal candidiasis, which presents with oral or oesophageal symptoms rather than progressive breathlessness.\n\n**Would be correct if** the patient had had odynophagia with oral thrush.", "2": "Aciclovir prophylaxis prevents herpes simplex and varicella reactivation, which presents with mucocutaneous lesions rather than this respiratory picture.\n\n**Would be correct if** the patient had developed a dermatomal vesicular rash or severe mucosal ulceration.", "3": "Isoniazid prophylaxis treats latent tuberculosis, not pneumococcal disease, and the presentation here is not tuberculous.\n\n**Would be correct if** the patient had had a positive interferon gamma release assay before starting immunosuppression.", "4": "Azithromycin prophylaxis is used in bronchiectasis and for Mycobacterium avium complex in advanced HIV, not for this situation.\n\n**Would be correct if** the patient had had frequent bronchiectasis exacerbations."}'),
  ('PHA-0146', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Cell cycle specificity', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which statement correctly contrasts cell cycle specific and cell cycle non-specific cytotoxic drugs, and what does this imply for dosing?', '["Cell cycle specific agents kill in any phase, so a single large dose is best", "Both groups kill only in mitosis, so timing of the dose is irrelevant", "Non-specific agents work only in S phase, which is why infusions are used", "Cell cycle specific agents kill only dividing cells, so prolonged or repeated exposure is needed; non-specific agents kill in any phase, so their effect is more dose dependent", "Cell cycle specificity has no effect on scheduling, only on the adverse effect profile"]', 3, 3, '## Why schedule matters

```flow
CELL CYCLE SPECIFIC (phase specific)
   -> kill only cells passing through a particular phase
   -> S phase: antimetabolites (methotrexate, 5-FU, cytarabine, gemcitabine)
   -> M phase: vinca alkaloids, taxanes
   -> a single bolus reaches only the small fraction in that phase
   => PROLONGED INFUSION or repeated dosing recruits more cells
   => effect plateaus with dose but increases with exposure time

CELL CYCLE NON-SPECIFIC
   -> alkylating agents, platinum compounds, anthracyclines, bleomycin
   -> damage DNA whatever the phase
   => effect is DOSE dependent (log-kill)
   => high-dose intermittent schedules make sense, with marrow recovery between
```

| Principle | Reason |
|---|---|
| Combination therapy | different mechanisms, non-overlapping toxicities, prevents resistance |
| Cyclical dosing with recovery intervals | allows normal marrow and mucosa to recover |
| Toxicity targets rapidly dividing normal tissue | marrow, gut mucosa, hair follicles, gonads |
| Log-kill hypothesis | each cycle kills a constant FRACTION, not a constant number, of cells |

> **Key point:** Because cytotoxics kill a constant fraction rather than a fixed number of cells, several cycles are always needed, and combination regimens with non-overlapping toxicities allow each drug to be given at full dose.

## Why the hair and the gut suffer

Normal tissues with the highest proliferative rate are affected most, which is why alopecia, mucositis and myelosuppression are the predictable shared toxicities of cytotoxic chemotherapy, with the nadir of the blood count typically 7 to 14 days after treatment.', '{"0": "This reverses the definition: it is the non-specific agents that kill in any phase, and a single large dose suits them rather than the phase-specific group.\n\n**Would be correct if** the terms had been swapped.", "1": "Only the M-phase agents act in mitosis; the S-phase antimetabolites and the non-specific agents act elsewhere, and scheduling is central to their effectiveness.\n\n**Would be correct if** every cytotoxic had been a mitotic inhibitor, which is not the case.", "2": "Non-specific agents act in any phase, including quiescent cells; the S-phase agents are the antimetabolites.\n\n**Would be correct if** the drug named had been cytarabine or 5-fluorouracil, which are indeed S-phase specific and given by infusion.", "4": "Specificity determines schedule directly: it is the reason some drugs are infused over days and others given as a single bolus every three weeks.\n\n**Would be correct if** pharmacodynamics had no bearing on dosing, which is not true of any drug class."}'),
  ('PHA-0147', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Platinum compounds', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient receiving cisplatin for a germ cell tumour has a creatinine rise and a magnesium of 0.4 mmol/L. Which measures reduce this toxicity, and how does carboplatin differ?', '["Fluid restriction to concentrate the drug at the tumour; carboplatin is more nephrotoxic", "Loop diuretics as the main protective measure; carboplatin is identical in toxicity", "Vigorous pre- and post-hydration with magnesium and potassium replacement; carboplatin is far less nephrotoxic and emetogenic but more myelosuppressive", "Alkalinisation of the urine; carboplatin causes more ototoxicity", "No measures are available; carboplatin is never an alternative"]', 2, 2, '## Cisplatin toxicity and its management

```flow
Cisplatin accumulates in proximal tubular cells
   -> tubular injury
   -> acute kidney injury
   -> MAGNESIUM and potassium wasting (hypomagnesaemia is almost universal)
   -> chronic reduction in GFR
=> prevention:
   vigorous saline hydration before and after each dose
   magnesium and potassium supplementation
   avoid concurrent aminoglycosides, NSAIDs, contrast
   monitor creatinine, magnesium, potassium before each cycle
   amifostine in selected cases
```

| Toxicity | Cisplatin | Carboplatin |
|---|---|---|
| Nephrotoxicity | marked | minimal |
| Emesis | severe (one of the most emetogenic drugs) | moderate |
| Ototoxicity | marked, irreversible, high-frequency first | mild |
| Peripheral neuropathy | marked | mild |
| Myelosuppression | moderate | MARKED, especially thrombocytopenia (dose by renal function) |
| Hypomagnesaemia | marked | less |

| Oxaliplatin | Distinctive feature |
|---|---|
| Acute cold-induced dysaesthesia and chronic sensory neuropathy | avoid cold drinks; the dominant dose-limiting toxicity |

> **Key point:** Platinum agents cross-link DNA like alkylating agents and are cell cycle non-specific. The choice between cisplatin and carboplatin is a trade-off: cisplatin is more effective in germ cell tumours but far more nephrotoxic, ototoxic and emetogenic, while carboplatin spares those organs at the cost of marrow suppression.

## Preventing cisplatin emesis

Triple antiemetic prophylaxis with a 5HT3 antagonist, dexamethasone and an NK1 antagonist, with olanzapine added for the highest risk.', '{"0": "Fluid restriction concentrates the drug in the tubules and worsens nephrotoxicity, and carboplatin is markedly less nephrotoxic, not more.\n\n**Would be correct if** the aim had been to describe what causes the toxicity rather than what prevents it.", "1": "Loop diuretics add ototoxicity and volume depletion; saline hydration, not diuresis, is the protective measure, and the two platinums differ substantially in toxicity.\n\n**Would be correct if** the patient had become fluid overloaded during hydration, where cautious diuresis may be needed.", "3": "Urinary alkalinisation is not used for cisplatin, and carboplatin causes less, not more, ototoxicity.\n\n**Would be correct if** the question had concerned methotrexate or salicylate, where alkalinisation is genuinely used.", "4": "Effective protective measures exist, and carboplatin is a widely used alternative in many tumour types where its efficacy is comparable.\n\n**Would be correct if** the tumour had been one where cisplatin is clearly superior and substitution would compromise cure, such as germ cell tumour, which is a reason to persist with cisplatin plus protection rather than to say nothing can be done."}'),
  ('PHA-0148', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Hormonal anticancer therapy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A postmenopausal woman with oestrogen receptor positive breast cancer is treated with an aromatase inhibitor rather than tamoxifen. Which difference in adverse effects explains the choice, and why does it not work in premenopausal women?', '["Aromatase inhibitors cause more endometrial cancer than tamoxifen", "Aromatase inhibitors improve bone density, which is why they are preferred", "Tamoxifen is ineffective in postmenopausal women", "Aromatase inhibitors avoid the endometrial cancer and thromboembolic risk of tamoxifen but cause arthralgia and osteoporosis; they do not work premenopausally because ovarian oestrogen synthesis is not aromatase dependent in the same way and the ovary escapes suppression", "Aromatase inhibitors work only in premenopausal women"]', 3, 3, '## Where the oestrogen comes from

```flow
PREmenopausal: the OVARY makes oestrogen directly under gonadotrophin drive
   -> blocking peripheral aromatase lowers oestrogen a little
   -> the hypothalamic-pituitary axis responds by raising FSH/LH
   -> the ovary simply makes more
   => aromatase inhibitors alone DO NOT WORK
   => tamoxifen, or ovarian suppression PLUS an aromatase inhibitor

POSTmenopausal: ovaries are quiescent
   -> all oestrogen comes from peripheral AROMATISATION of adrenal androgens
      in fat, muscle and liver
   => aromatase inhibitors (anastrozole, letrozole, exemestane) are highly effective
```

| Drug | Mechanism | Adverse effects |
|---|---|---|
| Tamoxifen | selective oestrogen receptor modulator: ANTAGONIST in breast, AGONIST in endometrium and bone | hot flushes, VENOUS THROMBOEMBOLISM, ENDOMETRIAL CANCER, cataract; PROTECTS bone in postmenopausal women |
| Aromatase inhibitors | block peripheral oestrogen synthesis | arthralgia and myalgia, OSTEOPOROSIS and fracture, hot flushes, dyslipidaemia; no endometrial or thrombotic risk |
| Raloxifene | SERM; antagonist in breast and endometrium | used for osteoporosis; still raises VTE risk |

> **Key point:** Tamoxifen''s tissue-selective agonism explains both its benefits and its harms: it protects bone but stimulates the endometrium, so any postmenopausal bleeding on tamoxifen needs investigation. Aromatase inhibitors have the opposite bone profile, so bone density is monitored and bone protection often given.

## Tamoxifen and CYP2D6

Tamoxifen is a prodrug activated to endoxifen by CYP2D6, so strong CYP2D6 inhibitors such as paroxetine and fluoxetine reduce its benefit; venlafaxine or citalopram are preferred for hot flushes in these patients.', '{"0": "Tamoxifen, not the aromatase inhibitors, carries the endometrial cancer risk, through its oestrogen agonist effect on the endometrium.\n\n**Would be correct if** the agents had been reversed.", "1": "Aromatase inhibitors reduce bone density and increase fracture risk; tamoxifen is the one that protects bone in postmenopausal women.\n\n**Would be correct if** the drug had been tamoxifen or raloxifene, both of which preserve bone.", "2": "Tamoxifen is effective in postmenopausal women and was the standard for years; aromatase inhibitors are modestly superior but tamoxifen remains an option.\n\n**Would be correct if** the question had asked which drug is used when an aromatase inhibitor is not tolerated.", "4": "The reverse is true: aromatase inhibitors are ineffective as monotherapy before the menopause because the ovary escapes suppression.\n\n**Would be correct if** the patient had had ovarian suppression with a GnRH agonist alongside, which does allow an aromatase inhibitor to be used premenopausally."}'),
  ('PHA-0149', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Antiemetic and supportive care', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on chemotherapy has a temperature of 38.5 degrees and a neutrophil count of 0.4 x 10^9/L. What is the correct immediate action?', '["Wait for blood culture results before giving antibiotics, to avoid unnecessary treatment", "Take cultures and give broad-spectrum intravenous antibiotics within an hour, without waiting for results", "Give oral antibiotics and review in 24 hours", "Give granulocyte colony stimulating factor alone, since the problem is the low count", "Give paracetamol and observe, since the temperature is only mildly raised"]', 1, 1, '## Neutropenic sepsis is an emergency

```flow
Neutrophils below 0.5 (or below 1.0 and falling)
 + temperature 38.0 or above, or any sign of sepsis
   = NEUTROPENIC SEPSIS
   -> may have NO localising signs: no pus, minimal inflammation
   -> can deteriorate within hours
   => cultures (blood from each lumen of any line, plus peripheral), then
      broad-spectrum IV antibiotics WITHIN ONE HOUR
   => piperacillin-tazobactam or meropenem, per local policy
   => add vancomycin or teicoplanin if a line infection is suspected
   => do NOT delay for results, imaging or a neutrophil count
```

| Supportive measure | Note |
|---|---|
| Fluids and sepsis-six style resuscitation | - |
| Antifungal cover | if fever persists beyond 4 to 6 days |
| G-CSF | shortens neutropenia; used for prophylaxis in high-risk regimens, not as treatment instead of antibiotics |
| Source review at 48 h | de-escalate or switch guided by cultures |
| Risk scoring (MASCC) | identifies low-risk patients who may complete oral treatment at home |

> **Key point:** The absence of localising signs is characteristic rather than reassuring, because neutrophils are needed to produce the usual signs of infection. The "door to antibiotic" time of one hour is the single most important determinant of survival.

## Preventing it

Prophylactic G-CSF for regimens with a high expected risk, antimicrobial prophylaxis in selected patients, patient education to measure temperature and seek help immediately, and an alert card so that the emergency department recognises the diagnosis at once.', '{"0": "Waiting for culture results takes 24 to 48 hours, during which an untreated neutropenic patient may die; antibiotics are given empirically immediately after cultures are taken.\n\n**Would be correct if** the patient had been afebrile and well with an incidental mild neutropenia, where observation is reasonable.", "2": "Oral antibiotics with review the next day is inadequate for a febrile patient with a neutrophil count of 0.4; oral treatment is reserved for carefully risk-stratified low-risk patients after assessment.\n\n**Would be correct if** the patient had been formally scored as low risk, clinically well, with good support and rapid access to care.", "3": "G-CSF shortens the duration of neutropenia but does not treat the infection; antibiotics cannot be omitted.\n\n**Would be correct if** the question had asked how to reduce the duration of neutropenia or prevent future episodes.", "4": "A temperature of 38.5 with a neutrophil count of 0.4 defines neutropenic sepsis; observation alone is dangerous.\n\n**Would be correct if** the patient had had a normal neutrophil count with a simple viral illness."}'),
  ('PHA-0150', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Immunosuppressants in transplantation', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A renal transplant recipient on tacrolimus, mycophenolate and prednisolone is started on diltiazem for hypertension and develops tremor, headache and a creatinine rise. What has happened?', '["Diltiazem induces CYP3A4, lowering tacrolimus levels and causing rejection", "Diltiazem displaces mycophenolate from albumin", "Diltiazem is directly nephrotoxic and causes tubular necrosis", "The symptoms are from prednisolone withdrawal", "Diltiazem inhibits CYP3A4, raising tacrolimus levels into the toxic range"]', 0, 4, '## A critical transplant interaction

```flow
Tacrolimus (and ciclosporin and sirolimus) are CYP3A4 substrates
 and P-glycoprotein substrates
   INHIBITORS raise the level -> nephrotoxicity, tremor, neurotoxicity, diabetes
      diltiazem, verapamil, azoles, macrolides, ritonavir, GRAPEFRUIT JUICE
   INDUCERS lower the level -> REJECTION
      rifampicin, carbamazepine, phenytoin, St John''s wort
=> any new drug in a transplant patient demands a level check within days
```

| Calcineurin inhibitor toxicity | Tacrolimus | Ciclosporin |
|---|---|---|
| Nephrotoxicity | yes | yes |
| Tremor and neurotoxicity | more | less |
| Diabetes | more | less |
| Hypertension and dyslipidaemia | less | more |
| Gum hypertrophy and hirsutism | no | YES |
| Alopecia | YES | no |
| Hyperkalaemia, hypomagnesaemia | both | both |

| Other transplant drug | Note |
|---|---|
| Mycophenolate | diarrhoea, leucopenia; TERATOGENIC, strict contraception; absorption reduced by antacids and by ciclosporin |
| Azathioprine | TPMT, severe interaction with allopurinol |
| Sirolimus and everolimus | mouth ulcers, impaired wound healing, pneumonitis, proteinuria, dyslipidaemia |
| Basiliximab | IL-2 receptor antibody, induction agent |

> **Key point:** Diltiazem and verapamil are sometimes used deliberately in transplantation as tacrolimus-sparing agents, allowing a lower dose of the expensive drug, but only with level monitoring. Grapefruit juice has the same effect and must be avoided entirely.

## Long-term risks after transplantation

Infection (CMV, BK virus, Pneumocystis), malignancy (skin cancer, post-transplant lymphoproliferative disease driven by EBV), cardiovascular disease, and chronic allograft nephropathy from cumulative calcineurin inhibitor exposure.', '{"0": "Diltiazem is an inhibitor, not an inducer, of CYP3A4; induction would cause rejection from low levels rather than this toxicity picture.\n\n**Would be correct if** the drug had been rifampicin, carbamazepine or St John''s wort, where the creatinine rise would reflect rejection rather than toxicity.", "1": "Mycophenolate protein displacement is not the mechanism here, and it would not produce tremor or a tacrolimus toxicity picture.\n\n**Would be correct if** the question had asked why mycophenolate''s free fraction rises in hypoalbuminaemia or renal impairment.", "2": "Diltiazem is not directly nephrotoxic; the renal injury here is caused by the raised tacrolimus level, which constricts the afferent arteriole.\n\n**Would be correct if** the added drug had been an aminoglycoside or an NSAID.", "3": "Prednisolone has not been withdrawn, and steroid withdrawal would cause hypotension, hyponatraemia and hyperkalaemia rather than tremor with a tacrolimus toxicity picture.\n\n**Would be correct if** the steroid had been stopped abruptly after prolonged use."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0151', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Methotrexate in oncology', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient receives high-dose methotrexate for lymphoma. Which supportive measures are required, and which drug must be withheld?', '["Fluid restriction and urinary acidification, with folic acid rescue", "No rescue is needed if the dose is given once only", "Urinary alkalinisation with intravenous fluids, folinic acid rescue and methotrexate level monitoring; NSAIDs must be withheld because they reduce renal excretion", "Allopurinol must be given with it to prevent crystal nephropathy", "Probenecid must be given to speed excretion"]', 2, 2, '## High-dose methotrexate support

```flow
Methotrexate is renally excreted and is poorly soluble at ACID pH
   -> precipitates in the tubules -> acute kidney injury
   -> renal failure then prevents its own excretion -> severe systemic toxicity
=> ALKALINISE the urine (sodium bicarbonate, target urine pH above 7)
=> generous intravenous HYDRATION
=> MEASURE LEVELS and continue folinic acid until the level is safe
=> FOLINIC ACID (leucovorin) rescue, starting about 24 h after the dose
   -> bypasses the blocked dihydrofolate reductase step
   -> rescues normal cells, which take it up better than tumour cells
=> glucarpidase for severe delayed clearance with renal failure
```

| Drug to withhold | Mechanism |
|---|---|
| NSAIDs | reduce renal perfusion and compete for tubular secretion |
| Penicillins | compete for tubular secretion |
| Probenecid | blocks tubular secretion |
| Proton pump inhibitors | delay clearance |
| Co-trimoxazole and trimethoprim | additive antifolate effect |
| Any nephrotoxin | impairs excretion |

| Methotrexate toxicity | Note |
|---|---|
| Mucositis, myelosuppression | earliest signs |
| Nephrotoxicity | crystal precipitation |
| Hepatotoxicity and fibrosis | cumulative, with chronic low-dose use |
| Pneumonitis | idiosyncratic |
| Neurotoxicity | with intrathecal or high-dose use |

> **Key point:** Folinic acid (leucovorin), not folic acid, is the rescue agent, because it is already reduced and so bypasses dihydrofolate reductase. Confusing the two is a dangerous and frequently examined error.

## Contrast with low-dose weekly use

In rheumatoid arthritis the weekly dose needs only folic acid supplementation, no alkalinisation and no level monitoring, but the same drug interactions apply and a dosing error (daily instead of weekly) can be fatal.', '{"0": "Urinary acidification promotes methotrexate precipitation, and folic acid cannot rescue cells because it still requires dihydrofolate reductase, which the drug has blocked.\n\n**Would be correct if** the drug had been one cleared better in acid urine, which methotrexate is not.", "1": "Rescue is essential after any high dose; without it, prolonged inhibition of DNA synthesis causes fatal mucositis and marrow failure.\n\n**Would be correct if** the dose had been the low weekly dose used in rheumatology, where folic acid supplementation alone suffices.", "3": "Allopurinol is for tumour lysis prophylaxis and does nothing for methotrexate crystals; it also interacts dangerously with azathioprine.\n\n**Would be correct if** the patient had been at high risk of tumour lysis syndrome.", "4": "Probenecid blocks tubular secretion and would markedly raise methotrexate levels and toxicity; it must be avoided.\n\n**Would be correct if** the drug had been cidofovir, where probenecid is co-administered to protect the kidney, or penicillin, where it was once used to prolong levels deliberately."}'),
  ('PHA-0152', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Drugs and fertility', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 24-year-old man is to start chemotherapy for Hodgkin lymphoma. Which discussion must take place before treatment, and which agents are most implicated?', '["No discussion is needed because fertility always recovers fully", "Fertility preservation is only relevant to women", "Sperm banking should be arranged after the first cycle, once the diagnosis is confirmed", "Fertility preservation by sperm banking before treatment, because alkylating agents such as cyclophosphamide and procarbazine cause lasting gonadal damage", "Gonadal damage is caused mainly by antimetabolites rather than alkylating agents"]', 3, 3, '## Gonadal toxicity

```flow
Germ cells divide rapidly and are highly vulnerable
   ALKYLATING AGENTS are the worst offenders
      cyclophosphamide, procarbazine, chlorambucil, busulfan, melphalan
      -> dose-dependent, often PERMANENT azoospermia or premature ovarian failure
   Radiotherapy to the pelvis or testes adds to the risk
   Antimetabolites and vinca alkaloids are less gonadotoxic
=> DISCUSS AND ARRANGE PRESERVATION BEFORE THE FIRST DOSE
      men: sperm cryopreservation (quick and straightforward)
      women: oocyte or embryo cryopreservation, ovarian tissue, GnRH agonist
             (less certain), ovarian transposition before radiotherapy
```

| Point | Detail |
|---|---|
| Timing | before any cytotoxic exposure; even one cycle reduces sperm quality and introduces mutagenic risk |
| Contraception | needed during and for months after treatment because of teratogenicity |
| Regimen choice | ABVD for Hodgkin lymphoma is far less gonadotoxic than older alkylating regimens such as MOPP |
| Children | pubertal status affects risk and options; specialist input needed |

> **Key point:** Fertility preservation is a before-treatment conversation for every patient of reproductive age, and it applies equally to men and women. It is one of the commonest sources of later complaint when omitted, and it takes only a short delay to arrange sperm banking.

## Other long-term effects to counsel about

Secondary malignancy (alkylating agents cause myelodysplasia and acute myeloid leukaemia; etoposide causes AML; radiotherapy raises solid tumour risk), cardiac and pulmonary late effects, and hypothyroidism after neck irradiation.', '{"0": "Recovery is variable and often incomplete, and permanent infertility is common after alkylating regimens.\n\n**Would be correct if** the regimen had been one with minimal gonadal toxicity, and even then the discussion is still held.", "1": "Men are at least as affected, and sperm banking is the simplest and most effective preservation method available.\n\n**Would be correct if** the question had asked which preservation methods are more complex and time consuming, where the female options are.", "2": "Even a single cycle damages sperm quality and raises concerns about genetic damage, so banking is arranged before treatment starts.\n\n**Would be correct if** treatment had been so urgent that no delay was possible, where the discussion still takes place and options are explained.", "4": "Alkylating agents are the principal cause of gonadal damage; antimetabolites are comparatively sparing.\n\n**Would be correct if** the question had asked which class causes less gonadal toxicity."}'),
  ('PHA-0153', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Corticosteroids in malignancy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with known lung cancer develops back pain with leg weakness and urinary retention. Which drug is given immediately while imaging is arranged?', '["High-dose dexamethasone, to reduce peritumoural oedema in suspected malignant spinal cord compression", "Oral morphine alone, since the problem is pain", "Intravenous furosemide to reduce cord oedema", "A bisphosphonate, to treat the bone metastasis", "Prophylactic antibiotics, since urinary retention indicates infection"]', 0, 0, '## Malignant spinal cord compression

```flow
Vertebral metastasis -> epidural extension -> cord compression
   -> back pain (often the earliest symptom, worse lying flat or on coughing)
   -> leg weakness, sensory level, bladder and bowel dysfunction (LATE)
   => an ONCOLOGICAL EMERGENCY: neurological recovery depends on speed
   => DEXAMETHASONE 16 mg immediately (with gastroprotection and glucose monitoring)
   => URGENT whole-spine MRI within 24 h
   => then radiotherapy, or surgical decompression if there is instability,
      a single level, an unknown primary needing tissue, or progression on radiotherapy
   => the best predictor of walking afterwards is the ability to walk at presentation
```

| Other oncological emergencies | Immediate drug |
|---|---|
| Neutropenic sepsis | broad-spectrum antibiotics within 1 h |
| Hypercalcaemia of malignancy | saline, then a bisphosphonate |
| Superior vena cava obstruction | dexamethasone, then stent or radiotherapy |
| Raised intracranial pressure from brain metastases | dexamethasone |
| Tumour lysis syndrome | hydration, rasburicase |
| Febrile patient with an indwelling line | antibiotics including Gram-positive cover |

> **Key point:** Dexamethasone is chosen because it is highly potent, long acting and has no mineralocorticoid effect, so it reduces peritumoural oedema without causing fluid retention. The same reasoning applies to brain metastases and superior vena cava obstruction.

## Why speed matters

Once a patient has lost the ability to walk, the chance of regaining it falls sharply, so treatment is not delayed for imaging or for a tissue diagnosis.', '{"1": "Analgesia is necessary but does not address the compression; delay in giving dexamethasone and arranging imaging risks permanent paraplegia.\n\n**Would be correct if** the patient had had bone pain with no neurological signs and normal imaging.", "2": "Furosemide does not reduce peritumoural oedema and causes volume depletion; corticosteroids are the appropriate agent.\n\n**Would be correct if** the problem had been pulmonary oedema from fluid overload.", "3": "Bisphosphonates reduce skeletal events and treat hypercalcaemia over days to weeks; they do nothing for an acute cord compression.\n\n**Would be correct if** the patient had had hypercalcaemia or needed long-term reduction of skeletal events.", "4": "Urinary retention here is a neurological sign of cord compression, not evidence of infection.\n\n**Would be correct if** the patient had had fever, dysuria and a positive urine culture."}'),
  ('PHA-0154', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Biologic and small molecule immunosuppression', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with rheumatoid arthritis on a JAK inhibitor is reviewed. Which risks are specific to this class and need discussion?', '["Only infusion reactions, since the drug is given intravenously", "Retinal toxicity requiring annual eye screening", "Irreversible pulmonary fibrosis as the dominant risk", "No risks beyond those of methotrexate", "Herpes zoster reactivation, venous thromboembolism, major cardiovascular events and malignancy, with lipid rises and cytopenias on monitoring"]', 0, 4, '## JAK inhibitors

```flow
Tofacitinib, baricitinib, upadacitinib
   -> inhibit Janus kinases
   -> block signalling of many cytokines at once (interferons, IL-6, IL-2 family)
   -> oral, rapid onset, no antibodies against them
   -> but broad cytokine blockade brings broad risk:
      HERPES ZOSTER reactivation (notably higher than with biologics)
      VENOUS THROMBOEMBOLISM and pulmonary embolism
      MAJOR CARDIOVASCULAR EVENTS (in older patients with risk factors)
      MALIGNANCY, including lymphoma and non-melanoma skin cancer
      serious infection, including tuberculosis reactivation
```

| Monitoring | Frequency |
|---|---|
| Full blood count (neutropenia, lymphopenia, anaemia) | regularly |
| Liver function | regularly |
| Lipids (rise within weeks) | at 8 to 12 weeks, then periodically |
| Creatine kinase | may rise |
| Latent TB, hepatitis B and C screening | before starting |
| Zoster vaccination (non-live preparation) | before starting where available |

| Class | Comparison |
|---|---|
| TNF inhibitors | TB and hepatitis B reactivation, demyelination, heart failure |
| IL-6 inhibitors (tocilizumab) | raised lipids, neutropenia, diverticular perforation, masked CRP response |
| B-cell depletion (rituximab) | hypogammaglobulinaemia, hepatitis B reactivation, late neutropenia |
| JAK inhibitors | as above; preferred where an oral agent is needed, avoided in older patients with cardiovascular or thrombotic risk |

> **Key point:** Because tocilizumab and the JAK inhibitors suppress the acute phase response, CRP can be normal in a patient with serious infection, so clinical assessment rather than inflammatory markers must guide decisions.

## Position in treatment

JAK inhibitors are used after methotrexate and often after a biologic, and regulatory guidance now restricts their use in patients over 65, current or past smokers, and those with cardiovascular or malignancy risk factors, where an alternative exists.', '{"0": "JAK inhibitors are oral small molecules, so infusion reactions do not apply, and their risks extend well beyond that.\n\n**Would be correct if** the drug had been infliximab or rituximab, both given intravenously.", "1": "Retinal screening belongs to hydroxychloroquine, not JAK inhibitors.\n\n**Would be correct if** the drug had been hydroxychloroquine.", "2": "Pulmonary fibrosis is associated with methotrexate pneumonitis, amiodarone and bleomycin, not with this class.\n\n**Would be correct if** the drug had been methotrexate, amiodarone or bleomycin.", "3": "The class carries distinct risks, particularly zoster, thrombosis and cardiovascular events, which have led to specific regulatory restrictions.\n\n**Would be correct if** the agent had had an identical safety profile to methotrexate, which no biologic or JAK inhibitor does."}'),
  ('PHA-0155', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Drug handling and safety in oncology', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which statement about the safe prescribing and administration of cytotoxic chemotherapy is correct?', '["Intrathecal and intravenous cytotoxics may be prepared together to save time", "A single practitioner may verify a cytotoxic dose if they are experienced", "Cumulative dose limits apply only to oral agents", "Vincristine must never be given by the intrathecal route, which is uniformly fatal, and doses are checked against the regimen, surface area and cumulative limits by two trained practitioners", "Extravasation of a vesicant drug needs no specific action beyond stopping the infusion"]', 3, 3, '## Systems that prevent fatal error

```flow
INTRATHECAL VINCRISTINE is uniformly FATAL (ascending myeloencephalopathy)
   => vincristine is NEVER given intrathecally
   => labelled "FOR INTRAVENOUS USE ONLY: FATAL IF GIVEN BY OTHER ROUTES"
   => dispensed in an infusion bag, not a syringe, in many systems
   => intrathecal drugs (methotrexate, cytarabine) are prepared and given
      at separate times and places from intravenous vincristine
   => only designated, trained and registered staff may handle intrathecals
```

| Safety rule | Reason |
|---|---|
| Two trained practitioners verify every dose | against regimen, body surface area, renal and hepatic function, and cumulative limits |
| Cumulative dose limits | doxorubicin (cardiomyopathy), bleomycin (pulmonary fibrosis) |
| Written protocols and electronic prescribing | reduce calculation and transcription error |
| Central venous access for vesicants | reduces extravasation |
| Extravasation protocol | stop, aspirate, mark and photograph, cold or warm compress by drug, specific antidote (dexrazoxane or dimethyl sulphoxide for anthracyclines, hyaluronidase for vinca alkaloids), urgent plastic surgery review |
| Personal protective equipment and closed systems | protects staff from mutagenic exposure |

> **Key point:** Fatal intrathecal vincristine administration has occurred repeatedly worldwide and is the classic example of a system failure rather than an individual one; the safeguards exist because warnings alone were insufficient.

## Verifying before every cycle

Blood count recovery, renal and hepatic function, performance status, cumulative anthracycline dose, cardiac function where relevant, and the patient''s current medication list for interactions.', '{"0": "Intrathecal and intravenous cytotoxics are deliberately separated in time and place precisely because preparing them together has caused fatal route errors.\n\n**Would be correct if** safety systems were designed for convenience, which is the opposite of their purpose.", "1": "Independent double checking by two trained practitioners is a fundamental requirement regardless of experience.\n\n**Would be correct if** the drug had been a low-risk medicine outside the cytotoxic category.", "2": "Cumulative limits apply to intravenous agents such as doxorubicin and bleomycin, which are the classic examples.\n\n**Would be correct if** the question had concerned agents with no cumulative organ toxicity.", "4": "Extravasation of a vesicant can cause deep tissue necrosis requiring grafting; it demands an immediate protocol-driven response with drug-specific antidotes.\n\n**Would be correct if** the drug had been a non-vesicant with no tissue toxicity, where observation may suffice."}'),
  ('PHA-0156', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Drug resistance in cancer', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A tumour that initially responded to several unrelated cytotoxic drugs becomes resistant to all of them. Which mechanism most likely explains this multidrug resistance?', '["A single point mutation in the target enzyme of one drug", "Loss of the tumour''s blood supply, which prevents drug delivery only", "Increased expression of the drug''s intended receptor", "Reduced hepatic metabolism of all the drugs simultaneously", "Overexpression of P-glycoprotein, an ATP-dependent efflux pump that expels structurally unrelated drugs from the cell"]', 0, 4, '## Mechanisms of cytotoxic resistance

```flow
P-GLYCOPROTEIN (MDR1 / ABCB1)
   -> an ATP-dependent efflux pump in the cell membrane
   -> expels many structurally unrelated lipophilic drugs
      anthracyclines, vinca alkaloids, taxanes, etoposide
   -> ONE change confers resistance to SEVERAL classes
   = the classic multidrug resistance phenotype
```

| Resistance mechanism | Example |
|---|---|
| Increased efflux | P-glycoprotein (multidrug) |
| Reduced uptake | loss of the folate transporter for methotrexate |
| Target amplification | dihydrofolate reductase amplification (methotrexate) |
| Target mutation | BCR-ABL T315I mutation (imatinib resistance) |
| Enhanced DNA repair | nucleotide excision repair against platinum agents |
| Drug inactivation | increased glutathione conjugation |
| Failure of apoptosis | p53 loss, BCL-2 overexpression |
| Prodrug activation lost | reduced CYP activation of cyclophosphamide |

> **Key point:** P-glycoprotein is not only a cancer phenomenon: it is the same transporter that limits drug entry to the brain and the gut, which is why its inhibitors (verapamil, ciclosporin, azoles, amiodarone, quinidine) raise levels of digoxin and the direct oral anticoagulants, and why its inducers (rifampicin, St John''s wort) lower them.

## Why combination therapy helps

Using drugs with different mechanisms and different resistance pathways reduces the chance that a single change renders the whole regimen ineffective, which is the same logic that underlies antituberculous and antiretroviral combinations.', '{"0": "A point mutation in one drug''s target explains resistance to that drug alone, not to several unrelated agents.\n\n**Would be correct if** the resistance had been confined to a single targeted agent, as with the BCR-ABL T315I mutation and imatinib.", "1": "Impaired delivery affects drug access but does not explain selective resistance in a tumour that previously responded, and cytotoxics still reach perfused margins.\n\n**Would be correct if** the question had concerned the poor penetration of drugs into a large necrotic or poorly vascularised mass, which contributes but is not the classic multidrug mechanism.", "2": "More target would generally make a cell MORE sensitive, not less, unless the target is amplified to overwhelm the drug, which is a single-drug mechanism.\n\n**Would be correct if** the mechanism had been dihydrofolate reductase amplification causing methotrexate resistance alone.", "3": "Hepatic metabolism determines systemic exposure, not the sensitivity of the tumour cell, and reduced metabolism would raise drug levels rather than cause resistance.\n\n**Would be correct if** the question had asked why drug levels vary between patients."}'),
  ('PHA-0157', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Antiemetics in chemotherapy', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient develops nausea and vomiting three days after a cisplatin cycle, having been well for the first 24 hours. Which mediator predominates, and which drug addresses it?', '["Substance P acting at NK1 receptors; an NK1 antagonist such as aprepitant", "Serotonin acting at 5HT3 receptors; ondansetron alone", "Dopamine acting at D2 receptors; domperidone alone", "Histamine acting at H1 receptors; cyclizine alone", "Acetylcholine acting at muscarinic receptors; hyoscine alone"]', 0, 0, '## Acute versus delayed emesis

```flow
ACUTE phase (0 to 24 h)
   -> gut enterochromaffin cells release SEROTONIN
   -> 5HT3 receptors on vagal afferents and in the area postrema
   -> 5HT3 ANTAGONIST (ondansetron) is most effective here

DELAYED phase (24 to 120 h)
   -> central SUBSTANCE P acting at NK1 receptors predominates
   -> 5HT3 antagonists work poorly
   -> NK1 ANTAGONIST (aprepitant, fosaprepitant, netupitant) is needed
   -> dexamethasone also covers the delayed phase
```

| Emetogenic risk | Prophylaxis |
|---|---|
| High (cisplatin, high-dose cyclophosphamide, anthracycline plus cyclophosphamide) | 5HT3 antagonist + dexamethasone + NK1 antagonist, with olanzapine added for the highest risk |
| Moderate | 5HT3 antagonist + dexamethasone |
| Low | single agent, such as dexamethasone or a 5HT3 antagonist |
| Minimal | none routinely |
| Anticipatory | lorazepam, plus good control of the first cycle |
| Breakthrough | add a drug from another class, e.g. metoclopramide, olanzapine, levomepromazine |

> **Key point:** Preventing emesis in the first cycle is the most effective way to prevent anticipatory nausea in later cycles, because anticipatory nausea is a conditioned response that is very hard to treat once established.

## Adverse effects of the antiemetics

Ondansetron causes constipation, headache and QT prolongation; aprepitant inhibits CYP3A4 and raises dexamethasone levels (so the steroid dose is reduced) and interacts with warfarin; olanzapine causes sedation and is useful at night.', '{"1": "5HT3 antagonists are most effective in the acute phase and work poorly in the delayed phase, which is why they are insufficient alone here.\n\n**Would be correct if** the vomiting had occurred within the first 24 hours.", "2": "Dopamine antagonists have a role in breakthrough nausea and in gastric stasis but do not address the dominant delayed-phase mechanism.\n\n**Would be correct if** the nausea had been from opioids or gastroparesis.", "3": "Antihistamines act on the vestibular pathway and are weak against chemotherapy-induced emesis.\n\n**Would be correct if** the nausea had been from motion or vestibular disease.", "4": "Antimuscarinics treat motion sickness and reduce secretions; they are not effective for delayed chemotherapy emesis.\n\n**Would be correct if** the problem had been motion sickness or excessive respiratory secretions at the end of life."}'),
  ('PHA-0158', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Immunosuppression and vaccination', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient about to start long-term immunosuppression asks about vaccinations. Which advice is correct?', '["Give live vaccines at least 4 weeks before starting and avoid them afterwards; inactivated vaccines may be given at any time and are encouraged", "Live vaccines are safe at any time during immunosuppression", "No vaccines should be given to immunosuppressed patients", "Inactivated vaccines are contraindicated during immunosuppression", "Household contacts should avoid all vaccination"]', 0, 0, '## Live versus inactivated

```flow
LIVE ATTENUATED vaccines contain replicating organisms
   -> in an immunosuppressed host they can cause DISSEMINATED infection
   => give at least 4 weeks BEFORE starting immunosuppression
   => avoid during, and for a period after stopping (often 3 to 6 months,
      longer after B-cell depletion)
INACTIVATED vaccines cannot replicate
   -> safe at any time
   -> the response may be weaker, so timing before treatment is preferred
   -> but they are actively ENCOURAGED, because infection risk is higher
```

| Live attenuated (avoid) | Inactivated or subunit (give) |
|---|---|
| MMR | influenza (annual) |
| Varicella, live zoster (Zostavax) | pneumococcal |
| BCG | recombinant zoster (Shingrix) |
| Yellow fever | hepatitis A and B |
| Oral polio, oral typhoid | HPV, meningococcal, Haemophilus, tetanus |
| Rotavirus | COVID-19 (current preparations) |

| Household contacts | Advice |
|---|---|
| Should be fully vaccinated, including annual influenza | protects the patient |
| Live vaccines in contacts are generally safe | avoid contact with the stool of a recently oral-polio-vaccinated infant, and with the rash of a vaccine-related varicella |

> **Key point:** Immunosuppressed patients need MORE vaccination, not less; the only restriction is on live vaccines. Vaccination status should be reviewed and brought up to date before any planned immunosuppression, including biologics, high-dose steroids, transplantation and splenectomy.

## Asplenia

Patients without a functioning spleen need pneumococcal, meningococcal ACWY and B, and Haemophilus vaccination, annual influenza vaccine, lifelong antibiotic prophylaxis (usually penicillin), a patient card, and advice about malaria and animal bites.', '{"1": "Live vaccines can cause disseminated vaccine-strain infection in the immunosuppressed and are contraindicated during treatment.\n\n**Would be correct if** the patient had not yet started immunosuppression, where live vaccines are given at least 4 weeks beforehand.", "2": "Withholding all vaccines leaves the patient exposed to preventable infection, which is the very risk immunosuppression increases.\n\n**Would be correct if** the question had asked about live vaccines specifically, which are indeed withheld.", "3": "Inactivated vaccines cannot replicate and are safe and recommended, including annual influenza and pneumococcal vaccination.\n\n**Would be correct if** the vaccine had been a live attenuated one.", "4": "Household contacts should be vaccinated to protect the patient; only specific precautions apply, such as avoiding contact with vaccine-related rashes.\n\n**Would be correct if** the question had concerned a specific precaution after a contact receives oral polio vaccine, which is no longer used in most countries."}'),
  ('PHA-0159', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Interferons and other biologics', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient treated with interferon alfa develops fatigue, depression and a flu-like illness. Which aspects of this drug class explain these effects, and what monitoring is needed?', '["Interferons act through cytokine signalling, producing flu-like symptoms, depression, cytopenias and autoimmune thyroid disease; mental state, blood count, liver and thyroid function need monitoring", "Interferons are cytotoxic alkylating agents, so marrow monitoring alone is needed", "Interferons cause nephrotoxicity as their dominant effect", "Interferons cause pulmonary fibrosis and require lung function testing", "Interferons have no systemic effects because they are natural proteins"]', 0, 0, '## Interferon effects

```flow
Interferon alfa is a cytokine
   -> activates the same pathways as a viral illness
      -> fever, myalgia, headache, fatigue ("flu-like syndrome"), worst early
   -> central effects -> DEPRESSION, irritability, suicidal ideation
   -> marrow suppression -> neutropenia, thrombocytopenia
   -> autoimmune phenomena -> THYROIDITIS (hypo- or hyperthyroid),
      autoimmune hepatitis, sarcoid-like reactions
   -> retinopathy, alopecia, injection site reactions
```

| Monitoring | Reason |
|---|---|
| Mood and mental state at every visit | depression and suicide risk; a history of depression is a relative contraindication |
| Full blood count | cytopenias |
| Liver function | hepatitis |
| Thyroid function | autoimmune thyroid disease |
| Eye examination if visual symptoms | retinopathy |

| Uses (largely superseded in some areas) | Note |
|---|---|
| Chronic hepatitis B and C | direct-acting antivirals have replaced interferon for hepatitis C |
| Multiple sclerosis (interferon beta) | relapse reduction |
| Myeloproliferative disease, melanoma, renal cancer | mostly replaced by targeted and immune therapies |

> **Key point:** The flu-like syndrome is dose-related and usually settles with paracetamol and continued treatment, whereas depression is the effect most likely to require dose reduction or withdrawal and must be actively asked about rather than waited for.

## Contrast with the checkpoint inhibitors

Both groups act through the immune system, but checkpoint inhibitors cause organ-specific autoimmune inflammation managed with corticosteroids, whereas interferon''s effects are largely dose-dependent cytokine symptoms that reverse on stopping.', '{"1": "Interferons are cytokines, not alkylating agents, and their monitoring extends well beyond the marrow to mood, liver and thyroid.\n\n**Would be correct if** the drug had been cyclophosphamide or chlorambucil.", "2": "Nephrotoxicity is not the dominant interferon effect; it belongs to cisplatin, aminoglycosides, calcineurin inhibitors and amphotericin.\n\n**Would be correct if** the drug had been cisplatin or ciclosporin.", "3": "Pulmonary fibrosis is characteristic of bleomycin, busulfan, amiodarone and methotrexate pneumonitis, although sarcoid-like lung reactions are rarely reported with interferon.\n\n**Would be correct if** the drug had been bleomycin or amiodarone.", "4": "Being a natural protein does not make a drug free of effects; at therapeutic doses interferon produces marked systemic symptoms.\n\n**Would be correct if** the question had asked why interferons cannot be given orally, which is because they are proteins and would be digested."}'),
  ('PHA-0160', 'Pharmacology', 'Anticancer and immunosuppressant drugs', 'Palliative and end of life prescribing', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient in the last days of life has distressing respiratory secretions and breathlessness. Which approach to anticipatory prescribing is correct?', '["Wait until each symptom occurs before prescribing, to avoid unnecessary medication", "Prescribe subcutaneous as-needed medicines in advance: an opioid for pain and breathlessness, midazolam for agitation, an antimuscarinic for secretions and an antiemetic, with a syringe driver if doses are needed repeatedly", "Use only the intravenous route, since absorption is unreliable", "Avoid opioids for breathlessness, since they cause respiratory depression", "Use an antimuscarinic to dry secretions already present, which reliably clears them"]', 1, 1, '## Anticipatory prescribing

```flow
In the last days of life the oral route often fails
   => prescribe SUBCUTANEOUS as-needed medicines IN ADVANCE
      so no one waits for a prescription at 3 am
   Pain or breathlessness -> morphine (or oxycodone, or alfentanil in renal failure)
   Agitation or distress   -> midazolam
   Respiratory secretions  -> hyoscine butylbromide or glycopyrronium
   Nausea and vomiting     -> levomepromazine, haloperidol or cyclizine
   If several doses are needed in 24 h -> continuous subcutaneous infusion (syringe driver)
```

| Point | Detail |
|---|---|
| Opioids for breathlessness | low doses relieve the sensation of breathlessness; clinically significant respiratory depression does not occur with careful titration |
| Antimuscarinics for secretions | they reduce NEW secretion but do not dry what is already pooled, so they work best given EARLY; repositioning helps, and suction is usually distressing |
| Explain to the family | the "death rattle" distresses relatives more than the patient, and this should be discussed openly |
| Review regularly | effectiveness, side effects, and whether the dying process is as expected |
| Stop non-essential drugs | statins, antihypertensives, oral hypoglycaemics |

> **Key point:** The fear that opioids hasten death in the dying is the commonest barrier to good symptom control. Carefully titrated opioids relieve pain and breathlessness without shortening life, and withholding them causes avoidable suffering.

## Renal failure at the end of life

Morphine metabolites accumulate, so alfentanil or oxycodone is preferred, and doses are reduced with longer intervals.', '{"0": "Waiting until a symptom occurs leaves the patient in distress while a prescription is obtained, which is the specific problem anticipatory prescribing solves.\n\n**Would be correct if** the patient had been stable with no expectation of deterioration, where routine anticipatory prescribing would be premature.", "2": "The subcutaneous route is reliable, comfortable and does not require venous access, which is why it is standard in palliative care.\n\n**Would be correct if** the patient had already had a functioning central line and needed intravenous treatment for another reason.", "3": "Low-dose opioids are a cornerstone of breathlessness management at the end of life and do not cause clinically significant respiratory depression when titrated.\n\n**Would be correct if** a large opioid dose had been given to an opioid-naive patient without titration.", "4": "Antimuscarinics reduce further secretion but do not clear secretions that have already pooled, which is why they are given early and why families need an explanation rather than a promise of silence.\n\n**Would be correct if** the question had asked what the drug does to NEW secretions."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0141' AND 'PHA-0160';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);
