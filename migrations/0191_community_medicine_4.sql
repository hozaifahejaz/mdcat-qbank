-- PGET Paper I and FCPS Part 1: Community Medicine, Nutrition, 20 questions (CMD-0061 to CMD-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0061', 'Community Medicine', 'Nutrition', 'Iron deficiency anaemia', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A national survey finds that 52% of pregnant women in a province are anaemic. Iron and folic acid tablets are supplied free at every antenatal clinic, yet adherence surveys show only 30% of women take them for the recommended duration. Which measure is most likely to raise adherence?', '["Doubling the daily dose so that a shorter course suffices", "Switching from oral iron to a single intravenous iron infusion for all pregnant women", "Replacing the tablets with a multivitamin syrup", "Advising women to take the tablets with tea to improve palatability", "Counselling women about the side effects and how to manage them, with follow-up at each antenatal contact"]', 0, 4, '## The real barrier is side effects, not supply

| Barrier to adherence | Frequency |
|---|---|
| Gastrointestinal side effects: nausea, epigastric pain, constipation, black stools | commonest |
| Belief that a large baby is dangerous, so "blood tonics" are refused | common |
| Forgetting, no reminder | common |
| Stock-outs | variable |
| Fear that iron harms the baby | common |

Women stop because the tablets make them feel worse than the anaemia does. Counselling that explains the black stool is harmless, advises taking the tablet after food if nausea is troublesome, and addresses constipation, turns a frightening experience into a tolerable one.

```flow
Woman given tablets without explanation
-> nausea, black stool
-> assumes harm
-> stops
=> counselling + follow-up + addressing side effects
```

> Key point: supply is necessary but not sufficient. For every supplementation programme, the three questions are: are the tablets there, are they given, and are they taken. The third is where most programmes fail, and it is answered by counselling, not by logistics.

## The standard regimen in pregnancy

| Setting | Regimen |
|---|---|
| Prevention, anaemia prevalence 40% or more | 60 mg elemental iron + 400 micrograms folic acid daily |
| Treatment of established anaemia | 120 mg elemental iron daily, review at 4 weeks |
| Intermittent alternative where daily is not tolerated | 120 mg iron + 2.8 mg folic acid weekly |

## What helps and hinders absorption

| Enhances | Inhibits |
|---|---|
| Vitamin C, citrus with the meal | tea and coffee (tannins) |
| Meat, fish (haem iron) | calcium, milk, antacids |
| Empty stomach | phytates in cereals and pulses |

Note the implication for diet counselling: the roti-and-tea pattern is close to the worst combination for iron absorption, so advising that tea be taken an hour away from meals is a cheap and effective message.

## Why folic acid is given with iron

Folate deficiency causes a macrocytic anaemia and, far more importantly, neural tube defects. Because the neural tube closes by day 28, folic acid has to be on board before conception, which is why fortification of flour complements supplementation rather than being replaced by it.', '{"0": "Doubling the dose increases gastrointestinal side effects, which are dose related, so adherence would fall further. Iron absorption is also saturable, and high doses raise hepcidin for up to 48 hours, which paradoxically reduces absorption of the next dose.\n\n**Would be correct if** the woman had established anaemia rather than being on prophylaxis, where 120 mg daily is the treatment dose, but even then the answer to poor adherence is not more drug.", "1": "Intravenous iron has a real place in pregnancy, for severe anaemia in the later weeks or where oral iron has failed or is not tolerated. Giving it to every pregnant woman is unaffordable, needs supervised infusion facilities, and carries a small risk of hypersensitivity.\n\n**Would be correct if** a woman had severe anaemia in the third trimester with intolerance of or failure to respond to oral iron.", "2": "A multivitamin syrup contains too little elemental iron to prevent or treat anaemia, costs more per dose of iron delivered, and is bulkier to distribute.\n\n**Would be correct if** the deficiency were of multiple micronutrients in a context where multiple micronutrient supplements have been shown to improve birth outcomes, but the iron dose must still be adequate.", "3": "Tea contains tannins that bind non-haem iron and markedly reduce its absorption. This is the opposite of correct advice.\n\n**Would be correct if** the drink were orange juice or another source of vitamin C, which enhances absorption of non-haem iron several fold."}'),
  ('CMD-0062', 'Community Medicine', 'Nutrition', 'Balanced diet and energy requirements', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In planning a diet for a family, which distribution of total daily energy between the macronutrients corresponds to the generally recommended balanced diet?', '["Carbohydrate 30%, fat 50%, protein 20%", "Carbohydrate 55-65%, fat 20-30%, protein 10-15%", "Carbohydrate 80%, fat 10%, protein 10%", "Carbohydrate 45%, fat 15%, protein 40%", "Carbohydrate 65%, fat 5%, protein 30%"]', 1, 1, '## The recommended distribution

| Macronutrient | Share of total energy | Energy yield |
|---|---|---|
| Carbohydrate | 55-65% | 4 kcal/g |
| Fat | 20-30% (saturated under 10%) | 9 kcal/g |
| Protein | 10-15% | 4 kcal/g |

Alcohol, where consumed, yields 7 kcal/g and contributes nothing else.

> Key point: protein requirement is modest, roughly 0.8 to 1 g per kg body weight per day for an adult, rising in pregnancy, lactation, growth and recovery from illness. The common belief that more protein is always better is not supported, and excess is simply deaminated and used as energy.

## Why each band has the limits it does

| Limit | Reason |
|---|---|
| Fat not above 30% | energy density promotes obesity; saturated fat raises LDL |
| Saturated fat under 10%, trans fat near zero | cardiovascular risk |
| Free sugars under 10%, ideally under 5% | dental caries, obesity |
| Carbohydrate mostly complex, with 25-30 g fibre | glycaemic control, bowel health |
| Protein 10-15% | sufficient for nitrogen balance without excess |

```flow
Total energy requirement
= basal metabolic rate
x physical activity level
+ additions for growth, pregnancy, lactation, illness
```

| Group | Approximate daily energy |
|---|---|
| Adult man, moderate work | 2,700-3,000 kcal |
| Adult woman, moderate work | 2,200-2,300 kcal |
| Pregnancy, second and third trimesters | +300-350 kcal |
| Lactation, first 6 months | +600 kcal |

## Protein quality

Biological value depends on the pattern of essential amino acids. Egg and milk protein are the reference. Cereal protein is limiting in lysine, pulse protein in methionine, so the traditional combination of roti with daal is **mutually supplementary** and yields a protein quality far above either alone. This is a practical and affordable message for a vegetarian or near-vegetarian diet.', '{"0": "Fat at 50% of energy far exceeds the 20-30% band and would deliver an energy-dense diet promoting obesity and dyslipidaemia, while carbohydrate at 30% is below the level that supports habitual activity in most populations.\n\n**Would be correct if** the diet were a therapeutic ketogenic diet for refractory epilepsy, which deliberately inverts the normal distribution under supervision.", "2": "Carbohydrate at 80% with fat at only 10% risks inadequate intake of essential fatty acids and of the fat-soluble vitamins A, D, E and K, which need dietary fat for absorption. It is also the pattern of a cereal-dominated poverty diet, associated with micronutrient deficiency.\n\n**Would be correct if** describing the actual intake pattern of a very poor household dependent on wheat, which is a problem to correct rather than a recommendation.", "3": "Protein at 40% of energy is far above requirement, places a nitrogen load on liver and kidney, and is unaffordable for most families. Fat at 15% is also at the low end for essential fatty acid sufficiency.\n\n**Would be correct if** nothing in population dietary guidance; even high-protein therapeutic diets rarely reach this share.", "4": "Fat at 5% of energy is below the minimum needed for essential fatty acids and fat-soluble vitamin absorption, and protein at 30% is twice what is required. The combination is neither achievable with ordinary foods nor desirable.\n\n**Would be correct if** nothing: no recognised guideline recommends this pattern."}'),
  ('CMD-0063', 'Community Medicine', 'Nutrition', 'Obesity and overweight', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 44-year-old Pakistani man has a body mass index of 24.5 kg/m2 and a waist circumference of 96 cm. His fasting glucose is 6.2 mmol/L and triglycerides are raised. Using the cut-offs appropriate to South Asian populations, how should his weight status be classified?', '["Normal weight, since his BMI is below 25", "Overweight with central obesity, since Asian cut-offs are lower than the standard WHO cut-offs", "Obese class I, since his waist circumference exceeds 94 cm", "Underweight, since BMI should be adjusted upward for South Asians", "Normal weight with no metabolic risk, since BMI is the only validated measure"]', 1, 1, '## Why the cut-offs differ for South Asians

At any given BMI, South Asians have a higher percentage body fat, more visceral and hepatic fat, less skeletal muscle, and greater insulin resistance than Europeans. The consequence is that cardiometabolic risk begins at a lower BMI, so the thresholds are lowered.

| Category | WHO general | Asian / South Asian |
|---|---|---|
| Underweight | under 18.5 | under 18.5 |
| Normal | 18.5-24.9 | **18.5-22.9** |
| Overweight | 25.0-29.9 | **23.0-27.4** |
| Obese | 30.0 and above | **27.5 and above** |

| Central obesity, waist circumference | General | South Asian |
|---|---|---|
| Men | 102 cm | **90 cm** |
| Women | 88 cm | **80 cm** |

At a BMI of 24.5 he is **overweight** on Asian cut-offs, and at 96 cm his waist exceeds the 90 cm threshold, so he has **central obesity** as well.

```flow
South Asian phenotype
-> more visceral + hepatic fat at same BMI
-> insulin resistance, dyslipidaemia, low adiponectin
-> type 2 diabetes and coronary disease at lower BMI and younger age
```

> Key point: waist circumference adds information that BMI cannot provide, because BMI cannot distinguish fat from muscle or central from peripheral fat. A man with a normal BMI and a large waist, sometimes called the thin-outside-fat-inside pattern, carries substantial risk, and his raised fasting glucose and triglycerides confirm it.

## He meets criteria for the metabolic syndrome

| Component | Threshold |
|---|---|
| Central obesity | waist 90 cm or more (South Asian men) |
| Raised triglycerides | 1.7 mmol/L or more |
| Low HDL cholesterol | under 1.03 mmol/L in men |
| Raised blood pressure | 130/85 mmHg or more |
| Raised fasting glucose | 5.6 mmol/L or more |

Central obesity plus any two others makes the diagnosis by the IDF definition. He already has central obesity, raised triglycerides and impaired fasting glucose.', '{"0": "Using 25 as the threshold applies the European cut-off to a South Asian man, which is exactly the error the Asian cut-offs were created to prevent. His raised glucose and triglycerides are the clinical evidence that he is not metabolically normal.\n\n**Would be correct if** he were of European ancestry, where a BMI of 24.5 falls in the normal band, although his waist would still indicate central obesity on the 102 cm threshold only if larger.", "2": "Waist circumference is a measure of **central** obesity and is not used to assign BMI categories. Class I obesity in a South Asian begins at a BMI of 27.5, which he has not reached.\n\n**Would be correct if** his BMI were 27.5 to 32.4, which would place him in obese class I on Asian cut-offs.", "3": "The adjustment runs downward, not upward, because South Asians carry more fat at a given BMI. Underweight remains below 18.5 in all populations.\n\n**Would be correct if** nothing: no guideline raises the BMI thresholds for South Asians.", "4": "BMI is useful but limited, and the claim that it is the only validated measure is wrong: waist circumference, waist-to-height ratio and waist-to-hip ratio all predict cardiometabolic risk, and in South Asians they add materially to BMI. His biochemistry already shows metabolic risk.\n\n**Would be correct if** nothing: the premise of the option is factually incorrect."}'),
  ('CMD-0064', 'Community Medicine', 'Nutrition', 'Nutrition surveillance and surveys', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a community survey, 38% of children under five have a height-for-age z-score below -2, while only 7% have a weight-for-height z-score below -2. What does this pattern indicate about the district''s nutritional problem?', '["An acute food crisis is under way and emergency feeding is the priority", "The measurements are inconsistent and the survey should be repeated", "Chronic undernutrition over years is the dominant problem, with relatively little current acute food shortage", "The children are genetically short and no nutritional problem exists", "Overnutrition is emerging, since wasting is low"]', 2, 2, '## Reading the two indices

| Index | z-score below -2 means | Reflects |
|---|---|---|
| Height-for-age | **stunting** | chronic, cumulative deprivation over months to years |
| Weight-for-height | **wasting** | acute, recent weight loss or failure to gain |
| Weight-for-age | underweight | a mixture of both |

38% stunting with only 7% wasting is the signature of **long-standing chronic undernutrition** in a population not currently in acute crisis. It is the typical pattern across much of rural South Asia.

```flow
Repeated infection + inadequate complementary feeding
+ poor maternal nutrition + poor water and sanitation
-> linear growth faltering from about 6 months
-> STUNTING (irreversible after about 2 years)
```

| Stunting prevalence | WHO severity |
|---|---|
| under 2.5% | very low |
| 2.5-9.9% | low |
| 10-19.9% | medium |
| 20-29.9% | high |
| 30% or more | **very high** |

At 38% this district is in the very high category, which is a public health emergency of a slow kind.

> Key point: stunting is largely irreversible after about 24 months, and it carries lifelong consequences: lower cognitive attainment, reduced school performance, lower adult earnings, and in girls a greater chance of obstructed labour and of bearing a low-birth-weight infant, which propagates the cycle. This is why intervention is concentrated on the **first 1,000 days**, from conception to the second birthday.

## What reduces stunting

| Window | Intervention |
|---|---|
| Pre-conception and pregnancy | maternal nutrition, iron and folic acid, birth spacing |
| 0-6 months | exclusive breastfeeding |
| 6-24 months | adequate, diverse, frequent complementary feeding |
| Throughout | water, sanitation, hygiene; immunisation; prompt treatment of illness; deworming |

The nutrition-sensitive sectors, water and sanitation, female education, agriculture and social protection, matter at least as much as the nutrition-specific interventions, which is the intersectoral argument at the heart of primary health care.', '{"0": "Wasting is the index that signals acute crisis, and 7% is in the medium range rather than the emergency range of 15% or more. Emergency feeding programmes are triggered by wasting, not by stunting.\n\n**Would be correct if** wasting were 15% or above, or 10-14% with aggravating factors, which would indicate a nutritional emergency.", "1": "The two indices measure different things and routinely diverge. High stunting with low wasting is the expected pattern in chronic poverty, not an internal contradiction.\n\n**Would be correct if** the data contained impossible values, such as more children below -3 than below -2, which would indicate a data error.", "3": "The WHO growth standards were derived from children of six countries, including India, raised in conditions that support optimal growth, and they show that children of all ethnic groups grow similarly when fed and cared for adequately. Population short stature of this degree is a marker of deprivation, not of genes.\n\n**Would be correct if** nothing: this reasoning has been repeatedly tested and rejected.", "4": "Low wasting does not indicate overnutrition, and stunting and overweight commonly coexist in the same population and even the same child, the double burden of malnutrition. Stunted children are at higher, not lower, risk of later obesity and diabetes.\n\n**Would be correct if** the survey had found a high prevalence of weight-for-height above +2, which is how overweight is identified in under-fives."}'),
  ('CMD-0065', 'Community Medicine', 'Nutrition', 'Food hygiene and food safety', 'easy', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A food-safety inspector trains street food vendors. Which single practice, if adopted, will prevent the greatest number of food-borne illnesses in a hot climate?', '["Washing all raw vegetables in tap water before sale", "Covering food with a cloth to keep flies off", "Adding extra chilli and spices, which have antibacterial properties", "Serving food on disposable plates rather than washed crockery", "Keeping cooked food above 60 degrees Celsius or below 5 degrees Celsius, so it never sits in the danger zone"]', 0, 4, '## The temperature danger zone

Most bacterial food poisoning results not from contamination alone but from **contamination followed by multiplication**. Between 5 and 60 degrees Celsius, mesophilic pathogens double roughly every 20 minutes at the upper end of the range.

| Temperature | Effect on bacteria |
|---|---|
| Above 75 degrees C (core) | killed during cooking |
| 60-75 degrees C | survive but do not multiply; safe holding |
| **5-60 degrees C** | **danger zone: rapid multiplication** |
| 0-5 degrees C | multiplication very slow |
| Below -18 degrees C | dormant, not killed |

```flow
Food cooked properly (safe)
-> left at 35 degrees C ambient for 4 hours
-> 10 bacteria become millions
-> infective dose reached
=> HOLD HOT or HOLD COLD, never in between
```

A single organism of *Staphylococcus aureus* or *Bacillus cereus* also produces **preformed toxin** during this period, and that toxin is heat stable: reheating the food kills the bacteria but the illness still follows. This is why temperature control cannot be replaced by reheating.

> Key point: in a 40 degree Pakistani summer, the danger zone is the ambient temperature. Time and temperature control is therefore the single highest-yield intervention for street food.

## WHO''s five keys to safer food

| Key |
|---|
| Keep clean |
| Separate raw and cooked |
| Cook thoroughly |
| **Keep food at safe temperatures** |
| Use safe water and raw materials |

## Why vendors need more than instruction

| Barrier | What is needed |
|---|---|
| No running water | a water point or covered storage with a tap |
| No refrigeration | insulated hot-holding, smaller batches cooked more often |
| No waste disposal | municipal collection |
| No handwashing facility | soap and water at the stall |

Enforcement without providing the means fails, which is why food safety is a municipal infrastructure question as much as a behavioural one.', '{"0": "Washing raw vegetables is worth doing and removes some soil and surface organisms, but washing in water of uncertain quality can add contamination, and it does nothing about multiplication in cooked food standing in the heat.\n\n**Would be correct if** the illnesses in question were from salad items eaten raw, where washing in safe water, ideally with a disinfectant rinse, is the relevant step.", "1": "A cloth cover excludes flies, which genuinely carry pathogens mechanically on their feet and mouthparts, so this is useful. But it also traps heat and moisture, and it does not stop bacteria already in the food from multiplying.\n\n**Would be correct if** the question asked how to reduce mechanical vector transmission at an open stall.", "2": "Some spices do have mild antimicrobial activity in laboratory conditions, but the concentrations in food are nowhere near sufficient to prevent bacterial growth or to inactivate preformed toxin. Relying on it is dangerous.\n\n**Would be correct if** nothing: this is a folk belief, not a food safety measure.", "3": "Disposable plates remove the risk from inadequately washed crockery, which matters where water is scarce, and they help. But the plate is a minor route compared with multiplication in the food itself, and disposables add a waste problem.\n\n**Would be correct if** the specific outbreak were traced to crockery washed in contaminated standing water."}'),
  ('CMD-0066', 'Community Medicine', 'Environmental and occupational health', 'Noise-induced hearing loss', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 38-year-old man has worked for 15 years in a textile weaving shed where the noise level is 95 dB(A) for an eight-hour shift. Audiometry shows a bilateral sensorineural notch. At which frequency is the notch characteristically deepest, and what is the single most effective control measure?', '["500 Hz; issuing earplugs to all workers", "8,000 Hz; annual audiometric screening to detect loss early", "250 Hz; rotating workers between noisy and quiet areas", "4,000 Hz; engineering control to reduce noise at source, such as enclosure or damping of the machinery", "2,000 Hz; prescribing a hearing aid"]', 3, 3, '## The 4 kHz notch

Noise-induced hearing loss characteristically produces a dip centred on **4,000 Hz**, with partial recovery at 8,000 Hz, giving the notched audiogram.

| Why 4 kHz | Mechanism |
|---|---|
| Resonance of the external auditory canal amplifies sound around 3-4 kHz | greater energy delivered |
| The corresponding region of the basal cochlea is relatively poorly vascularised | more vulnerable |
| Outer hair cells there are damaged first | high-frequency loss |

Because speech energy is concentrated below 4 kHz, the worker does not notice early loss. By the time conversation becomes difficult, the damage is permanent: outer hair cells do not regenerate.

```flow
95 dB(A) for 8 hours daily
-> temporary threshold shift (recovers overnight at first)
-> repeated exposure
-> permanent threshold shift
-> 4 kHz notch
-> spreads to speech frequencies
```

## The hierarchy of control

| Rank | Control | Example in a weaving shed |
|---|---|---|
| 1 | Elimination or substitution | quieter loom technology |
| 2 | **Engineering** | enclosure, damping, vibration isolation, maintenance, barriers |
| 3 | Administrative | limiting exposure time, rotation, restricting access |
| 4 | Personal protective equipment | earplugs, earmuffs |

Engineering control protects every worker all the time without depending on anyone''s compliance. Personal protection is last because it must be correctly fitted, consistently worn and maintained, and its real-world attenuation is far below its laboratory rating.

> Key point: the permissible exposure is 85 dB(A) over eight hours, and because the scale is logarithmic each 3 dB rise halves the permitted time. 95 dB(A) therefore permits well under an hour, so this shed exceeds the limit by a wide margin.

| Level dB(A) | Permitted duration (3 dB exchange rate) |
|---|---|
| 85 | 8 hours |
| 88 | 4 hours |
| 91 | 2 hours |
| 94 | 1 hour |
| 97 | 30 minutes |

## Prevention programme components

| Component |
|---|
| Noise survey and mapping |
| Engineering control, then administrative, then PPE |
| Pre-placement and periodic audiometry |
| Worker education on the irreversibility of the loss |
| Removal from exposure if progressive loss is documented |', '{"0": "500 Hz is a speech frequency and is affected late, not first. Earplugs are useful but sit at the bottom of the control hierarchy, because their effectiveness depends on correct and continuous use.\n\n**Would be correct if** the question asked which frequency is affected in the late stage of untreated noise exposure, or what the last-resort control is.", "1": "8,000 Hz usually shows partial recovery, which is exactly what creates the notch shape rather than a simple downward slope. Audiometric screening detects damage that has already occurred: it is secondary prevention, not control.\n\n**Would be correct if** the question asked how to detect early loss and remove a worker before it reaches the speech frequencies, where periodic audiometry is the right answer.", "2": "250 Hz is a low frequency, affected only in advanced disease. Job rotation is an administrative control that spreads exposure across more workers rather than reducing total dose, so it is a weak measure.\n\n**Would be correct if** the question concerned conductive hearing loss from middle ear disease, which affects low frequencies first.", "4": "2,000 Hz is affected later as the notch widens. A hearing aid is rehabilitation of established loss, which is tertiary prevention and does not restore the lost discrimination, since the problem is sensorineural with recruitment and poor speech-in-noise performance.\n\n**Would be correct if** the question asked how to manage a worker with established, disabling hearing loss."}'),
  ('CMD-0067', 'Community Medicine', 'Environmental and occupational health', 'Housing and health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A family of eight lives in two rooms with a combined floor area of 28 square metres and a single small window. The children have repeated acute respiratory infections. Which feature of this housing most directly explains the pattern of illness, and what is the accepted standard it violates?', '["The window size alone; the standard requires glazing equal to one tenth of floor area, and nothing else matters", "Dampness; respiratory infection is caused by mould spores rather than by transmission between people", "Lack of piped water; respiratory infection is water borne", "Absence of a separate kitchen; respiratory infection is caused by food contamination", "Overcrowding; the accepted standard is a minimum floor area per person and a limit on persons per room, with adequate ventilation"]', 0, 4, '## Overcrowding and droplet transmission

Respiratory pathogens spread by droplets and short-range aerosols. Crowding raises the number of susceptible contacts per infected person and shortens the distance between them, so it raises the effective reproduction number of every respiratory infection in the household: respiratory syncytial virus, influenza, pneumococcus, measles and tuberculosis.

| Standard | Requirement |
|---|---|
| Floor area | not less than about 9-11 square metres per person, varying by national code |
| Persons per room | over 2 persons per room is generally taken as overcrowding |
| Window area | at least one tenth of floor area, openable |
| Air changes | 2-3 per hour minimum |
| Separate kitchen and sanitary facility | required |

This household has 3.5 square metres per person and four persons per room, so it is severely overcrowded, and a single small window cannot provide the air changes needed.

```flow
Overcrowding
-> more contacts, shorter distance, poor ventilation
-> higher droplet transmission
-> repeated ARI, and raised TB risk
-> plus psychological stress, poor sleep, no space for study
```

> Key point: overcrowding is the housing factor most consistently linked to respiratory and other communicable disease. It also mediates the link between poverty and tuberculosis, which is why TB incidence falls with improved housing even before any specific intervention.

## Other housing hazards and what they cause

| Hazard | Health effect |
|---|---|
| Indoor solid fuel smoke | ARI in children, COPD and cataract in women, low birth weight |
| Damp and mould | asthma, allergic rhinitis, exacerbation of respiratory disease |
| Inadequate sanitation | diarrhoeal disease, helminths, hepatitis A and E |
| Lead paint, lead pipes | lead poisoning in children |
| Poor lighting, unguarded stairs, open fires | burns, falls, injury |
| Vector harbourage | malaria, dengue, leishmaniasis, Chagas |

## Healthful housing: the standard elements

Safe and adequate water supply, sanitary excreta disposal, protection against vectors and rodents, adequate space and separation to limit crowding, protection from noise, adequate light and ventilation, and safe structure.', '{"0": "Window area is one of the requirements, and inadequate glazing does contribute to poor ventilation and light, but singling it out while denying that anything else matters misses the central problem of persons per room and floor area per person.\n\n**Would be correct if** the household were small and the only deficiency were daylight, where the one-tenth rule would be the relevant standard.", "1": "Damp and mould genuinely cause and exacerbate respiratory disease, particularly asthma and allergic disease, so this is not a foolish answer. But the claim that respiratory **infection** is caused by mould rather than person-to-person transmission is wrong, and no dampness is described.\n\n**Would be correct if** the children had asthma or allergic rhinitis in a visibly damp dwelling, where mould exposure would be the leading explanation.", "2": "Piped water matters enormously for diarrhoeal disease, trachoma and hygiene generally, but respiratory infection is not water borne.\n\n**Would be correct if** the illness pattern were diarrhoeal disease or skin and eye infection, where water quantity and quality are decisive.", "3": "A separate kitchen matters for two real reasons: it reduces exposure to cooking smoke in the living and sleeping space, and it reduces burn injury to children. Food contamination causes gastrointestinal illness, not respiratory infection.\n\n**Would be correct if** the question concerned household air pollution from biomass cooking, where cooking inside the living space is a major cause of childhood pneumonia."}'),
  ('CMD-0068', 'Community Medicine', 'Environmental and occupational health', 'Vector control', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A city faces recurrent dengue outbreaks. Entomological surveys show high larval indices in domestic water containers, discarded tyres and rooftop tanks. Which control strategy addresses the biology of the vector most directly?', '["Weekly fogging with a space spray throughout the city during the transmission season", "Indoor residual spraying of all house walls twice a year", "Mass distribution of long-lasting insecticidal bed nets", "Source reduction: eliminating and covering domestic water-holding containers, supported by community participation", "Larvivorous fish in the municipal drainage channels"]', 3, 3, '## Match the control to the vector''s biology

*Aedes aegypti* differs from *Anopheles* in almost every way that matters for control.

| Feature | *Aedes aegypti* | *Anopheles* |
|---|---|---|
| Breeding site | **clean water in artificial containers** | natural water bodies, paddy, ponds |
| Biting time | daytime, especially early morning and late afternoon | night |
| Resting | indoors, on dark surfaces low down, and outdoors | typically on walls indoors |
| Flight range | short, under 100-200 m | up to kilometres |
| Eggs | desiccation-resistant, survive dry months in container walls | not desiccation-resistant |

Because it breeds in household containers within metres of where people live, **source reduction is the definitive measure**: empty, cover, scrub or dispose of every container. The short flight range means a household that clears its own containers protects itself, which makes community participation genuinely effective rather than merely rhetorical.

```flow
Rooftop tanks, drums, flower pot trays, tyres, coolers
-> Aedes larvae
=> empty and scrub weekly, cover tanks, dispose of tyres
-> larval indices fall
-> transmission falls
```

| Index | Definition |
|---|---|
| House index | % of houses with larvae |
| Container index | % of containers with larvae |
| Breteau index | containers positive per 100 houses |

> Key point: fogging kills adults flying at the moment of application and has no residual effect. It is a reactive emergency measure during an outbreak, visible and politically attractive, but it does not interrupt transmission by itself, and the eggs in the containers hatch the next week.

## The full dengue control package

| Component |
|---|
| Source reduction with community mobilisation |
| Larviciding of containers that cannot be emptied (temephos, *Bacillus thuringiensis israelensis*) |
| Space spraying only as an outbreak response |
| Personal protection: repellents, long sleeves, screens, day-time nets for the sick |
| Surveillance: cases, serotypes, entomological indices |
| Clinical case management to prevent deaths from dengue shock |

The last point matters: with good fluid management, dengue case fatality falls below 1%, so clinical preparedness saves lives even when vector control fails.', '{"0": "Space fogging kills only the adults it contacts, has no residual action, needs repeating constantly, and penetrates poorly into the indoor spaces where *Aedes* rests. It is for outbreak response, not for control.\n\n**Would be correct if** an outbreak were already under way and the aim were to interrupt transmission quickly while source reduction was being organised.", "1": "Indoor residual spraying is designed around *Anopheles*, which rests on interior walls after feeding. *Aedes aegypti* rests on dark surfaces low down, in cupboards and under furniture, and often outdoors, so conventional wall spraying is far less effective, although targeted residual spraying of resting sites is being studied.\n\n**Would be correct if** the vector were an endophilic *Anopheles* in a malaria-endemic area.", "2": "Bed nets protect people asleep at night. *Aedes aegypti* bites during the day, so nets protect almost no one from dengue, with the exception of nets over a febrile patient to prevent them infecting mosquitoes, and over infants who nap.\n\n**Would be correct if** the disease were malaria or lymphatic filariasis, transmitted by night-biting mosquitoes.", "4": "Larvivorous fish such as *Gambusia* and *Poecilia* work well in permanent water bodies: wells, ponds, ornamental tanks. They cannot be put in the small, frequently emptied domestic containers where *Aedes* mostly breeds, so their role here is limited.\n\n**Would be correct if** the breeding sites were large permanent water bodies, as in some malaria and filariasis control settings."}'),
  ('CMD-0069', 'Community Medicine', 'Environmental and occupational health', 'Climate and health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'During a heatwave, an elderly man is brought in confused, with a core temperature of 41.2 degrees Celsius and hot dry skin. Which statement correctly distinguishes his condition and names the correct immediate priority?', '["This is heat exhaustion; oral rehydration solution and rest in the shade are sufficient", "This is heat cramp; salt replacement is the priority", "This is heat syncope; elevating the legs is the priority", "This is heat stroke, a medical emergency; immediate rapid cooling takes priority over all other measures", "This is a febrile illness; antipyretics should be given and the source of infection sought before cooling"]', 3, 3, '## Distinguishing the heat illnesses

| Condition | Core temperature | Mental state | Sweating | Management |
|---|---|---|---|---|
| Heat cramps | normal | normal | present | oral salt and fluid, rest |
| Heat syncope | normal or mildly raised | transient faint | present | lie flat, legs up, fluids |
| Heat exhaustion | up to about 40 degrees C | intact, may be irritable | **present, profuse** | shade, oral or IV fluids, rest |
| **Heat stroke** | **above 40 degrees C** | **altered: confusion, seizure, coma** | classically **absent** (hot dry skin) | **immediate aggressive cooling** |

Altered mental status with a core temperature above 40 degrees is heat stroke by definition, and it is a true emergency: mortality rises with every minute the temperature stays elevated, because the damage is direct thermal denaturation of protein, with endothelial injury, disseminated intravascular coagulation, rhabdomyolysis, acute kidney injury and hepatic necrosis.

```flow
Recognise: temp >40 + altered mental status
-> COOL FIRST, investigate later
-> remove clothing, cold water immersion if available
   (fastest), or evaporative cooling with mist + fans,
   ice packs to groin, axillae, neck
-> target about 38.5 degrees C, then stop to avoid overshoot
-> IV fluids, monitor K+, CK, creatinine, clotting
```

> Key point: antipyretics do not work in heat stroke. Paracetamol and NSAIDs lower a thermostat that has been **reset by pyrogens**; in heat stroke the hypothalamic set point is normal and the body is simply overwhelmed by heat load. They add hepatic and renal toxicity to an already injured liver and kidney.

## Who is at risk, and why

| Risk factor | Mechanism |
|---|---|
| Age over 65 | reduced thirst, reduced sweating, less cardiac reserve |
| Infants | high surface area to mass, dependent on carers |
| Chronic disease: cardiac, renal, psychiatric | reduced compensation |
| Drugs: anticholinergics, antipsychotics, diuretics, beta blockers | impaired sweating or volume depletion |
| Social isolation, top-floor dwelling, no fan | no escape from the heat |
| Outdoor manual work | exertional heat stroke in the young and fit |

## Population prevention

Heat action plans with early warning, cooling centres, public messaging, checking on isolated elderly people, rescheduling outdoor work, and longer term urban greening and reflective roofing to reduce the urban heat island. Pakistan''s experience of the 2015 Karachi heatwave, with over a thousand deaths, drove the adoption of such plans.', '{"0": "Heat exhaustion preserves mental status and sweating, with core temperature below about 40 degrees. Treating heat stroke as exhaustion delays the cooling that determines survival.\n\n**Would be correct if** he were alert with profuse sweating, headache and weakness at 39 degrees, where shade, rest and oral rehydration are indeed sufficient.", "1": "Heat cramps are painful muscle spasms, usually in the exercising limbs, with normal temperature and normal mentation. They are uncomfortable, not dangerous.\n\n**Would be correct if** a labourer had calf and abdominal cramps after heavy sweating, with a normal temperature.", "2": "Heat syncope is a transient faint from peripheral vasodilatation and relative hypovolaemia, with rapid recovery on lying down and a normal or near-normal core temperature.\n\n**Would be correct if** he had briefly fainted on standing in the heat and recovered fully within minutes.", "4": "Infection must certainly be considered, and heat stroke and sepsis can be hard to separate, but the temperature is above the range reached by ordinary fever and the skin is hot and dry rather than sweating. Delaying cooling to investigate, and relying on antipyretics, is the error that kills these patients.\n\n**Would be correct if** the temperature were 39 degrees with a clear infective focus and preserved consciousness, where antipyretics and treatment of the infection are appropriate."}'),
  ('CMD-0070', 'Community Medicine', 'Environmental and occupational health', 'Radiation protection', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A radiology department reviews its radiation protection. Which principle underlies the requirement that every examination be justified and that doses be kept as low as reasonably achievable, and what does it assume about the dose-response relationship for cancer?', '["The deterministic model, which assumes no effect occurs below a threshold dose", "The hormesis model, which assumes low doses are beneficial", "The linear no-threshold model, which assumes that stochastic risk rises in proportion to dose with no safe threshold", "The saturation model, which assumes risk plateaus above a certain dose", "The threshold model, which assumes risk begins only above 100 millisieverts"]', 2, 2, '## Two kinds of radiation effect

| | Deterministic | Stochastic |
|---|---|---|
| Examples | skin erythema, cataract, acute radiation syndrome, sterility | **cancer, heritable mutation** |
| Threshold | yes, a clear one | assumed **none** |
| Dose affects | severity | **probability** |
| Underlying event | cell killing in large numbers | a single mutagenic event in one cell |

Radiation protection against stochastic effects is built on the **linear no-threshold** model: the probability of cancer is taken to rise linearly with dose, with no dose so small that it carries zero risk. The consequence is that every dose must be justified, because there is no "free" exposure.

```flow
Linear no-threshold assumption
-> no safe dose
=> three principles of radiation protection:
   1. JUSTIFICATION: the examination must do more good than harm
   2. OPTIMISATION: ALARA, as low as reasonably achievable
   3. DOSE LIMITATION: statutory limits for workers and public
```

| Limit | Occupational | Public |
|---|---|---|
| Effective dose | 20 mSv/year averaged over 5 years, max 50 in any year | 1 mSv/year |
| Lens of the eye | 20 mSv/year | 15 mSv/year |
| Skin, hands and feet | 500 mSv/year | 50 mSv/year |

Note that dose **limits do not apply to patients**, because the examination is for their own benefit; patients are protected by justification and optimisation instead. This is a point routinely misunderstood.

> Key point: the linear no-threshold model is deliberately conservative. The evidence at very low doses is genuinely uncertain, and the model may overstate risk, but for a protection framework it is prudent to assume no threshold rather than to assume one that may not exist.

## Practical protection

| Principle | Application |
|---|---|
| Time | minimise fluoroscopy screening time |
| Distance | inverse square law: doubling distance quarters dose |
| Shielding | lead aprons, thyroid shields, lead glass, structural shielding |
| Collimation | irradiate only the region of interest |
| Technique | correct exposure factors, avoid repeats, use digital dose-reduction |
| Monitoring | film badge or TLD for every exposed worker |

## Typical effective doses, for perspective

| Examination | Approximate effective dose |
|---|---|
| Chest radiograph | 0.02 mSv |
| Abdominal radiograph | 0.7 mSv |
| CT head | 2 mSv |
| CT abdomen and pelvis | 10 mSv |
| Natural background, per year | 2-3 mSv |', '{"0": "The deterministic model is correct for tissue reactions such as erythema, cataract and acute radiation syndrome, where a threshold genuinely exists and severity rises with dose above it. It is not the basis of the justification and ALARA framework, which exists because of stochastic risk.\n\n**Would be correct if** the question asked which model governs skin injury during prolonged interventional fluoroscopy, where threshold doses for erythema and necrosis are the relevant concern.", "1": "Radiation hormesis, the proposition that very low doses stimulate repair and are net beneficial, has advocates but is not accepted as the basis for protection standards, and adopting it would remove the rationale for ALARA entirely.\n\n**Would be correct if** nothing in regulatory practice: no national or international body uses hormesis as its protection basis.", "3": "There is no saturation model in radiation protection. At high acute doses cell killing dominates and the cancer risk curve does bend, but this has no bearing on the diagnostic dose range or on the protection framework.\n\n**Would be correct if** nothing: this is not a recognised radiation protection model.", "4": "This option correctly reports that epidemiological evidence of excess cancer is most secure above about 100 mSv, which is a genuine and important fact. But a threshold at 100 mSv is not what protection standards assume; they extrapolate linearly below it precisely because a threshold cannot be demonstrated.\n\n**Would be correct if** the question asked above what dose the epidemiological evidence for excess cancer risk becomes statistically robust."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0071', 'Community Medicine', 'Maternal and child health', 'Family planning', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 26-year-old woman delivered three weeks ago and is exclusively breastfeeding. She wants reliable contraception but intends another child in about three years. Which method is most appropriate at this visit?', '["A progestogen-only method, such as the levonorgestrel intrauterine system, a progestogen implant or the progestogen-only pill", "A combined oral contraceptive pill started today", "Reliance on the lactational amenorrhoea method for the next two years", "A combined injectable contraceptive given monthly", "No method for six months, since breastfeeding provides complete protection"]', 0, 0, '## Why progestogen-only

Combined hormonal methods contain oestrogen, which reduces milk volume and is also prothrombotic in the early puerperium. Progestogen-only methods do neither.

| Method | Earliest start after delivery, breastfeeding |
|---|---|
| Progestogen-only pill, implant, DMPA | immediately, any time |
| Levonorgestrel IUS or copper IUD | within 48 hours, or from 4 weeks |
| Combined pill, patch, ring, combined injectable | **from 6 months** while breastfeeding |
| Male or female condom | immediately |
| Female or male sterilisation | immediately or at 6 weeks, if family complete |

At three weeks, with exclusive breastfeeding and a wish to space for three years, a long-acting reversible method is the best fit: the implant lasts 3 to 5 years and the levonorgestrel system 5 to 8, both are reversible, and neither depends on daily adherence.

```flow
Breastfeeding + wants spacing, not limiting
-> avoid oestrogen before 6 months
-> choose LARC: implant or IUS (or copper IUD)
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

Short birth intervals, under 24 months, raise the risk of preterm birth, low birth weight, small size for gestational age and neonatal and maternal death. WHO advises waiting at least 24 months after a live birth before the next conception. Contraception is therefore not only a matter of choice but a maternal and child survival intervention.', '{"1": "Oestrogen-containing methods reduce milk supply and add thrombotic risk in the early puerperium, so they are avoided before six months in a breastfeeding woman and before three weeks in anyone.\n\n**Would be correct if** she were not breastfeeding and were more than three weeks postpartum with no thrombotic risk factors.", "2": "The lactational amenorrhoea method is genuinely effective, about 98%, but only while **all three** conditions hold: amenorrhoea, fully or near-fully breastfeeding, and infant under six months. It cannot be relied on for two years, and by six months it has lapsed.\n\n**Would be correct if** she wanted temporary protection for the next few months while all three conditions were met, as a bridge to another method.", "3": "Combined injectable contraceptives contain oestrogen, so they carry the same objection as the combined pill in a breastfeeding woman before six months.\n\n**Would be correct if** she were six months or more postpartum, or not breastfeeding, and preferred a monthly injection.", "4": "Breastfeeding reduces fertility but does not abolish it, and protection is conditional, not complete. A woman relying on this and then supplementing feeds or resuming menses can conceive within weeks.\n\n**Would be correct if** nothing: no method provides complete protection, and this advice accounts for many unintended closely spaced pregnancies."}'),
  ('CMD-0072', 'Community Medicine', 'Maternal and child health', 'Neonatal care', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A baby is born at home at term, weighing 2.9 kg, and does not cry immediately. After drying and stimulation the baby is still not breathing at 60 seconds. What is the single most important next action?', '["Give chest compressions at a ratio of three compressions to one breath", "Begin positive pressure ventilation with a bag and mask on room air", "Give intramuscular adrenaline", "Suction the oropharynx and stomach thoroughly before anything else", "Wrap the baby warmly and transport immediately to the nearest hospital"]', 1, 1, '## The Golden Minute

Neonatal resuscitation is dominated by one fact: almost all babies who need help need **ventilation**, and almost none need drugs or compressions. The lungs are fluid filled at birth and must be aerated; once they are, the heart rate recovers.

```flow
Birth
-> dry, warm, position, clear airway if needed, stimulate (30 s)
-> not breathing or gasping?
-> START BAG AND MASK VENTILATION by 60 seconds
   ("the Golden Minute")
-> reassess heart rate after 30 s of effective ventilation
-> HR under 60 despite effective ventilation -> add compressions 3:1
-> still under 60 -> adrenaline, IV or via umbilical vein
```

| Step | Proportion of newborns needing it |
|---|---|
| Drying, warmth, stimulation | all |
| Bag and mask ventilation | about 3-6% |
| Chest compressions | under 0.1% |
| Drugs | about 0.01% |

> Key point: ventilation is begun on **room air** in term babies. Routine 100% oxygen increases oxidative stress and has been shown to delay the first breath and increase mortality compared with air. Oxygen is added only if saturation targets are not met with air.

## Why not the other steps first

Chest compressions in the presence of unaerated lungs circulate deoxygenated blood and are useless. Adrenaline in an unventilated baby cannot help. **The sequence matters more than the individual skills.**

## Signs of effective ventilation

| Sign |
|---|
| Visible chest rise |
| Rising heart rate: the single most reliable indicator |
| Improving tone and colour |
| Onset of spontaneous breathing |

If the chest does not rise, go through the corrective steps: reposition the head, check the mask seal, open the mouth, clear secretions, increase pressure.

## Essential newborn care for every baby

| Element |
|---|
| Delivery by a skilled attendant, clean practice |
| Immediate drying and warmth, skin-to-skin contact, delayed bathing |
| Delayed cord clamping, 1-3 minutes, with clean cord care |
| Initiation of breastfeeding within the first hour |
| Vitamin K, eye care, weighing |
| Recognition of danger signs and prompt referral |

Hypothermia, hypoglycaemia and infection are the three preventable causes of neonatal death that home care addresses, and skin-to-skin contact with early breastfeeding acts against all three.', '{"0": "Compressions are added only when the heart rate remains below 60 **after 30 seconds of effective ventilation**, which has not yet been attempted. Compressing an unaerated chest circulates blood that has not been oxygenated.\n\n**Would be correct if** the heart rate were still under 60 after half a minute of ventilation with visible chest rise.", "2": "Adrenaline sits at the very end of the algorithm, used only after effective ventilation and compressions have failed, and the preferred route is intravenous or umbilical venous, not intramuscular, because perfusion is poor.\n\n**Would be correct if** the heart rate remained under 60 despite effective ventilation and coordinated compressions, where adrenaline is given by the umbilical vein.", "3": "Routine deep suction is harmful: it delays ventilation, and pharyngeal stimulation can provoke vagal bradycardia and apnoea. Suction is performed only if the airway is visibly obstructed by secretions or meconium that prevent effective ventilation. Gastric suction has no place in resuscitation at all.\n\n**Would be correct if** thick meconium or blood were visibly obstructing the airway and preventing chest rise.", "4": "Transport without ventilation condemns the baby, since irreversible hypoxic injury develops within minutes and no facility is close enough. Warmth matters, but it does not substitute for breathing.\n\n**Would be correct if** the baby had been successfully resuscitated and needed referral for ongoing care, where warmth, airway and glucose during transport become the priorities."}'),
  ('CMD-0073', 'Community Medicine', 'Maternal and child health', 'Under-five mortality', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In Pakistan, roughly which proportion of under-five deaths occur in the neonatal period, and what is the practical implication for programme design?', '["About 5%; programmes should concentrate on diarrhoea and pneumonia in the second to fifth years", "About 90%; interventions after the first month have no further role", "About half; reducing under-five mortality further now depends mainly on improving care at and immediately after birth", "About 20%; the neonatal period is a minor contributor and skilled birth attendance is not a priority", "The proportion is unknown because neonatal deaths are never registered"]', 2, 2, '## Where under-five deaths now occur

| Period | Share of under-five deaths, roughly |
|---|---|
| Neonatal (0-27 days) | about **half**, and rising as a share |
| 1-59 months | about half |

The neonatal share has grown everywhere, not because neonatal mortality has risen but because deaths after the first month have fallen faster. Immunisation, oral rehydration, case management of pneumonia, vitamin A and insecticidal nets all act mainly after the neonatal period. The first 28 days have proved harder, because the interventions needed are facility-based and skill-based rather than commodity-based.

```flow
Post-neonatal deaths fall (vaccines, ORS, ACT, antibiotics)
-> neonatal deaths fall more slowly
=> neonatal share of under-five deaths rises
=> further progress requires intrapartum and newborn care
```

| Cause of neonatal death | Share |
|---|---|
| Prematurity and its complications | largest |
| Intrapartum-related (birth asphyxia) | second |
| Sepsis and pneumonia | third |
| Congenital anomalies | significant |
| Tetanus | now small where immunisation reaches |

> Key point: the day of birth is the most dangerous day of a person''s life, and roughly a third of neonatal deaths occur within the first 24 hours. The interventions that matter are therefore clustered around labour, delivery and the first day: skilled attendance, emergency obstetric and newborn care, resuscitation, thermal care, early breastfeeding, kangaroo mother care, and antibiotics for sepsis.

## The high-impact newborn interventions

| Intervention | Effect |
|---|---|
| Skilled attendance with emergency obstetric care | intrapartum deaths and stillbirths |
| Neonatal resuscitation with bag and mask | birth asphyxia deaths |
| Kangaroo mother care for low birth weight | mortality reduced by about a third |
| Early and exclusive breastfeeding | sepsis, hypoglycaemia, hypothermia |
| Chlorhexidine cord care where practice is unhygienic | omphalitis and sepsis |
| Antenatal corticosteroids for preterm labour, in facilities | respiratory distress syndrome |
| Injectable antibiotics for sepsis, including simplified community regimens | sepsis deaths |

## Relevant indicators

| Indicator | Definition |
|---|---|
| Neonatal mortality rate | deaths under 28 days per 1,000 live births |
| Perinatal mortality rate | stillbirths plus deaths in first week per 1,000 total births |
| Infant mortality rate | deaths under 1 year per 1,000 live births |
| Under-five mortality rate | probability of dying before 5, per 1,000 live births |
| Stillbirth rate | stillbirths per 1,000 total births |', '{"0": "5% would place the neonatal period as a trivial contributor, which has not been true anywhere for decades. Diarrhoea and pneumonia do remain important beyond the first month, but neglecting the neonatal half of deaths would stall progress.\n\n**Would be correct if** nothing: no country has a neonatal share this low.", "1": "90% overstates it, and the conclusion drawn is wrong in any case. Pneumonia, diarrhoea, malnutrition and measles continue to kill children well beyond the first month, and immunisation and case management remain essential.\n\n**Would be correct if** nothing: even in the lowest-mortality countries, where the neonatal share is highest, it does not reach 90%.", "3": "20% understates the neonatal share, and the inference that skilled birth attendance is not a priority is the opposite of what the data support. Skilled attendance at delivery is among the highest-impact interventions available.\n\n**Would be correct if** nothing: the neonatal share is around half, and it is the hardest half to reduce.", "4": "Vital registration in Pakistan is indeed incomplete, and early neonatal deaths are the most under-reported of all, so the concern is real. But the burden is estimated from demographic and health surveys using birth histories, so the proportion is known with reasonable confidence, and incomplete registration is not a reason to treat it as unknowable.\n\n**Would be correct if** the question asked why civil registration data alone cannot be used to measure neonatal mortality in Pakistan."}'),
  ('CMD-0074', 'Community Medicine', 'Maternal and child health', 'School health', 'easy', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A school health programme is being set up in a district. Which combination of activities forms the recognised core of a school health service?', '["Annual blood tests and chest radiographs for every pupil", "Compulsory daily sports for all pupils, with no other component", "Distribution of free textbooks and uniforms", "Periodic health appraisal of pupils and staff, a healthful school environment, health education, nutrition services, and first aid with referral", "Screening every pupil annually for diabetes and hypertension"]', 3, 3, '## The components of a school health service

| Component | Content |
|---|---|
| Health appraisal | periodic screening of pupils and teachers: vision, hearing, dental, growth, skin, posture, general examination |
| Healthful school environment | safe water, latrines by sex, handwashing, lighting, ventilation, seating, playground, safe food |
| Health education | hygiene, nutrition, oral health, puberty, injury prevention, tobacco and substance avoidance |
| Nutrition services | mid-day meal or supplementation where indicated, deworming, iron and folic acid |
| First aid and emergency care, with referral linkage | treatment of minor ailments, referral of detected problems |
| Mental health and counselling | increasingly recognised as core |
| Record keeping | a health record following the child |

```flow
School = a captive, reachable population at a formative age
-> screening finds correctable problems (refraction, hearing, dental, anaemia)
-> education forms lifelong habits
-> environment protects daily
-> referral closes the loop
```

> Key point: screening without a referral pathway is pointless. The commonest failure of school health programmes is a long list of detected refractive errors and dental caries with no arrangement for spectacles or treatment, so the correct emphasis is on the few conditions that are common, detectable and **correctable**.

## What is worth screening for in school children

| Condition | Why |
|---|---|
| Refractive error | common, easily missed, correctable, affects learning |
| Hearing impairment | affects learning and speech |
| Dental caries | very common, painful, preventable |
| Anaemia | affects attention and growth |
| Soil-transmitted helminths | prevalent, cheap to treat by mass deworming |
| Growth faltering, overweight | marker of nutrition problems |
| Skin infections: scabies, tinea, impetigo | common and transmissible |

## Why teachers are included

Teachers in daily contact with children can transmit tuberculosis and other infections, and their own health affects attendance and teaching. They are also the people who deliver most health education, so their training is part of the service.', '{"0": "Universal blood tests and radiographs are expensive, expose children to radiation with no established benefit, and would find almost nothing of value. Screening must be targeted at conditions that are common, detectable and treatable.\n\n**Would be correct if** nothing: no programme recommends routine chest radiography of asymptomatic schoolchildren.", "1": "Physical activity is genuinely valuable and belongs in a healthful school environment and in health education, but as the sole component it would omit screening, environment, nutrition and first aid.\n\n**Would be correct if** the question asked which single activity promotes fitness and reduces later cardiometabolic risk.", "2": "Free textbooks and uniforms reduce the cost barrier to schooling and so have real indirect health benefits through female education in particular, but they are an education intervention, not a school health service.\n\n**Would be correct if** the question asked which measures raise school enrolment and retention.", "4": "Diabetes and hypertension are rare in schoolchildren, so annual screening of all pupils would have a very low yield and a poor positive predictive value, generating false positives and anxiety. Prevention in this age group is about habits, not detection.\n\n**Would be correct if** the pupil population were selected for obesity or a strong family history, where targeted screening has some rationale."}'),
  ('CMD-0075', 'Community Medicine', 'Maternal and child health', 'Growth monitoring', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A mother brings her infant for monthly weighing. Over three consecutive visits the child''s weight has stayed almost exactly the same, although the plotted points are still above the third centile line. How should this be interpreted?', '["The child is normal, because the weight remains above the third centile", "The child is obese, since weight has stopped falling relative to the line", "The scale is faulty, since an infant''s weight cannot be static", "No conclusion can be drawn without a height measurement", "A flat growth curve indicates growth faltering and requires assessment, even though the weight is still within the normal band"]', 0, 4, '## The direction of the curve matters more than its position

A single weight tells you where the child sits in the population. **A series of weights tells you what is happening to that child**, which is the whole purpose of growth monitoring.

| Pattern | Interpretation |
|---|---|
| Rising parallel to the reference curves | growing normally |
| **Flat or falling** | growth faltering: act now |
| Rising steeply across centiles | catch-up, or excessive gain |
| Single low point, rising thereafter | probably a measurement or illness effect |

A healthy infant gains weight continuously: roughly 25-30 g per day in the first three months, doubling birth weight by about five months and tripling by one year. Three months of static weight is a marked deviation, whatever centile the child occupies, because a child who starts on the fiftieth centile and stops gaining will cross down to the third before anyone notices if only position is considered.

```flow
Flat curve
-> ask: feeding? illness? mother''s health? family food security?
-> examine: signs of infection, TB, HIV, congenital heart disease,
   coeliac-type malabsorption, oral thrush, cleft, neurological problem
-> assess the feed: frequency, technique, dilution, what else is given
-> act: counsel, treat, follow up in 2-4 weeks, refer if no response
```

> Key point: growth monitoring is only useful if it triggers action. Weighing a child monthly and writing the number down without interpreting the trend or counselling the mother, which is common in practice, consumes resources and achieves nothing. The curve is a conversation with the mother, not a record for the file.

## The common causes of faltering growth in infancy

| Category | Examples |
|---|---|
| Inadequate intake | poor breastfeeding technique or frequency, diluted formula, early or inappropriate complementary feeding, maternal illness or depression, food insecurity |
| Increased losses | diarrhoea, vomiting, malabsorption |
| Increased requirement | chronic infection, tuberculosis, HIV, congenital heart disease |
| Impaired utilisation | metabolic and genetic disorders |

In the Pakistani context, the commonest reasons are feeding practice and repeated infection, and tuberculosis must always be considered where a contact is known.', '{"0": "Judging growth by position alone is the classic error. The third centile is a statistical boundary, and 3% of healthy children sit below it, while a child crossing downward from a high centile can be in serious trouble long before reaching it.\n\n**Would be correct if** the weights were rising steadily along a line just above the third centile, which would describe a small but normally growing child.", "1": "Static weight is the opposite of excessive gain. Overweight in infancy would show as weight crossing **upward** across the centiles, with a raised weight-for-length.\n\n**Would be correct if** the curve were rising steeply across centile lines with a high weight-for-length.", "2": "A faulty scale should be excluded by checking calibration and by repeating the measurement, which is good practice. But static weight in an infant is a real and common clinical finding, not an impossibility, and assuming equipment error risks missing serious disease.\n\n**Would be correct if** the weights were wildly inconsistent between visits, or implausibly identical to the gram, which would suggest a recording rather than a growth problem.", "3": "Length adds valuable information and should be measured, since it distinguishes wasting from stunting and allows weight-for-length to be computed. But its absence does not prevent the interpretation that a flat weight curve requires assessment.\n\n**Would be correct if** the question asked how to distinguish acute wasting from chronic stunting, where length is essential."}'),
  ('CMD-0076', 'Community Medicine', 'Health systems', 'Human resources for health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A province has a surplus of doctors in its cities and vacant posts in rural basic health units. Which approach has the strongest evidence of improving retention of health workers in rural areas?', '["A package combining financial incentives with better housing, a working facility, supervision, career progression and locally recruited staff", "A compulsory rural bond enforced by withholding degrees", "Raising rural salaries alone by 10%", "Transferring urban doctors to rural posts for three months in rotation", "Training more doctors so that the surplus eventually spills into rural areas"]', 0, 0, '## Retention is multi-causal, so single measures fail

| Reason health workers avoid or leave rural posts | What addresses it |
|---|---|
| Low pay relative to urban private practice | financial incentives, allowances |
| Poor living conditions, no housing, no school for children | housing, education allowance, family support |
| Facility without drugs, equipment or electricity | functioning facility |
| Professional isolation, no supervision, no learning | supportive supervision, telemedicine links, CPD |
| No career prospect; rural service a dead end | preferential promotion, credit for further training |
| Personal and family ties elsewhere | recruit locally, train locally |
| Insecurity | security measures |

Evaluations consistently show that **bundled interventions work and isolated ones do not**, because a worker given more money in a facility with no medicines and no prospect of promotion still leaves.

```flow
Recruit from rural areas
-> train in or near rural settings, with rural curriculum content
-> deploy with housing + functioning facility + supervision
-> reward with allowance + career credit
=> retention
```

> Key point: where a worker comes from predicts where they will stay better than almost anything else. Recruiting students from rural districts and training them in decentralised sites is among the most effective long-term strategies, and it is why community midwife and lady health worker cadres, recruited from and resident in their own communities, achieve coverage that doctors do not.

## The mid-level and community cadres

| Cadre | Role |
|---|---|
| Lady health worker | household visits, family planning, growth monitoring, referral, health education |
| Community midwife | skilled attendance at normal delivery, antenatal and postnatal care |
| Vaccinator | EPI delivery, outreach |
| Dispenser, medical technician | facility support |

Task shifting to such cadres is a recognised response to physician maldistribution, and it works where they are trained, supplied, supervised, paid and linked to a referral system. Each of those five conditions is a common point of failure.

## Why counting is not enough

WHO''s threshold of roughly 4.45 doctors, nurses and midwives per 1,000 population for the health-related SDGs is a national average. A country can meet it while rural districts remain unserved, because the binding problem is **distribution**, not only number.', '{"1": "Compulsory service does place workers in rural posts for a period, and some countries use it, but coercion without support produces demoralised staff who leave the moment the obligation ends and often provide poor care in the interim. Withholding degrees is also legally and ethically fraught.\n\n**Would be correct if** the question asked which measure fills posts quickly in the short term, where mandatory service does achieve that narrow aim.", "2": "A 10% rise is unlikely to offset the income available in urban private practice, and money alone does not supply housing, equipment, supervision or a career. Financial incentives work as part of a package, not alone.\n\n**Would be correct if** pay were the only deficiency and the rural facility were otherwise well equipped, well supervised and attractive to live in.", "3": "Short rotations give no continuity of care, no relationship with the community, and no incentive for the rotating doctor to invest in the facility. Patients see a stranger each time, and chronic disease care in particular suffers.\n\n**Would be correct if** the aim were short-term outreach for a specific service such as a surgical or eye camp, where rotation is appropriate.", "4": "This is the trickle-down assumption, and it has repeatedly failed. Producing more doctors without changing distribution incentives increases urban concentration and emigration rather than filling rural posts, while consuming large amounts of training resource.\n\n**Would be correct if** nothing: the historical evidence from many countries is against it."}'),
  ('CMD-0077', 'Community Medicine', 'Health systems', 'Essential medicines', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'What is the defining principle of an essential medicines list, and what is its main practical benefit to a district health system?', '["A list of all medicines licensed in the country, so that prescribers know what is legally available", "A limited list of medicines selected to satisfy the priority health needs of the population, which simplifies procurement, training, storage and prescribing quality", "A list of the newest medicines, so that patients receive the most advanced therapy", "A list of medicines that are free of charge, regardless of clinical need", "A list of brand-name medicines approved for government purchase"]', 1, 1, '## The concept

An essential medicines list is a **limited** list, selected with regard to:

| Selection criterion |
|---|
| Public health relevance: the diseases that actually occur |
| Evidence of efficacy and safety |
| Comparative cost-effectiveness |
| Suitability: stability, storage requirements, available formulations |
| Preference for single compounds over combinations, unless the combination is justified |
| Generic names, not brands |

## Why limiting the list helps

```flow
Few medicines
-> larger volumes of each
-> better prices, simpler tendering
-> simpler storage and stock management, fewer stock-outs
-> staff become familiar with a smaller set
-> fewer prescribing and dispensing errors
-> standard treatment guidelines possible
```

| Benefit | Mechanism |
|---|---|
| Lower cost | bulk purchase, generic competition |
| Fewer stock-outs | fewer items to forecast and manage |
| Better prescribing | familiarity, guidelines, training focused |
| Quality assurance | fewer products to test and inspect |
| Rational use | irrational combinations excluded from the list |

> Key point: an essential medicines list is a selection tool, not a restriction on what a patient may receive. It defines what the public system guarantees to have available, and it is paired with standard treatment guidelines, which say what to use for each condition. The two together are the backbone of rational drug use.

## The components of rational drug use

| Element |
|---|
| The right medicine for the clinical condition |
| In the right dose, by the right route, for the right duration |
| At the lowest cost to the patient and the system |
| With correct dispensing and adequate information to the patient |

| Common irrational practices | Consequence |
|---|---|
| Antibiotics for viral upper respiratory infection | resistance, cost, side effects |
| Injections where oral would do | blood-borne infection, cost |
| Polypharmacy | interactions, poor adherence |
| Under-dosing or short courses | treatment failure, resistance |
| Prescribing by brand | higher cost to the patient |

## The drug management cycle

Selection, procurement, distribution, use, each supported by management information, financing, human resources and legislation. A failure at any point empties the shelves, which is why the essential list is only the first step.', '{"0": "A list of everything licensed is a drug register or formulary of the market, which is the opposite of an essential list. Its length is precisely the problem that selection solves: thousands of products, many duplicative or irrational combinations.\n\n**Would be correct if** the question asked what a national drug registry or pharmacopoeia contains.", "2": "Newness is not a selection criterion and is often a reason for caution, since a new medicine is more expensive, less well characterised in safety terms, and rarely better than an established alternative. Evidence and cost-effectiveness decide inclusion.\n\n**Would be correct if** a new medicine were genuinely more effective, safer or cheaper, in which case it would be added on those grounds, not because it is new.", "3": "Whether medicines are provided free is a financing decision, separate from selection. Many countries have essential lists with partial cost recovery or co-payment.\n\n**Would be correct if** the question asked about a scheme providing free medicines at the point of care, which is a financing arrangement built on top of an essential list.", "4": "Essential lists use **generic** international non-proprietary names precisely to allow competitive tendering and substitution between manufacturers. Specifying brands raises cost and ties procurement to single suppliers.\n\n**Would be correct if** nothing: brand specification contradicts the central logic of the essential medicines concept."}'),
  ('CMD-0078', 'Community Medicine', 'Health systems', 'Quality and evaluation of health services', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A programme is evaluated using Donabedian''s framework. A reviewer reports that 85% of basic health units have a functioning cold chain, 60% of children receive all doses on time, and measles incidence has fallen by 40%. Which of these three findings is an outcome measure, and why is the distinction important?', '["The 85% with a functioning cold chain; equipment availability is the outcome of investment", "The 60% receiving doses on time; coverage is the outcome of the programme", "The fall in measles incidence; outcome measures capture the health change that matters but are slow, affected by factors outside the programme, and need large numbers", "All three are outcome measures, since all result from the programme", "None is an outcome measure, because outcomes can only be measured by mortality"]', 2, 2, '## Donabedian''s three domains

| Domain | Question it answers | Examples here |
|---|---|---|
| **Structure** | what resources are in place? | 85% with a functioning cold chain; staff numbers; buildings; supplies |
| **Process** | what is actually done? | 60% receiving doses on time; proportion counselled; adherence to guidelines |
| **Outcome** | what happened to health? | **40% fall in measles incidence**; mortality; disability; satisfaction |

The logic is that good structure makes good process more likely, and good process makes good outcome more likely, but neither link is guaranteed.

```flow
STRUCTURE (cold chain present)
-> PROCESS (children actually vaccinated on time)
-> OUTCOME (measles incidence falls)
```

## Why the distinction matters in practice

| Measure type | Strengths | Weaknesses |
|---|---|---|
| Structure | easy to count, quick, actionable | presence does not mean use |
| Process | directly attributable to the programme, quick to change, actionable | assumes the process actually produces benefit |
| Outcome | the thing that matters | slow, confounded by factors outside the programme, needs large numbers, may be unmeasurable locally |

> Key point: structure and process are **means**; outcome is the **end**. A programme that reports only structure is reporting that it has spent money. A programme that reports only outcome cannot tell you which part of its work produced the result, or what to fix when the result disappoints.

## The confounding problem with outcomes

A 40% fall in measles incidence is encouraging, but it could also reflect the natural interepidemic trough of measles, a change in reporting completeness, migration, or a campaign run by another agency. This is why outcome measurement needs a comparison and why process indicators, which are closely tied to what the programme actually did, are so useful for management.

## Related evaluation concepts

| Term | Meaning |
|---|---|
| Efficacy | does it work under ideal conditions, as in a trial? |
| Effectiveness | does it work in routine conditions? |
| Efficiency | is the output worth the input? |
| Equity | is the benefit fairly distributed? |
| Coverage | what proportion of those needing it received it? |
| Quality of care | the six dimensions: effective, safe, people-centred, timely, equitable, efficient |', '{"0": "Cold chain availability is the textbook example of a **structure** measure: a resource in place. That equipment was purchased as a result of investment does not make it a health outcome, which must be a change in health status.\n\n**Would be correct if** the question asked which finding is a structure measure.", "1": "Timely vaccination is what the service **does**, so it is a process measure. Coverage is frequently and loosely called an outcome in programme reports, which is exactly the confusion the framework exists to prevent.\n\n**Would be correct if** the question asked which finding is a process measure.", "3": "Collapsing all three into one category destroys the usefulness of the framework, which is to locate where a programme is succeeding or failing. Here, for instance, 85% structure with only 60% process points to a problem of service delivery rather than of equipment.\n\n**Would be correct if** nothing: the three domains are distinct by definition.", "4": "Outcomes include morbidity, disability, functional status, quality of life and patient satisfaction, not mortality alone. Restricting outcomes to death would make most of health care unevaluable.\n\n**Would be correct if** nothing: Donabedian explicitly included patient satisfaction among outcomes."}'),
  ('CMD-0079', 'Community Medicine', 'Health systems', 'Health planning', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district health officer has a fixed budget and a long list of competing needs. Which approach to setting priorities is most defensible, and what is the main quantity it uses?', '["Comparing interventions by cost per disability-adjusted life year averted, alongside equity and feasibility considerations", "Funding whichever programme has the most vocal community demand", "Dividing the budget equally between all existing programmes", "Funding the condition with the highest case fatality, whatever its frequency", "Funding whichever intervention is cheapest per person reached"]', 0, 0, '## Why cost per DALY averted

Priority setting needs a common currency that combines **how much health is gained** with **how much it costs**. The disability-adjusted life year provides the first half.

DALY = years of life lost (YLL) + years lived with disability (YLD)

| Component | Captures |
|---|---|
| YLL | premature mortality: years lost against a reference life expectancy |
| YLD | morbidity: years lived with a condition, weighted by its disability weight |

So one DALY is one lost year of healthy life. An intervention''s cost-effectiveness is its cost divided by the DALYs it averts.

```flow
Many competing needs, one budget
-> estimate burden in DALYs for each condition
-> estimate cost per DALY averted for each intervention
-> rank, then adjust for EQUITY, FEASIBILITY, acceptability, political reality
-> allocate
```

| Rough cost-effectiveness band | Interpretation |
|---|---|
| Below 1x GDP per capita per DALY averted | highly cost-effective |
| 1-3x GDP per capita | cost-effective |
| Above 3x GDP per capita | not cost-effective by convention |

> Key point: cost-effectiveness ranks interventions, it does not decide. A highly cost-effective intervention that reaches only the already-advantaged may be rejected on equity grounds, and one that cannot be delivered with the available staff is irrelevant however good its ratio. The judgement is informed by the numbers, not replaced by them.

## Why DALYs rather than deaths

A measure based on deaths alone would value nothing done for blindness, depression, epilepsy, musculoskeletal pain or disability, which together account for a large and growing share of the burden. Counting years lived with disability is what brings those into view, and it is why the Global Burden of Disease work changed health priorities worldwide.

## Criticisms worth knowing

| Criticism |
|---|
| Disability weights derive from preference surveys and are contested |
| Age weighting and discounting, used in the original formulation, were ethically disputed and have largely been dropped |
| It values health gain, not the fairness of its distribution |
| It handles prevention and chronic care less comfortably than acute intervention |

## The planning cycle

Situation analysis, priority setting, setting objectives, appraising options, programming and budgeting, implementation, monitoring, evaluation, and back to situation analysis. Priority setting is one step in a loop, not a single decision.', '{"1": "Community demand matters for acceptability, uptake and accountability, and ignoring it produces programmes nobody uses. But demand reflects visibility and the power of those who can make themselves heard, which systematically under-represents the poorest, the mentally ill and the very young.\n\n**Would be correct if** the question asked what must be taken into account to ensure a programme is used and politically sustainable.", "2": "Equal division is administratively simple and avoids conflict, but it is indefensible on health grounds: it treats a highly effective cheap intervention and an ineffective expensive one identically, and it entrenches historical allocations regardless of current need.\n\n**Would be correct if** nothing, although it describes how budgets are often allocated in practice through incrementalism.", "3": "Case fatality measures how lethal a disease is once contracted, not how much health it costs the population. A condition with 90% case fatality affecting three people a year matters far less to the district than one with 2% case fatality affecting ten thousand.\n\n**Would be correct if** the question concerned the clinical urgency of an individual case, or outbreak response to a highly lethal pathogen.", "4": "Cost per person reached ignores effectiveness entirely. Handing out a useless leaflet is extremely cheap per person reached and averts nothing. The denominator must be health gained, not people contacted.\n\n**Would be correct if** two interventions were known to be equally effective, where the cheaper per person reached would indeed be preferred."}'),
  ('CMD-0080', 'Community Medicine', 'Health systems', 'Health legislation and ethics in public health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Under international health regulations and most national laws, certain diseases must be notified to the health authority immediately on suspicion, before laboratory confirmation. What is the public health justification for notifying on suspicion rather than waiting for confirmation?', '["The delay waiting for confirmation would allow further transmission; early notification permits immediate investigation and control while the diagnosis is being established", "Notification on suspicion is intended to protect the clinician from legal liability if the diagnosis is later confirmed", "Notification on suspicion is required so that the patient can be billed correctly", "Confirmation is unnecessary because clinical diagnosis is more accurate than laboratory testing in these diseases", "Notification on suspicion exists mainly to collect statistics for annual reports"]', 0, 0, '## The logic of immediate notification

For a small group of diseases, the time between suspicion and confirmation is long enough for transmission to continue unchecked. Notification triggers investigation, not treatment, so it does not need to wait for certainty.

| Disease | Why immediate |
|---|---|
| Cholera, acute watery diarrhoea | explosive water-borne spread |
| Suspected polio: any acute flaccid paralysis | eradication surveillance; stool must be collected within 14 days |
| Measles | highly transmissible; ring vaccination possible |
| Diphtheria | contacts need prophylaxis and immunisation |
| Neonatal tetanus | marks a failure of immunisation and clean delivery |
| Viral haemorrhagic fever, including CCHF | contact tracing, barrier precautions urgently |
| Suspected meningococcal disease | contact chemoprophylaxis within hours |
| Pertussis | contact prophylaxis |
| Human influenza of novel subtype, SARS, MERS | pandemic potential |
| Plague, yellow fever | IHR notifiable to WHO |

```flow
Clinician suspects cholera
-> notify immediately, same day
-> district team investigates the water source within hours
-> treatment centre set up, chlorination, ORS distributed
-> laboratory confirmation arrives later and does not change the response
```

> Key point: the cost of a false alarm is a wasted field visit. The cost of a missed day in a cholera or measles outbreak is measured in cases and deaths. The asymmetry is what justifies notifying on suspicion, and it is why acute flaccid paralysis, rather than confirmed polio, is the reportable event in the eradication programme.

## Notification as a legal duty and the ethics of it

Notifiable disease reporting is one of the recognised exceptions to medical confidentiality, alongside court order and risk of serious harm to an identified person. The justification is that the information is used for a defined public health purpose, by a defined authority, with the minimum data necessary, and that the harm prevented to others outweighs the limited breach of privacy. The patient should be told that the notification is being made and why.

| Public health measure | Ethical constraint |
|---|---|
| Notification | minimum necessary data, secure handling |
| Isolation and quarantine | least restrictive means, time limited, due process, support for those confined |
| Compulsory treatment | exceptional, proportionate, reviewable |
| Contact tracing | voluntary cooperation sought first |

## Who notifies, and to whom

The attending clinician, nurse or laboratory notifies the district health office, which notifies the province and the national level; under the International Health Regulations the national focal point notifies WHO of events of potential international concern within 24 hours of assessment.', '{"1": "Medico-legal protection is not the purpose of notification, although fulfilling a statutory duty is of course good practice. Framing it this way misses that notification exists to protect the public, not the clinician.\n\n**Would be correct if** nothing: the duty is owed to public health, and liability considerations are incidental.", "2": "Notification systems are entirely separate from billing and payment. Conflating them would also discourage reporting, since patients would associate notification with cost.\n\n**Would be correct if** nothing: notifiable disease reporting has no financial function.", "3": "Clinical diagnosis of cholera, measles or polio is useful but considerably less accurate than laboratory confirmation, which is precisely why confirmation is still pursued. The point is that the response does not need to wait for it.\n\n**Would be correct if** nothing: laboratory confirmation remains the standard for case classification and for surveillance quality.", "4": "Statistics are a genuine secondary function of notification, and surveillance data do inform planning and annual reporting. But if statistics were the purpose, reporting could wait for confirmation and be done monthly. Immediacy exists for action.\n\n**Would be correct if** the question concerned the routine weekly or monthly reporting of non-urgent conditions, where the purpose is indeed trend monitoring."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0061' AND 'CMD-0080';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
