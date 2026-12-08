-- PGET Paper I and FCPS Part 1: Community Medicine, Nutrition, 20 questions (CMD-0021 to CMD-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0021', 'Community Medicine', 'Nutrition', 'Protein-energy malnutrition', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 14-month-old boy is brought to a rural health centre in Sindh. He has pitting oedema of both feet, a distended abdomen, sparse depigmented hair and flaky skin. His weight is 7.6 kg (weight-for-height z-score -1.4) and he is apathetic and refuses to eat. Which single feature in this child, more than any other, places him in the category requiring inpatient therapeutic care rather than outpatient management?', '["The weight-for-height z-score of -1.4", "The sparse depigmented hair", "The distended abdomen", "The flaky-paint dermatosis", "The bilateral pitting oedema"]', 0, 4, '## The decision rule

Community management of acute malnutrition (CMAM) sorts children into outpatient and inpatient care using three independent entry criteria, any one of which is enough.

| Criterion | Threshold for severe acute malnutrition |
|---|---|
| Weight-for-height z-score | below -3 |
| Mid-upper arm circumference | below 11.5 cm (6-59 months) |
| Bilateral pitting oedema | present (any grade) |

This child''s z-score is only -1.4, so anthropometry alone would not classify him as severe. **Oedema does**, and oedematous malnutrition (kwashiorkor) is the form that carries the high early death rate, because the child also has hypoalbuminaemia, electrolyte derangement, an expanded extracellular space and a high risk of refeeding syndrome.

```flow
Oedematous SAM
-> plus poor appetite / refusing feeds
-> complicated SAM
-> INPATIENT stabilisation
```

## Why oedema plus anorexia settles it

The appetite test is the gatekeeper in CMAM. A child who eats a test dose of ready-to-use therapeutic food can be sent home on it. A child who refuses, as this one does, cannot be fed at home, so he needs F-75 by the inpatient protocol.

> Key point: oedema makes weight unreliable. A child retaining fluid can have a near-normal weight-for-height and still be severely malnourished; look for the oedema and test the appetite.

## The stabilisation protocol he needs

| Phase | Feed | Watch for |
|---|---|---|
| Stabilisation (days 1-7) | F-75, 100 kcal/kg/day, no iron | hypoglycaemia, hypothermia, sepsis, heart failure |
| Transition | F-100 or RUTF introduced | fluid overload |
| Rehabilitation | F-100/RUTF, catch-up growth, iron added | rapid weight gain |

Iron is withheld in stabilisation because free iron feeds bacteria and generates oxidative stress in a child whose antioxidant defences are already spent.', '{"0": "A weight-for-height z-score of -1.4 is in the mildly undernourished range and on its own would not even qualify as moderate acute malnutrition, let alone severe.\n\n**Would be correct if** the z-score were below -3, which is itself an independent criterion for severe acute malnutrition.", "1": "Sparse depigmented hair that pulls out painlessly is a classic sign of kwashiorkor and supports the diagnosis, but it is not one of the criteria that decides where the child is treated.\n\n**Would be correct if** you were asked which feature confirms the clinical diagnosis of kwashiorkor rather than which one sets the level of care.", "2": "The distended abdomen in kwashiorkor comes from hepatomegaly due to fatty liver and from weak abdominal muscles with gaseous distension. It is a sign of the condition, not a triage criterion.\n\n**Would be correct if** the abdomen were distended with absent bowel sounds and tenderness, suggesting an abdominal emergency requiring admission in its own right.", "3": "The flaky-paint dermatosis of kwashiorkor is a striking sign and broken skin does raise infection risk, but it is not a CMAM entry criterion.\n\n**Would be correct if** extensive skin breakdown were the sole complication, in which case it would count as complicated malnutrition needing admission, but here the oedema plus anorexia is the clearer answer."}'),
  ('CMD-0022', 'Community Medicine', 'Nutrition', 'Vitamin A deficiency', 'easy', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district health officer reviewing surveys finds that 2.4% of preschool children in the district have Bitot spots on conjunctival examination. According to WHO criteria, what does this prevalence indicate, and what is the single most appropriate public health response?', '["The finding is within normal limits; no action is needed beyond routine nutrition education", "Vitamin A deficiency is a public health problem; begin biannual high-dose vitamin A supplementation for all children 6-59 months", "Vitamin A deficiency is a public health problem; begin daily low-dose vitamin A tablets for all children under five", "The finding indicates measles under-vaccination; prioritise a measles campaign", "The finding indicates protein deficiency; begin a school feeding programme"]', 1, 1, '## WHO thresholds for xerophthalmia

A single sign crossing its threshold makes vitamin A deficiency a public health problem in children aged 6-71 months.

| Sign | Prevalence threshold |
|---|---|
| Night blindness (by history, 24-71 months) | 1% |
| Bitot spots | 0.5% |
| Corneal xerosis or ulceration | 0.01% |
| Corneal scar | 0.05% |
| Serum retinol below 0.70 micromol/L | 15% |

At 2.4%, Bitot spots are nearly five times the 0.5% threshold, so this is a clear public health problem.

## The standard response

```flow
VAD a public health problem
-> universal high-dose supplementation
-> 100,000 IU at 6-11 months
-> 200,000 IU every 6 months, 12-59 months
-> plus food fortification and dietary diversity
```

In Pakistan this is delivered through the biannual National Immunisation Days and child health weeks, alongside the mandatory fortification of edible oil and ghee with vitamin A.

> Key point: high-dose supplementation every six months works because vitamin A is fat soluble and stored in the liver. That is also why dosing must be spaced and recorded, since overdose causes raised intracranial pressure.

## Treatment doses in a child with eye signs

| Day | Dose (12-59 months) |
|---|---|
| Day 1 | 200,000 IU |
| Day 2 | 200,000 IU |
| Day 14 | 200,000 IU |', '{"0": "2.4% is well above the 0.5% Bitot spot threshold. Calling it normal would leave children at risk of corneal ulceration and blindness, and of the increased mortality from measles and diarrhoea that vitamin A deficiency brings.\n\n**Would be correct if** the prevalence were below 0.5% with no corneal signs and normal serum retinol, where routine education and dietary diversity would be the proportionate response.", "2": "Daily low-dose dosing is far harder to deliver at population scale and has no advantage, because the liver stores the vitamin. Biannual high-dose campaigns reach children through existing contact points.\n\n**Would be correct if** you were treating an individual child with chronic fat malabsorption, such as cystic fibrosis or cholestatic liver disease, where regular smaller water-miscible doses are used.", "3": "Measles and vitamin A deficiency do interact, each worsening the other, but Bitot spots are a direct sign of vitamin A deficiency, not a marker of vaccination coverage.\n\n**Would be correct if** the survey had found clustered measles cases or coverage below target, which would call for a measles campaign in addition to supplementation.", "4": "Bitot spots are specific to vitamin A deficiency. Protein-energy malnutrition presents with wasting, stunting or oedema, not conjunctival keratinised plaques.\n\n**Would be correct if** the survey had found high rates of wasting or stunting in school-age children, where school feeding is one appropriate intervention."}'),
  ('CMD-0023', 'Community Medicine', 'Nutrition', 'Iodine deficiency disorders', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A survey of 500 schoolchildren aged 8-10 years in a northern mountainous district finds that 14% have a palpable or visible goitre and the median urinary iodine concentration is 42 micrograms per litre. Which conclusion is correct?', '["Iodine intake is adequate; the goitres are most likely due to a goitrogen in the local diet", "Iodine intake is insufficient and iodine deficiency is a moderate public health problem in this district", "Iodine intake is excessive, placing children at risk of iodine-induced hyperthyroidism", "The median urinary iodine is normal; the goitre rate reflects autoimmune thyroiditis", "The survey is uninterpretable because urinary iodine cannot be used at population level"]', 1, 1, '## Reading the two indicators together

| Median urinary iodine (micrograms/L) | Iodine intake | Status |
|---|---|---|
| below 20 | insufficient | severe deficiency |
| 20-49 | insufficient | moderate deficiency |
| 50-99 | insufficient | mild deficiency |
| 100-199 | adequate | optimal |
| 200-299 | above requirement | risk of iodine-induced hyperthyroidism in susceptible groups |
| 300 or more | excessive | risk of adverse consequences |

A median of 42 micrograms/L falls squarely in moderate deficiency.

| Total goitre rate | Severity |
|---|---|
| under 5% | no public health problem |
| 5.0-19.9% | mild |
| 20.0-29.9% | moderate |
| 30% or more | severe |

The two indicators need not grade the same severity, because goitre reflects the **past** iodine supply while urinary iodine reflects **current** intake. A goitre rate of 14% with a low current median is the pattern of ongoing deficiency.

```flow
Low dietary iodine
-> low thyroxine
-> raised TSH
-> thyroid hyperplasia
-> goitre
```

> Key point: urinary iodine is useless in one child, because it swings with the last meal, but the median of a large sample is the standard population measure. Never report a mean, and never interpret an individual value.

## What follows

Universal salt iodisation is the intervention: 15-40 parts per million of iodine as potassium iodate at the point of production, monitored by salt testing at household level, with a target of 90% of households using adequately iodised salt.

## The spectrum of harm

| Life stage | Consequence of deficiency |
|---|---|
| Fetus | stillbirth, congenital anomalies, cretinism |
| Neonate | neonatal hypothyroidism, raised mortality |
| Child | goitre, impaired school performance, lower IQ |
| Adult | goitre, hypothyroidism, reduced work capacity |', '{"0": "A median urinary iodine of 42 micrograms/L is less than half the lower limit of adequacy, so intake cannot be called adequate. Goitrogens such as the thiocyanates in cassava or brassicas aggravate deficiency but do not cause endemic goitre where iodine supply is sufficient.\n\n**Would be correct if** the median urinary iodine were 100-199 micrograms/L with a high goitre rate, which would point to a goitrogen or to a lag after recent successful iodisation.", "2": "Excess would show a median of 300 micrograms/L or more. At 42 the problem is the opposite.\n\n**Would be correct if** the median were above 300, as can happen with over-iodised salt or iodine-rich water, where iodine-induced hyperthyroidism and thyroiditis do occur.", "3": "42 micrograms/L is not normal, and autoimmune thyroiditis is not an endemic cause of goitre in schoolchildren in an iodine-deficient mountainous district; it produces sporadic goitre with antibodies, not a 14% community rate.\n\n**Would be correct if** urinary iodine were adequate and individual children had raised anti-thyroid peroxidase antibodies with a firm, bosselated gland.", "4": "Urinary iodine is in fact the recommended population indicator of current intake, precisely because it is cheap, non-invasive and reflects the roughly 90% of ingested iodine excreted in urine. What it cannot do is diagnose an individual.\n\n**Would be correct if** the question had reported a single child''s urinary iodine and asked whether that child was deficient."}'),
  ('CMD-0024', 'Community Medicine', 'Nutrition', 'Nutritional assessment', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A nutrition officer wants a single, rapid, equipment-light measurement that community health workers can use at household level to identify children aged 6-59 months at the highest risk of death from acute malnutrition, without needing the child''s exact age or a weighing scale. Which measurement best meets these requirements?', '["Weight-for-age plotted on a growth chart", "Mid-upper arm circumference measured with a colour-coded tape", "Height-for-age to detect stunting", "Body mass index calculated from weight and height", "Head circumference compared with reference curves"]', 1, 1, '## Matching the measure to the purpose

| Index | What it detects | Needs |
|---|---|---|
| Weight-for-height | wasting (acute) | scale, height board |
| Height-for-age | stunting (chronic) | height board, exact age |
| Weight-for-age | underweight (mixed) | scale, exact age |
| MUAC | wasting, mortality risk | a tape only |

MUAC is the only one that needs neither a scale nor the child''s exact age, because between 6 and 59 months arm circumference changes little with age in a well-nourished child. That makes it the field screening tool of choice, and it predicts near-term mortality better than weight-for-height does.

| MUAC (6-59 months) | Tape colour | Category |
|---|---|---|
| 12.5 cm or more | green | normal |
| 11.5 to 12.4 cm | yellow | moderate acute malnutrition |
| below 11.5 cm | red | severe acute malnutrition |

```flow
Health worker visits house
-> MUAC tape on left arm, midpoint acromion to olecranon
-> red: refer for SAM care
-> yellow: supplementary feeding
-> green: growth promotion advice
```

> Key point: MUAC is for screening and for mortality risk. Weight-for-height is for classifying and for monitoring response, because weight changes week to week while arm circumference moves slowly.

## Why age-independence matters in practice

In much of rural Pakistan birth dates are not registered or remembered, so any index needing exact age is unreliable in the field. MUAC sidesteps this entirely, which is why it is also the admission criterion that community programmes use.', '{"0": "Weight-for-age needs both a scale and the exact age, and it cannot separate a short but well-proportioned child from a wasted one, because it mixes stunting and wasting in one number.\n\n**Would be correct if** you were tracking an individual child''s growth over months in a clinic with a scale and a reliable birth date, which is exactly what growth monitoring does.", "2": "Height-for-age detects stunting, which is chronic undernutrition over years. It identifies a developmental and long-term risk, not a child who may die in the next few weeks, and it needs a height board and exact age.\n\n**Would be correct if** the officer wanted to measure the burden of chronic undernutrition for planning purposes rather than screen for imminent mortality risk.", "3": "BMI needs both weight and height and is not used for children under five, where weight-for-height z-scores and MUAC are the standard. BMI-for-age is used in older children and adolescents.\n\n**Would be correct if** the target group were adolescents or adults, where BMI-for-age or BMI is the accepted index.", "4": "Head circumference tracks brain growth and is used to detect microcephaly, hydrocephalus and the long-term effect of very early malnutrition. It does not change quickly with acute nutritional stress.\n\n**Would be correct if** the aim were to detect abnormal brain growth or to monitor an infant with suspected congenital infection."}'),
  ('CMD-0025', 'Community Medicine', 'Nutrition', 'Food fortification', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Pakistan has mandated the fortification of wheat flour from commercial mills. Which pair of micronutrients is added to wheat flour under this programme, and what is the main rationale for choosing flour as the vehicle?', '["Vitamin A and vitamin D, because they are fat soluble and stable in flour", "Iodine and selenium, because flour milling removes them from the grain", "Calcium and vitamin C, because they correct the commonest deficiencies in Pakistan", "Zinc and vitamin B12, because wheat contains no protein of animal origin", "Iron and folic acid, because wheat flour is consumed daily in near-uniform amounts by almost the whole population"]', 0, 4, '## Why a staple is the right vehicle

Fortification works when the vehicle is eaten daily, in a fairly constant amount, by nearly everyone, and is processed centrally so that the addition can be controlled and monitored.

| Vehicle | Nutrient added | Target problem |
|---|---|---|
| Wheat flour | iron, folic acid (plus zinc and B12 in some premixes) | anaemia, neural tube defects |
| Edible oil and ghee | vitamin A, vitamin D | xerophthalmia, rickets |
| Salt | iodine | goitre, cretinism |
| Milk | vitamin D | rickets |

Wheat is the Pakistani staple, so flour reaches rich and poor alike without changing anyone''s habits. That is the defining strength of fortification over supplementation: it needs no action from the person being protected.

```flow
Premix dosed at the mill
-> flour sold as usual
-> family eats roti daily
-> iron and folate intake rises
-> anaemia and NTDs fall
```

> Key point: folic acid in flour prevents neural tube defects only if it reaches a woman **before** she conceives, because the neural tube closes by day 28. Fortification does this; a tablet started at the first antenatal visit is already too late.

## The three strategies compared

| Strategy | Reach | Needs compliance | Speed of effect |
|---|---|---|---|
| Dietary diversification | whole population | yes, sustained | slow, lasting |
| Fortification | whole population | no | months |
| Supplementation | targeted groups | yes | fast |', '{"0": "Vitamin A and vitamin D are fat soluble, which is exactly why Pakistan fortifies **edible oil and ghee** with them rather than flour. Fat-soluble vitamins need a lipid vehicle for stability and absorption.\n\n**Would be correct if** the question had asked about the fortification of ghee and cooking oil, which does carry vitamin A and vitamin D.", "1": "Iodine is delivered in salt, not flour, because salt is cheap, universally used and centrally processed. Selenium is not part of Pakistan''s national fortification programme.\n\n**Would be correct if** the question were about universal salt iodisation, the strategy for iodine deficiency disorders.", "2": "Calcium is bulky and would alter the flour''s handling and taste, and vitamin C is heat labile so it would not survive baking. Neither is a national fortificant here.\n\n**Would be correct if** you were considering fortification of a fruit drink, where added vitamin C is both stable and useful as an iron absorption enhancer.", "3": "Zinc and vitamin B12 are included in some flour premixes, so the nutrients are not absurd, but iron and folic acid are the defining pair of the wheat flour programme, and the reasoning offered is wrong: wheat lacking animal protein is a reason to worry about protein quality, not a rationale for this specific pair.\n\n**Would be correct if** the question asked which additional micronutrients some premix formulations contain beyond the core two."}'),
  ('CMD-0026', 'Community Medicine', 'Environmental and occupational health', 'Water quality and disinfection', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A town''s piped water supply is chlorinated at the treatment works. The sanitary inspector takes a sample from a household tap two kilometres along the distribution network. Which single measurement at that tap gives the best assurance that the water has remained microbiologically safe throughout the network?', '["Free residual chlorine of at least 0.5 mg per litre after 30 minutes of contact", "Total chlorine of 2.0 mg per litre", "Turbidity below 5 nephelometric turbidity units", "Absence of Escherichia coli in the sample taken that morning", "pH between 6.5 and 8.5"]', 0, 0, '## Why residual chlorine, not a one-off culture

A coliform culture tells you about the water in the bottle at the moment it was drawn. **Free residual chlorine tells you the water still has disinfecting capacity**, so any organism entering through a crack or a backflow between the works and the tap will be killed.

| Measurement | What it proves |
|---|---|
| Free residual chlorine | ongoing protection along the network |
| Total chlorine | includes chloramines, which disinfect weakly |
| Turbidity | particles that shield organisms and consume chlorine |
| E. coli absent | the water was safe at that instant |
| pH | whether chlorine will work at all |

```flow
Chlorine added
-> reacts with organic matter and ammonia (chlorine demand)
-> combined chlorine (chloramines, weak)
-> excess remains as FREE residual (HOCl)
-> free residual measured at the far tap
```

The accepted standard is a free residual of 0.5 mg/L after 30 minutes of contact at pH under 8, which gives a wide margin against the enteric viruses and bacteria of concern.

> Key point: free residual chlorine is a continuing guarantee; a negative culture is a snapshot. In an outbreak the first thing to check at the tap is the residual.

## Chlorine chemistry that matters in the field

| Factor | Effect |
|---|---|
| pH above 8 | HOCl dissociates to OCl-, far less active |
| High turbidity | chlorine consumed, organisms shielded |
| High ammonia | chloramines form, free residual falls |
| Contact under 30 min | insufficient kill |

Hence turbidity must be reduced first; chlorination of muddy water is unreliable.', '{"1": "Total chlorine lumps free chlorine together with chloramines. A high total with a low free residual means the chlorine has been consumed and the water is no longer protected, so total chlorine can be reassuringly high while the water is unsafe.\n\n**Would be correct if** the system deliberately used chloramination for residual maintenance in a long network, where monitored total chlorine is the relevant target.", "2": "Low turbidity is a necessary precondition for chlorination to work, and it is a quality standard in its own right, but clear water can still be faecally contaminated.\n\n**Would be correct if** the question asked which measurement must be satisfied **before** chlorination can be relied upon, since turbidity above 5 NTU defeats disinfection.", "3": "Absence of E. coli is the definitive evidence of faecal safety for that sample, which is why it is the primary standard, but it takes 18-24 hours, applies only to the water drawn, and gives no assurance about contamination entering an hour later.\n\n**Would be correct if** you were asked for the gold-standard indicator of recent faecal contamination, where E. coli is the answer of choice.", "4": "pH matters because chlorine is far more active below pH 8, so it is a supporting measurement, but a correct pH says nothing about whether any chlorine remains.\n\n**Would be correct if** the residual were adequate yet disinfection was failing, where a pH above 8 would explain it."}'),
  ('CMD-0027', 'Community Medicine', 'Environmental and occupational health', 'Occupational lung disease', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 48-year-old man has worked for 22 years in a sandstone quarry, cutting and dressing blocks without respiratory protection. He has progressive breathlessness. His chest radiograph shows multiple small rounded opacities in the upper zones with eggshell calcification of the hilar nodes. Which complication is he at specifically increased risk of, over and above the general population?', '["Bronchial asthma", "Pulmonary tuberculosis", "Pulmonary thromboembolism", "Bronchiectasis", "Pulmonary alveolar proteinosis"]', 1, 1, '## The diagnosis and its hallmark association

Rounded upper-zone opacities with eggshell calcification of hilar nodes in a stone cutter is **silicosis**, from inhaled crystalline silica.

Silica is directly toxic to alveolar macrophages. Since the macrophage is the cell that contains *Mycobacterium tuberculosis*, silicosis cripples exactly the defence that keeps TB latent.

```flow
Crystalline silica inhaled
-> ingested by alveolar macrophage
-> macrophage killed, silica released
-> repeated cycles: fibrosis (silicotic nodule)
-> macrophage function lost
-> reactivation of latent TB (silicotuberculosis)
```

| Pneumoconiosis | Dust | Distinctive association |
|---|---|---|
| Silicosis | crystalline silica | tuberculosis, lung cancer, progressive massive fibrosis |
| Coal worker''s | coal dust | Caplan syndrome with rheumatoid arthritis |
| Asbestosis | asbestos | mesothelioma, bronchogenic carcinoma, lower zones |
| Berylliosis | beryllium | non-caseating granulomas, mimics sarcoid |
| Byssinosis | cotton dust | Monday fever, obstructive pattern |

> Key point: silicosis raises TB risk roughly thirtyfold, so every silicotic worker needs active TB screening, and latent infection in a silicotic is treated rather than merely observed.

## Prevention at the quarry

| Level | Measure |
|---|---|
| Substitution | use a material without free silica where possible |
| Engineering | wet cutting, local exhaust ventilation, enclosure |
| Administrative | job rotation, limited exposure time |
| Personal | fit-tested respirators (last resort) |
| Medical | pre-placement and periodic chest radiographs, spirometry, TB screening |

Note the hierarchy: personal protection is the weakest control and the one this worker was left to rely on.', '{"0": "Silicosis is a restrictive fibrotic disease. Occupational asthma comes from sensitisers such as isocyanates, flour, latex or wood dust, not from crystalline silica, and it presents with variable airflow obstruction rather than fixed nodular fibrosis.\n\n**Would be correct if** the man worked with a recognised respiratory sensitiser and had symptoms that improved away from work and returned on re-exposure.", "2": "Chronic lung disease of any severity can raise thromboembolic risk slightly through immobility, but there is no specific link between silica exposure and venous thromboembolism.\n\n**Would be correct if** the question described sudden pleuritic pain and hypoxia in an immobile patient with a thrombotic risk factor.", "3": "Bronchiectasis follows recurrent or severe infection, obstruction or impaired mucociliary clearance, as in cystic fibrosis or post-tuberculous scarring. Silicosis causes nodular interstitial fibrosis, not airway dilatation, although it can arise afterwards if the patient develops TB.\n\n**Would be correct if** the radiograph showed tram-track and ring shadows with copious purulent sputum after destructive infection.", "4": "Pulmonary alveolar proteinosis has in fact been described in very heavy acute silica exposure (acute silicoproteinosis), but it is rare and is not the association the question is after, and it is not what chronic nodular silicosis with eggshell nodes predicts.\n\n**Would be correct if** the history were of massive short-term exposure, such as sandblasting in a confined space over weeks, with diffuse ground-glass shadowing."}'),
  ('CMD-0028', 'Community Medicine', 'Environmental and occupational health', 'Lead poisoning', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Children living near an informal battery-recycling workshop in a periurban settlement are found to have blood lead levels between 20 and 45 micrograms per decilitre. Which intervention should take priority over all the others listed?', '["Starting oral succimer chelation for every child in the settlement", "Giving all the children iron and calcium supplements", "Measuring urinary delta-aminolaevulinic acid in each child", "Arranging intelligence quotient testing for all the children", "Identifying and removing the source of exposure"]', 0, 4, '## Why source control comes first

Chelation lowers the blood level but does nothing about the exposure, and the level rebounds within weeks if the child keeps breathing and swallowing lead. Worse, chelation can mobilise lead from bone and redistribute it. **Environmental intervention is the definitive treatment.**

```flow
Battery smelting in the open
-> lead fume and dust settle on soil, floors, hands
-> hand-to-mouth ingestion by toddlers
-> absorbed lead
-> remove the source: levels fall and stay down
```

| Blood lead (micrograms/dL) | Action |
|---|---|
| 3.5 or more | reference value: investigate, remove exposure, nutrition, follow up |
| 20-44 | full environmental investigation, consider chelation case by case |
| 45-69 | chelation (succimer) plus source removal |
| 70 or more | medical emergency: parenteral chelation, admit |

> Key point: there is no safe blood lead level. Neurodevelopmental harm is detectable below 5 micrograms/dL and is irreversible, so prevention is everything and treatment is damage limitation.

## How lead harms

| System | Mechanism and effect |
|---|---|
| Blood | inhibits ALA dehydratase and ferrochelatase: microcytic anaemia with basophilic stippling |
| Nervous | interferes with calcium signalling and synaptic pruning: lower IQ, inattention, encephalopathy at high levels |
| Renal | proximal tubular damage, later interstitial nephritis, gout |
| Skeletal | stored in bone with a half-life of decades, lead lines at metaphyses |
| Gut | colic, constipation |

Iron and calcium deficiency both **increase** lead absorption, which is why nutrition is part of management, but it is support, not the priority.', '{"0": "Universal chelation at 20-44 micrograms/dL is not recommended, carries risk, and is futile while exposure continues. At these levels chelation is considered individually, usually only toward the upper end or with symptoms.\n\n**Would be correct if** a child''s level were 45 micrograms/dL or above, where succimer is indicated alongside source removal.", "1": "Correcting iron and calcium deficiency genuinely reduces gastrointestinal lead absorption and is part of good management, but it is adjunctive and will not protect children who continue to live in contaminated dust.\n\n**Would be correct if** the source had already been abated and the question asked what else reduces continuing absorption.", "2": "Urinary ALA rises in lead poisoning and was historically used, but blood lead is the definitive measure and it has already been obtained. Further biochemical testing delays action without changing it.\n\n**Would be correct if** blood lead assay were unavailable and you needed a surrogate marker of haem synthesis disruption.", "3": "IQ testing documents harm after it has happened. It may matter for compensation and for services, but it neither prevents nor treats poisoning.\n\n**Would be correct if** the question asked how to quantify the long-term neurodevelopmental consequences for a cohort already exposed."}'),
  ('CMD-0029', 'Community Medicine', 'Environmental and occupational health', 'Air pollution', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'During a winter smog episode in Lahore, the 24-hour mean concentration of particles under 2.5 micrometres in diameter reaches 180 micrograms per cubic metre. Why is this size fraction of greater health concern than coarser particles, and which health effect is most strongly linked to short-term rises in it?', '["It penetrates to the alveoli and crosses into the circulation; short-term rises are most strongly linked to cardiorespiratory hospital admissions and deaths", "It is deposited in the nasopharynx and causes allergic rhinitis", "It is the fraction that carries lead and therefore causes acute encephalopathy", "It dissolves in airway mucus and causes an immediate asthma attack through direct bronchoconstriction only", "It is retained in the upper airway and causes chronic sinusitis, with no systemic effect"]', 0, 0, '## Particle size decides where it lands

| Fraction | Aerodynamic diameter | Deposition |
|---|---|---|
| PM10 and above | 10 micrometres and larger | nose, pharynx, large airways |
| PM10 (thoracic) | under 10 | tracheobronchial tree |
| PM2.5 (respirable) | under 2.5 | alveoli |
| Ultrafine | under 0.1 | alveoli, then into the blood |

Smaller particles travel further in, have a far larger surface area per unit mass for adsorbed metals and polycyclic aromatic hydrocarbons, and escape mucociliary clearance. PM2.5 reaches the alveolus, provokes local oxidative stress and inflammation, and triggers systemic effects: raised fibrinogen and C-reactive protein, endothelial dysfunction, autonomic imbalance with reduced heart rate variability, and plaque instability.

```flow
PM2.5 inhaled
-> alveolar deposition
-> oxidative stress, alveolar macrophage activation
-> systemic inflammation + autonomic shift
-> arrhythmia, MI, stroke, COPD and asthma exacerbation
```

This is why daily time-series studies find the tightest association between day-to-day PM2.5 and cardiorespiratory admissions and mortality, with a lag of 0-2 days.

> Key point: the cardiovascular burden of particulate pollution exceeds the respiratory burden. Ambient air pollution is a cardiovascular risk factor, not only a lung problem.

## WHO 2021 guideline values

| Pollutant | Annual | 24-hour |
|---|---|---|
| PM2.5 | 5 micrograms/m3 | 15 micrograms/m3 |
| PM10 | 15 | 45 |
| NO2 | 10 | 25 |

At 180 micrograms/m3 the 24-hour value is twelve times the guideline.

## Sources in a Punjabi winter

Vehicle exhaust, brick kilns, industrial emissions, crop residue burning and household solid fuel, trapped by a temperature inversion that stops vertical mixing.', '{"1": "Particles depositing in the nasopharynx are the coarse fraction above about 10 micrometres. Allergic rhinitis is driven by allergens such as pollen, which are themselves coarse, not by PM2.5.\n\n**Would be correct if** the question concerned coarse dust or pollen grains, which are indeed trapped in the upper airway.", "2": "Lead in air was a problem of leaded petrol and is now largely historical in Pakistan, and acute lead encephalopathy comes from ingestion of large amounts, not from ambient particulates.\n\n**Would be correct if** the question concerned airborne lead near a smelter, where inhaled lead does contribute to blood lead, although not usually to acute encephalopathy.", "3": "PM2.5 does worsen asthma, but the mechanism is inflammatory and oxidative rather than simple direct bronchoconstriction, and restricting the answer to asthma alone misses the dominant cardiovascular effect.\n\n**Would be correct if** the agent were sulphur dioxide, a soluble irritant gas that does cause prompt reflex bronchoconstriction in asthmatics.", "4": "This describes the behaviour of coarse particles and denies the well-established systemic effects of fine particulates, which are the main reason PM2.5 matters.\n\n**Would be correct if** the question were about large inert dust in an occupational setting causing nuisance and upper airway irritation only."}'),
  ('CMD-0030', 'Community Medicine', 'Environmental and occupational health', 'Waste and sanitation', 'easy', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district hospital is reorganising its waste handling. Into which colour of container, under the common Pakistani and WHO-aligned scheme, should used disposable syringes with needles still attached be placed?', '["A black bag with the general municipal waste", "A red bag with infectious non-sharp waste", "A puncture-proof sharps container, which is yellow or marked with the biohazard symbol", "A blue bag with glass and recyclables", "A clear bag so the contents can be inspected"]', 2, 2, '## Segregation at the point of generation

The single most important rule in health care waste management is that waste is separated **where it is produced**, by the person producing it, because it can never be reliably separated later.

| Category | Container | Examples |
|---|---|---|
| Sharps | puncture-proof, rigid, yellow or biohazard-marked | needles, blades, broken ampoules, stylets |
| Infectious / pathological | red or yellow bag | dressings, blood-soaked items, tissues, cultures |
| General non-risk | black bag | paper, packaging, food waste, office waste |
| Pharmaceutical / cytotoxic | separate labelled container | expired drugs, cytotoxics |
| Radioactive | lead-lined, labelled | radionuclide waste |

Needles must never go in any bag, because a bag cannot stop a needle. The container goes to the point of use so the needle travels the shortest possible distance, and it is sealed and replaced at three-quarters full, never emptied or decanted.

```flow
Injection given
-> needle dropped straight into sharps box at the bedside
-> box sealed at 3/4 full
-> autoclave or incinerate
-> encapsulate / sharps pit
```

> Key point: do not recap, bend or remove the needle by hand. Needlestick injury is the main occupational hazard, and most injuries happen between use and disposal. Where a hub cutter is used it must be at the point of care.

## Scale of the problem

Roughly 75-85% of hospital waste is non-risk general waste. Good segregation shrinks the costly infectious stream to the 15-25% that truly needs treatment, which is the economic argument for doing it properly.', '{"0": "General municipal waste is handled by workers with no protection and is often picked over by scavengers. A needle in a black bag is a direct route to hepatitis B, hepatitis C or HIV transmission.\n\n**Would be correct if** the item were genuinely non-risk waste such as packaging or paper from the same procedure.", "1": "Red bags take infectious soft waste such as dressings and blood-soaked material. They are not puncture resistant, so a needle will pierce the bag and injure a handler.\n\n**Would be correct if** the item were a used dressing or a blood-soaked swab with no sharp component.", "3": "Blue is used in some schemes for recyclable glass and plastics. A needle and syringe are neither recyclable in that stream nor safe in a bag.\n\n**Would be correct if** the item were a clean, uncontaminated glass bottle or plastic container destined for recycling.", "4": "Visibility is irrelevant. The requirement is a rigid wall that a needle cannot penetrate, with a one-way opening that prevents hands reaching in.\n\n**Would be correct if** the question were about transparent containers for pharmacy stock checking, which has nothing to do with sharps safety."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0031', 'Community Medicine', 'Maternal and child health', 'Maternal mortality', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district records 24 maternal deaths in a year. There were 12,000 live births and 180 stillbirths in the same district and year. What is the maternal mortality ratio, and why is this the indicator used in preference to the maternal mortality rate?', '["200 per 100,000 women of reproductive age; the ratio reflects the fertility level as well as obstetric care", "197 per 100,000 total births; stillbirths must be included in the denominator by definition", "24 per 12,000 deliveries, which is the ratio by definition and needs no conversion", "200 per 100,000 live births; the ratio measures obstetric risk per pregnancy, independent of how many women become pregnant", "0.2%; a percentage is preferred because maternal deaths are common enough to express that way"]', 3, 3, '## The calculation

Maternal mortality ratio = maternal deaths divided by live births, times 100,000.

24 / 12,000 = 0.002, and 0.002 x 100,000 = **200 per 100,000 live births**.

Stillbirths are not in the denominator by convention, so the 180 stillbirths are a distractor.

## Ratio versus rate

| Indicator | Numerator | Denominator | What it measures |
|---|---|---|---|
| Maternal mortality **ratio** | maternal deaths | live births | risk of death per pregnancy: obstetric risk |
| Maternal mortality **rate** | maternal deaths | women of reproductive age | burden in the population: obstetric risk x fertility |
| Lifetime risk | - | - | cumulative risk over the reproductive span |

Two districts with identical quality of obstetric care will have the same ratio, but the one with higher fertility will have a higher rate, because more of its women are exposed. So **the ratio is the indicator of care; the rate is the indicator of population burden.**

```flow
Want to judge obstetric services?
-> use the RATIO (per 100,000 live births)
Want to judge the burden on the community?
-> use the RATE (per 100,000 women 15-49)
```

> Key point: a maternal death is a death during pregnancy or within 42 days of its termination, from any cause related to or aggravated by the pregnancy, but not from accidental or incidental causes. A death from a road accident at 30 weeks is not a maternal death.

## Direct causes worldwide and in Pakistan

| Cause | Share, roughly |
|---|---|
| Haemorrhage, mostly postpartum | largest single cause |
| Hypertensive disorders, eclampsia | second |
| Sepsis | third |
| Obstructed labour | significant |
| Unsafe abortion | significant and under-reported |

These are the targets of emergency obstetric care, which is why the proportion of births with a skilled attendant and access to caesarean section are the key process indicators.', '{"0": "Using women of reproductive age as the denominator gives the maternal mortality **rate**, not the ratio, and the point of the ratio is precisely that it is independent of fertility.\n\n**Would be correct if** the question had asked for the maternal mortality rate and given the number of women aged 15-49 in the district.", "1": "Total births including stillbirths is not the standard denominator. The convention is live births, both because live births are more completely registered and for international comparability. 24/12,180 x 100,000 is about 197, which is why this option is tempting.\n\n**Would be correct if** you were calculating the perinatal mortality rate, where stillbirths appear in both numerator and denominator.", "2": "Leaving the figure as 24 per 12,000 is arithmetically the same proportion but is not how the indicator is reported. Standardising to 100,000 live births is what makes districts and countries comparable.\n\n**Would be correct if** you were simply reporting raw numbers in a local audit rather than the formal indicator.", "4": "Maternal deaths are rare events, so a percentage would be a long string of decimal places and would obscure differences. 100,000 is chosen to give a readable whole number.\n\n**Would be correct if** the event were common, as with case fatality from a severe illness, where percentages are the natural unit."}'),
  ('CMD-0032', 'Community Medicine', 'Maternal and child health', 'Antenatal care', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'WHO''s 2016 recommendations on antenatal care replaced the earlier four-visit focused model. How many antenatal contacts are now recommended for a woman with an uncomplicated pregnancy, and what was the principal reason for the change?', '["Four contacts, because trials showed four were as good as more and the recommendation was reaffirmed", "Twelve contacts, one per month, to match high-income practice", "Eight contacts, because the four-visit model was associated with higher perinatal mortality and fewer contacts limited opportunities for detection and counselling", "Six contacts, chosen as a compromise that health systems could afford", "Two contacts, in the first and third trimesters only, because the second trimester is low risk"]', 2, 2, '## What changed and why

The 2016 model calls for a minimum of **eight contacts**: one in the first trimester, two in the second, and five in the third.

| Timing | Contacts |
|---|---|
| First trimester | 1 (by 12 weeks) |
| Second trimester | 2 (20 and 26 weeks) |
| Third trimester | 5 (30, 34, 36, 38, 40 weeks) |

The earlier four-visit focused model was adopted in the 1990s on evidence that it gave outcomes no worse than more frequent visits. Later analysis showed a **small but consistent excess of perinatal deaths** with reduced-visit schedules, and women themselves reported dissatisfaction with so few contacts. The weight of third-trimester contacts reflects where risk concentrates: pre-eclampsia, growth restriction, malpresentation and the onset of labour.

The word "contact" was chosen deliberately in place of "visit", to signal an active connection that may happen at a facility, in the community or through outreach, rather than a passive attendance.

```flow
1st trimester: confirm, date, screen, start iron/folate, TT
-> 2nd: growth, BP, urine, anaemia, counselling
-> 3rd (five contacts): BP and proteinuria, growth, presentation,
   birth preparedness, danger signs, breastfeeding
```

> Key point: raising the number of contacts only helps if each contact does something. The content, blood pressure and urine for pre-eclampsia, haemoglobin, fundal height, tetanus toxoid, iron and folic acid, and counselling on danger signs, is what reduces deaths.

## Core content of each contact

| Element | Purpose |
|---|---|
| Blood pressure and urine protein | detect pre-eclampsia |
| Haemoglobin | detect anaemia |
| Fundal height, later presentation | growth and malposition |
| Tetanus toxoid per schedule | prevent neonatal tetanus |
| Iron and folic acid daily | anaemia, neural tube defects |
| Danger signs, birth plan | reach care in time |', '{"0": "Four visits was the previous focused antenatal care model, which WHO explicitly superseded in 2016. The recommendation was not reaffirmed; it was replaced.\n\n**Would be correct if** the question asked what the pre-2016 WHO focused antenatal care model recommended.", "1": "Monthly visits through pregnancy, then fortnightly and weekly, is traditional high-income practice, but WHO''s recommendation is framed as a minimum of eight contacts, not twelve, and is not a copy of high-income schedules.\n\n**Would be correct if** the question asked about the conventional schedule in a well-resourced private obstetric practice.", "3": "Six is not a WHO figure. The recommendation was derived from evidence on outcomes and on women''s experience, not negotiated as an affordability compromise.\n\n**Would be correct if** a national programme had chosen six as its own interim target while scaling up, which is a policy choice, not the WHO recommendation.", "4": "Two contacts would miss the entire window in which pre-eclampsia, anaemia and growth restriction are detectable and treatable. The second trimester is also when fundal height, anaemia and syphilis screening results are acted on.\n\n**Would be correct if** nothing: no model recommends two contacts. Even the minimum in the most constrained settings is four."}'),
  ('CMD-0033', 'Community Medicine', 'Maternal and child health', 'Expanded Programme on Immunisation', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A mother brings her 9-month-old daughter to an EPI centre in Pakistan. The child''s card shows she received BCG and the birth dose of oral polio vaccine, and the 6-week, 10-week and 14-week visits were all completed. Which vaccines are due at this visit under the national schedule?', '["The fourth dose of pentavalent vaccine and a booster of oral polio vaccine", "Measles-containing vaccine (second dose) only", "Measles-containing vaccine (first dose) and typhoid conjugate vaccine", "BCG repeat and inactivated polio vaccine", "Rotavirus vaccine third dose and pneumococcal fourth dose"]', 2, 2, '## The Pakistan EPI schedule

| Age | Vaccines |
|---|---|
| Birth | BCG, OPV-0, (hepatitis B birth dose) |
| 6 weeks | Pentavalent-1 (DTP-HepB-Hib), OPV-1, IPV-1, PCV-1, Rota-1 |
| 10 weeks | Pentavalent-2, OPV-2, PCV-2, Rota-2 |
| 14 weeks | Pentavalent-3, OPV-3, IPV-2, PCV-3 |
| 9 months | **Measles-1, typhoid conjugate vaccine** |
| 15 months | Measles-2 |

At 9 months the due vaccines are the first dose of measles-containing vaccine and typhoid conjugate vaccine, which Pakistan introduced into routine EPI after the extensively drug-resistant typhoid outbreaks.

```flow
9 months
-> maternal measles antibody has waned
-> measles vaccine now takes
-> second dose at 15 months covers primary failures
```

> Key point: measles is given at 9 months in countries where measles still circulates, because waiting for the better seroconversion of 12 months leaves infants exposed during their most dangerous months. The trade-off is a higher primary failure rate, which is why a second dose is essential.

## Why the child has had no fourth pentavalent dose

The primary series is three doses at 6, 10 and 14 weeks. There is no fourth dose in the Pakistani schedule at 9 months.

| Vaccine | Doses in the national schedule |
|---|---|
| Pentavalent | 3 (6, 10, 14 weeks) |
| OPV | birth plus 3 |
| IPV | 2 (6 and 14 weeks) |
| PCV | 3 |
| Rotavirus | 2 |
| Measles | 2 (9 and 15 months) |
| TCV | 1 (9 months) |', '{"0": "The Pakistani primary series is three doses of pentavalent vaccine at 6, 10 and 14 weeks, all of which this child has had. There is no fourth dose at 9 months in the national schedule.\n\n**Would be correct if** the schedule in question included a DTP booster in the second year, as some countries'' schedules do at 18 months.", "1": "The second dose of measles vaccine is due at 15 months, not 9 months, and this child has had no measles dose at all, so it is the first dose that is due.\n\n**Would be correct if** the child were 15 months old with a documented 9-month measles dose.", "3": "BCG is given once at birth and is not repeated, whatever the scar status, under the current policy. Both IPV doses, at 6 and 14 weeks, have already been given with the completed visits.\n\n**Would be correct if** the child had never received BCG and were still under one year, where a single catch-up dose is given.", "4": "Rotavirus vaccine is a two-dose schedule in Pakistan, at 6 and 10 weeks, and PCV is three doses finishing at 14 weeks. Both courses are already complete, and rotavirus vaccine should not be started or continued beyond the recommended upper age limit.\n\n**Would be correct if** the child were 10 weeks old and due the second rotavirus dose with the second PCV dose."}'),
  ('CMD-0034', 'Community Medicine', 'Maternal and child health', 'Child survival interventions', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 2-year-old child in a village is brought with three days of watery diarrhoea, no vomiting, and is alert, drinking eagerly, with normal skin turgor and moist eyes. What does the IMCI classification call for, and what should the mother be given?', '["Some dehydration; give ORS 75 mL per kg over four hours at the health facility", "Severe dehydration; refer urgently for intravenous Ringer lactate", "No dehydration; give a course of oral ciprofloxacin and an antimotility agent", "No dehydration; treat at home with low-osmolarity ORS, zinc for 14 days and continued feeding", "Some dehydration; withhold food for 24 hours to rest the bowel, then reintroduce milk"]', 3, 3, '## IMCI dehydration assessment

| Signs | Classification | Plan |
|---|---|---|
| Two of: lethargic or unconscious, sunken eyes, not able to drink, very slow skin pinch | **severe dehydration** | Plan C: IV fluid |
| Two of: restless or irritable, sunken eyes, drinks eagerly / thirsty, slow skin pinch | **some dehydration** | Plan B: ORS 75 mL/kg over 4 h |
| Not enough signs for either | **no dehydration** | Plan A: home treatment |

This child is alert, has moist eyes and normal turgor, and drinks eagerly in the ordinary way rather than thirstily. Fewer than two signs are present, so this is **no dehydration**, and Plan A applies.

## Plan A: the four rules of home treatment

```flow
1. Give extra fluid: ORS, plus home fluids
   under 2 years: 50-100 mL after each loose stool
   2 years and over: 100-200 mL after each loose stool
2. Give zinc: 20 mg daily for 14 days (10 mg if under 6 months)
3. Continue feeding, including breastfeeding
4. Return at once if: unable to drink, becomes sicker,
   blood in stool, fever, or persistent vomiting
```

> Key point: zinc for 14 days shortens the episode by about a quarter, reduces stool volume, and cuts the risk of further diarrhoea for the next two to three months. It is given to every child with diarrhoea, whatever the hydration state.

## Why low-osmolarity ORS

| Formulation | Osmolarity |
|---|---|
| Old WHO ORS | 311 mOsm/L |
| Low-osmolarity ORS | 245 mOsm/L |

The lower osmolarity reduces stool output, reduces vomiting and reduces the need for unscheduled intravenous fluid, because it avoids the osmotic load that drew water into the gut lumen. Sodium-glucose cotransport in the enterocyte is the mechanism that makes oral rehydration work at all, and it is preserved in cholera and in rotavirus alike.', '{"0": "Plan B requires two of the signs of some dehydration. This child has none of them, so giving 75 mL/kg of ORS over four hours under supervision is more than is needed and keeps the family at the facility unnecessarily.\n\n**Would be correct if** the child were irritable with sunken eyes, or thirsty with a slow skin pinch, which would be two signs and therefore some dehydration.", "1": "Severe dehydration requires two of lethargy, sunken eyes, inability to drink and a very slow skin pinch. An alert child drinking normally with moist eyes has none.\n\n**Would be correct if** the child were lethargic with very slow skin pinch, where Plan C with intravenous Ringer lactate, 100 mL/kg, is lifesaving.", "2": "Antibiotics are not given for acute watery diarrhoea without blood, because most cases are viral and antibiotics add resistance and cost without benefit. Antimotility agents such as loperamide are contraindicated in young children: they can cause ileus, mask fluid loss and have caused deaths.\n\n**Would be correct if** the stool contained blood, where dysentery is treated with ciprofloxacin, or in suspected cholera with severe dehydration, where an antibiotic shortens shedding, but never with an antimotility drug.", "4": "Withholding food is actively harmful. Continued feeding maintains enterocyte nutrition and reduces the duration of diarrhoea and the risk of malnutrition, and lactose is tolerated by the great majority of children.\n\n**Would be correct if** nothing in modern practice. Even in persistent diarrhoea the approach is to modify the diet, not to starve the child."}'),
  ('CMD-0035', 'Community Medicine', 'Maternal and child health', 'Breastfeeding and infant nutrition', 'easy', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A mother of a healthy 4-month-old exclusively breastfed infant in a hot district asks whether she should start giving water, since the weather is very hot. What advice is correct and why?', '["Give boiled cooled water twice daily, because insensible losses exceed what breast milk can replace in hot weather", "Start diluted cow''s milk, which has a higher water content than breast milk", "No additional water is needed; breast milk supplies all the fluid required even in hot climates, and water displaces milk and carries infection risk", "Start complementary feeding now, since exclusive breastfeeding is recommended for four months", "Give oral rehydration solution daily as a preventive measure in hot weather"]', 2, 2, '## The physiology

Breast milk is about 87% water, and a breastfed infant feeding on demand regulates intake to need. Studies in hot, dry climates have shown that exclusively breastfed infants maintain normal urine osmolality and specific gravity without supplementary water.

Giving water does three harmful things:

| Harm | Mechanism |
|---|---|
| Displaces milk | small stomach fills with nutrient-free fluid, energy and protein intake falls |
| Reduces supply | less suckling means less prolactin and oxytocin, so milk production declines |
| Introduces infection | water and its vessel are a leading route for diarrhoeal pathogens |
| Risk of hyponatraemia | large volumes of free water in a young infant |

```flow
Water offered
-> infant takes less milk
-> less stimulation of the breast
-> supply falls
-> more water offered
-> faltering growth
```

> Key point: exclusive breastfeeding means breast milk only, with no water, other liquids or solids, apart from medicines, oral rehydration solution and vitamin or mineral drops. It is recommended for the first **six months**.

## The schedule

| Age | Feeding |
|---|---|
| 0-6 months | exclusive breastfeeding, on demand, including night feeds |
| 6 months | begin complementary feeding, continue breastfeeding |
| 6-8 months | 2-3 meals a day plus breast milk |
| 9-23 months | 3-4 meals plus 1-2 snacks, continue breastfeeding |
| To 24 months and beyond | continue breastfeeding |

## Benefits worth repeating to the mother

Fewer diarrhoeal and respiratory infections, protection against otitis media, lower risk of later obesity and type 2 diabetes, better cognitive outcomes, and for the mother: lactational amenorrhoea with birth spacing, faster involution and a lower lifetime risk of breast and ovarian cancer.', '{"0": "This is a widespread belief but the evidence is against it. Infants exclusively breastfed in hot climates have been shown to maintain normal hydration, and the harms of supplementary water are real.\n\n**Would be correct if** the infant were formula fed and the formula were being over-concentrated, where the renal solute load genuinely demands attention, although the answer there is correct dilution, not added water.", "1": "Cow''s milk is unsuitable before 12 months: it has too much protein and solute for the infant kidney, too little iron, and causes occult gastrointestinal blood loss. Diluting it only adds water while reducing already poor nutrition.\n\n**Would be correct if** nothing before 12 months. After one year, unmodified cow''s milk is an acceptable part of a varied diet.", "3": "Exclusive breastfeeding is recommended for six months, not four. Starting complementary foods at four months brings forward infection risk and displaces breast milk without nutritional gain in a healthy term infant.\n\n**Would be correct if** the infant were six months old, where complementary feeding should begin.", "4": "Oral rehydration solution is a treatment for established fluid loss, not a prophylactic drink. Giving it to a well infant adds a sodium and glucose load with no benefit and displaces milk.\n\n**Would be correct if** the infant had diarrhoea, where ORS is given after each loose stool alongside continued breastfeeding."}'),
  ('CMD-0036', 'Community Medicine', 'Health systems', 'Primary health care', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'The Alma-Ata Declaration of 1978 set out the principles of primary health care. Which of the following is one of its defining principles, rather than a feature of conventional hospital-centred care?', '["Community participation in planning and delivering services", "Concentration of specialists at tertiary referral centres", "Reliance on advanced diagnostic technology at the first point of contact", "Fee-for-service payment at the point of use", "Vertical disease-specific programmes run independently of general services"]', 0, 0, '## The pillars of primary health care

| Principle | What it means |
|---|---|
| Equitable distribution | services reach the rural poor, not only cities |
| **Community participation** | people share in planning, delivery and oversight |
| Intersectoral coordination | health depends on water, food, education, housing |
| Appropriate technology | affordable, acceptable, maintainable locally |
| Health promotion and prevention | not only cure |

Community participation is the principle that most sharply distinguishes primary health care from conventional care, because it changes who decides. The lady health worker programme in Pakistan is the clearest local embodiment: workers selected by and resident in the community they serve.

```flow
Alma-Ata 1978
-> "Health for All by the year 2000"
-> primary health care as the route
-> eight essential elements (ELEMENTS)
```

## The eight essential elements

| Element |
|---|
| Health education |
| Nutrition and food supply |
| Safe water and basic sanitation |
| Maternal and child health including family planning |
| Immunisation against the major infectious diseases |
| Prevention and control of locally endemic diseases |
| Appropriate treatment of common diseases and injuries |
| Provision of essential drugs |

Mental health and dental care were added later.

> Key point: Alma-Ata was renewed by the Astana Declaration of 2018, which reaffirmed primary health care as the foundation of universal health coverage, with more emphasis on empowered people, multisectoral action and primary care as the first contact.

## Levels of care in Pakistan

| Level | Facility | Population served, roughly |
|---|---|---|
| Primary | basic health unit | 10,000-25,000 |
| Primary | rural health centre | 25,000-100,000 |
| Secondary | tehsil / district headquarters hospital | district |
| Tertiary | teaching hospital | division or province |', '{"1": "Concentrating specialists in tertiary centres is the hallmark of the hospital-centred model that Alma-Ata was reacting against, because it draws resources away from the services most people need most often.\n\n**Would be correct if** the question asked which feature characterises the conventional biomedical, hospital-based model of care.", "2": "Alma-Ata''s principle is **appropriate** technology: affordable, locally maintainable and acceptable. Advanced diagnostics at first contact is the opposite, and it is unsustainable in a basic health unit.\n\n**Would be correct if** the question were about the equipment profile of a tertiary referral hospital.", "3": "Fees at the point of use are a barrier to the equitable access that Alma-Ata demanded, and out-of-pocket payment is the main driver of catastrophic health expenditure and impoverishment.\n\n**Would be correct if** the question asked which financing mechanism most obstructs universal health coverage.", "4": "Vertical programmes deliver one disease intervention through their own structures. They can achieve a great deal quickly, as smallpox eradication showed, but they fragment services and leave no general capacity behind, which is why primary health care favours horizontal integration or a diagonal approach.\n\n**Would be correct if** the question asked which programme design characterised the malaria eradication era of the 1950s and 1960s."}'),
  ('CMD-0037', 'Community Medicine', 'Health systems', 'Health financing', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In Pakistan, out-of-pocket payment accounts for a large share of total health expenditure. Which consequence is the most direct and characteristic result of heavy reliance on out-of-pocket financing?', '["Overuse of preventive services, because people pay for check-ups they do not need", "A fall in the number of private providers, since households cannot pay them", "Reduced antimicrobial resistance, because people cannot afford antibiotics", "Improved efficiency, since paying patients choose the cheapest effective provider", "Catastrophic health expenditure that pushes households into poverty and makes people delay or forgo needed care"]', 0, 4, '## Why out-of-pocket payment is the worst way to finance health care

Illness is unpredictable and sometimes very expensive. Paying at the point of use means the sick pay most, at the moment they can least afford it, and there is no pooling of risk.

| Financing mechanism | Risk pooling | Equity |
|---|---|---|
| General taxation | wide | highest |
| Social health insurance | wide within scheme | high |
| Private insurance | within scheme, risk-rated | moderate to low |
| Community-based insurance | narrow | moderate |
| Out-of-pocket | **none** | lowest |

```flow
Illness strikes
-> must pay at the counter
-> either forgo care (unmet need)
-> or sell assets / borrow (impoverishment)
-> catastrophic health expenditure
```

Catastrophic health expenditure is conventionally defined as out-of-pocket spending above 10% of household consumption, or above 40% of household capacity to pay after food.

> Key point: the two faces of out-of-pocket financing are **financial catastrophe for those who pay** and **unmet need for those who cannot**. Measuring only the first underestimates the harm, because the poorest simply stay away.

## The route out

Universal health coverage asks three questions: who is covered, which services are covered, and what share of the cost is covered. Progress means moving from out-of-pocket payment toward prepayment and pooling. Pakistan''s main instrument has been a social health protection scheme providing inpatient cover to eligible households, which reduces the catastrophic cost of hospital care but leaves outpatient drugs, the largest single component of household spending, largely uncovered.', '{"0": "Out-of-pocket payment suppresses preventive care rather than encouraging it, because prevention has no immediate symptom to force payment. Preventive services are exactly what is forgone first.\n\n**Would be correct if** a scheme paid providers fee-for-service with full insurance cover and no gatekeeping, where supplier-induced demand and over-investigation genuinely occur.", "1": "The opposite happens. Out-of-pocket payment is what sustains a large, often unregulated private sector, because providers are paid directly by patients with little oversight of quality or price.\n\n**Would be correct if** the question asked what happens to private provision when a well-funded free public service is established.", "2": "Out-of-pocket payment worsens antimicrobial resistance rather than reducing it. Patients buy a few days of antibiotic over the counter, the amount they can afford rather than the full course, which is precisely the sub-therapeutic exposure that selects resistance.\n\n**Would be correct if** the limiting factor were prescription control, where restricting over-the-counter sale does reduce inappropriate use.", "3": "The efficiency argument assumes informed consumers choosing between priced alternatives. Health care defeats that assumption: the patient cannot judge quality, information is asymmetric, demand is urgent and inelastic, and the provider decides what is needed.\n\n**Would be correct if** health care behaved like an ordinary consumer good with comparable products and unhurried, informed choice."}'),
  ('CMD-0038', 'Community Medicine', 'Health systems', 'Health management information', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district health officer notices that the District Health Information System shows a measles vaccination coverage of 112% in one union council. What is the most likely explanation, and what should be checked first?', '["The numerator is wrong because measles vaccine cannot be given twice, so doses have been invented", "Coverage above 100% is impossible and the data should be deleted from the system", "Herd immunity has exceeded 100%, which is expected once transmission stops", "The denominator is wrong: the population estimate for the target age group is too low, so check the catchment population estimate against the latest census projections", "The vaccine wastage factor has been added to the coverage figure"]', 3, 3, '## Coverage is a fraction, so look at both parts

Coverage = doses given to the target group, divided by the estimated size of the target group, times 100.

A figure above 100% means one of these:

| Cause | Where the error lies |
|---|---|
| Target population underestimated | denominator |
| Children from outside the catchment vaccinated there | numerator |
| Doses outside the target age counted in | numerator |
| Double counting, or tally sheets added twice | numerator |
| Doses issued recorded as doses given | numerator |

In practice the **denominator is the usual culprit**, because union council population estimates are projected from an old census with assumed growth rates and take no account of migration. A periurban union council receiving internal migrants will have a real child population far above its projected one.

```flow
Coverage over 100%
-> check denominator first: census projection, growth rate, age fraction
-> then check numerator: catchment leakage, age eligibility, double counting
-> triangulate with a coverage survey (LQAS or cluster)
```

> Key point: administrative coverage is only as good as its denominator. Where it looks implausible, validate it against an independent household survey rather than adjusting the figure to look sensible.

## Attributes of a good information system

| Attribute | Meaning |
|---|---|
| Completeness | all facilities reporting, all months |
| Timeliness | reports arrive in time to act |
| Accuracy | the number matches the register |
| Consistency | internally coherent, no impossible values |
| Usefulness | actually used for local decisions |

A system that collects data no one uses will not be accurate, because the people filling the forms get nothing back. Feedback to the reporting facility is what sustains data quality.', '{"0": "The schedule does include two measles doses, at 9 and 15 months, so a second dose is entirely legitimate. More importantly, assuming fabrication before checking the denominator is the wrong order of investigation.\n\n**Would be correct if** an audit of tally sheets against vaccine stock showed doses recorded with no corresponding vials used, which is genuine falsification.", "1": "Coverage above 100% is a common and informative finding, not an impossible one, and deleting it destroys the evidence of a denominator problem that will affect every other indicator in the same union council.\n\n**Would be correct if** nothing. Implausible values should be flagged and investigated, never silently removed.", "2": "Herd immunity is a proportion of a population and cannot exceed 100% either. It also describes immunity in a population, not doses administered, so it has no bearing on an administrative coverage figure.\n\n**Would be correct if** the question asked what proportion of a population must be immune to interrupt measles transmission, which is roughly 92-95% given its high basic reproduction number.", "4": "Wastage is calculated as part of vaccine forecasting and is reported separately. It is not added to coverage, and if doses issued were being reported as doses given, that would be a numerator error of a different kind.\n\n**Would be correct if** the indicator in question were vaccine utilisation or the wastage rate, where the relationship between doses issued and doses administered is exactly what is being measured."}'),
  ('CMD-0039', 'Community Medicine', 'Health systems', 'Hospital infection control', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A tertiary hospital wants to reduce its rate of central line-associated bloodstream infection. Which single intervention, applied as part of an insertion bundle, has the strongest evidence of effect, and what makes bundles work?', '["Routine replacement of the central line every 72 hours", "Systemic antibiotic prophylaxis for the duration of the line", "Daily blood cultures from the line to detect infection early", "Hand hygiene with maximal sterile barrier precautions and chlorhexidine skin preparation, applied together with a checklist so that every element is done every time", "Applying antibiotic ointment to the insertion site daily"]', 3, 3, '## What a bundle is, and why it works

A bundle is a small set of evidence-based practices applied **together, every time, with measured compliance**. The power is not in any single element but in reliability: a process done 95% of the time rather than 70% of the time produces most of the benefit.

The central line insertion bundle:

| Element |
|---|
| Hand hygiene |
| Maximal sterile barrier precautions (cap, mask, sterile gown, gloves, full drape) |
| Chlorhexidine-alcohol skin antisepsis |
| Optimal site selection (avoid femoral in adults) |
| Daily review of line necessity, with prompt removal |

```flow
Checklist at the bedside
-> any team member may stop the procedure
-> every element documented
-> compliance measured and fed back
-> CLABSI rate falls
```

> Key point: the "daily review of line necessity" element often gives the largest single gain, because the safest central line is the one that has already been removed. Device days are the denominator of the infection rate.

## Measuring it properly

CLABSI rate = infections divided by central line days, times 1,000. Using admissions or patient days as the denominator makes units with sicker patients look worse for no reason; device days adjust for exposure.

## Hand hygiene: the five moments

| Moment |
|---|
| Before touching a patient |
| Before a clean or aseptic procedure |
| After body fluid exposure risk |
| After touching a patient |
| After touching patient surroundings |

Alcohol-based handrub is preferred except when hands are visibly soiled, or in *Clostridioides difficile* and norovirus outbreaks, where soap and water are needed because spores and non-enveloped viruses resist alcohol.', '{"0": "Scheduled routine replacement of central lines does not reduce infection and increases mechanical complications and the risk of introducing organisms at each new insertion. Lines are replaced for a reason, not on a timetable.\n\n**Would be correct if** the device were a peripheral intravenous cannula in some protocols, although even there replacement on clinical indication is now favoured over routine 72-hour change.", "1": "Systemic antibiotic prophylaxis for the life of a line is not recommended. It selects resistant organisms and *Candida*, exposes the patient to drug toxicity, and does not reliably prevent catheter-related infection.\n\n**Would be correct if** the question concerned antimicrobial-impregnated catheters or antibiotic lock solutions in selected high-risk long-term lines, which are a different and narrowly indicated intervention.", "2": "Blood cultures are a diagnostic test, not a preventive measure, and routine surveillance cultures from the line generate contaminants and unnecessary treatment. Cultures are taken when infection is suspected clinically.\n\n**Would be correct if** the aim were diagnosis in a patient with fever and no other source, where paired peripheral and line cultures with differential time to positivity are useful.", "4": "Antibiotic ointment at the insertion site promotes resistance and fungal colonisation and is not part of any bundle. Chlorhexidine-impregnated dressings, which are different, have some evidence in selected settings.\n\n**Would be correct if** the question were about mupirocin for nasal decolonisation of *Staphylococcus aureus* before cardiac or orthopaedic surgery, a quite separate and evidence-based practice."}'),
  ('CMD-0040', 'Community Medicine', 'Health systems', 'Disaster management', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Severe flooding displaces 40,000 people in a riverine district. A camp is established. In the first two weeks, which single public health measure will prevent the largest number of deaths?', '["Safe water supply with excreta disposal", "Mass typhoid vaccination of the whole camp population", "Distribution of insecticide-treated bed nets", "Screening every resident for non-communicable disease", "Setting up a surgical theatre for trauma cases"]', 0, 0, '## Priorities in the acute phase

The classic causes of excess death in a displaced population are diarrhoeal disease, measles, acute respiratory infection, malaria where endemic, and malnutrition. Of these, **diarrhoeal disease dominates in a flood-displaced camp**, because the water source and the excreta disposal have both failed at once.

| Priority | Target |
|---|---|
| 1. Water and sanitation | 15-20 L per person per day minimum; one latrine per 20 people |
| 2. Food and nutrition | 2,100 kcal per person per day; screen and treat acute malnutrition |
| 3. Measles vaccination with vitamin A | 6 months to 15 years, regardless of history |
| 4. Shelter and site planning | 3.5 m2 per person covered, drainage, spacing |
| 5. Case management | ORS corners, ARI, malaria; standard protocols |
| 6. Surveillance | immediate reporting of cholera, measles, AWD, bloody diarrhoea |

```flow
Flood
-> water sources contaminated with faeces
-> crowding
-> explosive diarrhoea / cholera outbreak
-> deaths within days
=> water + sanitation first
```

> Key point: the sequence is water and sanitation, then food, then measles vaccination. Measles immunisation is the one vaccination campaign that belongs in the acute phase, because case fatality in a crowded, malnourished camp can reach 10-20%.

## Indicators to watch

| Indicator | Alarm level |
|---|---|
| Crude mortality rate | above 1 per 10,000 per day signals an emergency out of control |
| Under-5 mortality rate | above 2 per 10,000 per day |
| Litres of water per person per day | below 15 |
| Persons per latrine | above 20 |', '{"1": "Typhoid conjugate vaccine has a place where typhoid is known to be circulating and transmission is established, and an oral cholera vaccine campaign is a recognised adjunct in cholera-prone settings, but no vaccine substitutes for clean water and latrines, and campaigns take time to organise and to confer protection.\n\n**Would be correct if** safe water and sanitation were already in place and surveillance showed typhoid transmission in the camp, where vaccination would be a reasonable addition.", "2": "Bed nets matter greatly where malaria is endemic and standing floodwater will breed *Anopheles*, so this belongs in the response, but the mosquito-borne rise comes weeks later, after the rains, while diarrhoeal deaths begin within days.\n\n**Would be correct if** the question asked which measure prevents the most deaths in the weeks to months following a flood in a malaria-endemic area.", "3": "Continuity of care for hypertension, diabetes and other chronic disease genuinely matters in protracted displacement and is now part of good practice, but mass screening of 40,000 people in the first fortnight consumes exactly the staff needed for water, sanitation and case management.\n\n**Would be correct if** the camp had become a long-term settlement, where chronic disease care is a major and often neglected need.", "4": "Floods, unlike earthquakes, produce relatively few surgical casualties. Earthquakes crush and trap; floods drown and then sicken. A surgical theatre would stand largely idle while a cholera outbreak ran.\n\n**Would be correct if** the disaster were an earthquake or a building collapse, where the first 72 hours are dominated by crush injury, fractures and the need for surgical and renal support."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0021' AND 'CMD-0040';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
