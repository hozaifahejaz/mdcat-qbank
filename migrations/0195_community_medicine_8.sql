-- PGET Paper I and FCPS Part 1: Community Medicine, Nutrition, 20 questions (CMD-0141 to CMD-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0141', 'Community Medicine', 'Nutrition', 'Thiamine and B vitamin deficiency', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a community living largely on polished rice, several adults develop peripheral neuropathy, oedema and high-output cardiac failure. Which deficiency explains this, and what is the biochemical mechanism?', '["Niacin deficiency; loss of NAD causes dermatitis and diarrhoea", "Thiamine deficiency; thiamine pyrophosphate is the coenzyme for pyruvate dehydrogenase, alpha-ketoglutarate dehydrogenase and transketolase, so its lack blocks aerobic glucose oxidation", "Riboflavin deficiency; angular stomatitis and glossitis result", "Pyridoxine deficiency; sideroblastic anaemia results", "Cobalamin deficiency; subacute combined degeneration results"]', 1, 1, '## Beriberi

Polishing rice removes the bran and germ, where the thiamine is. A diet dominated by polished rice, or by refined wheat flour with little else, produces thiamine deficiency.

| Form | Features |
|---|---|
| **Dry beriberi** | symmetrical peripheral neuropathy: distal sensory loss, burning feet, weakness, wrist and foot drop, absent reflexes |
| **Wet beriberi** | high-output cardiac failure: vasodilatation, tachycardia, oedema, raised jugular venous pressure, warm periphery |
| Infantile beriberi | in breastfed infants of deficient mothers: aphonic cry, cardiac failure, death |
| Wernicke encephalopathy | confusion, ophthalmoplegia (especially lateral rectus), ataxic gait |
| Korsakoff syndrome | irreversible anterograde and retrograde amnesia with confabulation |

## The biochemistry

Thiamine pyrophosphate is the coenzyme for:

| Enzyme | Pathway | Consequence of deficiency |
|---|---|---|
| Pyruvate dehydrogenase | pyruvate to acetyl-CoA | glycolysis cannot feed the TCA cycle; **lactate accumulates** |
| Alpha-ketoglutarate dehydrogenase | TCA cycle | cycle blocked, ATP production falls |
| Transketolase | pentose phosphate pathway | reduced NADPH and ribose; **erythrocyte transketolase activity is the classic functional test** |
| Branched-chain ketoacid dehydrogenase | leucine, isoleucine, valine catabolism | - |

```flow
No thiamine
-> pyruvate cannot enter the TCA cycle
-> aerobic ATP production fails
-> tissues with highest oxidative demand suffer first:
   HEART (failure) and NERVOUS SYSTEM (neuropathy, Wernicke)
-> plus lactic acidosis
```

> Key point: giving intravenous glucose to a thiamine-deficient patient can precipitate acute Wernicke encephalopathy, because the glucose load demands thiamine-dependent metabolism that cannot be met. **Thiamine is therefore given before or with glucose** in anyone at risk, which is a point of immediate clinical consequence in alcohol dependence, hyperemesis gravidarum and refeeding after starvation.

## Who is at risk

| Group |
|---|
| Diets based on polished rice or refined flour with little variety |
| Chronic alcohol use: poor intake, impaired absorption, impaired storage and activation |
| Hyperemesis gravidarum, prolonged vomiting |
| Refeeding after starvation or after bariatric surgery |
| Prolonged parenteral nutrition without vitamins |
| Dialysis, diuretic therapy (thiamine is water soluble and lost) |
| Populations eating raw fish or large amounts of tea and betel nut, which contain thiaminases and antithiamine factors |

## Prevention

Parboiling rice before milling drives the thiamine from the bran into the endosperm, so it survives polishing, which is why parboiled rice is nutritionally superior. Fortification of flour with B vitamins, and dietary diversification with pulses, nuts, meat and whole grains, complete the picture.', '{"0": "Niacin deficiency causes pellagra, with the triad of dermatitis in sun-exposed skin (Casal necklace), diarrhoea and dementia. It is classically associated with a maize-based diet, because the niacin in maize is bound and unavailable unless the grain is treated with alkali. It does not cause high-output cardiac failure.\n\n**Would be correct if** the population lived on untreated maize and presented with photosensitive dermatitis, diarrhoea and confusion.", "2": "Riboflavin deficiency causes angular stomatitis, cheilosis, glossitis, seborrhoeic dermatitis and corneal vascularisation. These are mucocutaneous features without neuropathy or cardiac failure.\n\n**Would be correct if** the presentation were cracked lips, sore tongue and angular stomatitis.", "3": "Pyridoxine deficiency does cause a peripheral neuropathy, so this is a genuine partial match, and it also causes sideroblastic anaemia and seizures in infants. But it is not associated with polished rice diets or with high-output cardiac failure, and it is most often seen with isoniazid therapy.\n\n**Would be correct if** the patients were on isoniazid for tuberculosis and developed a peripheral neuropathy, where prophylactic pyridoxine is given.", "4": "Vitamin B12 deficiency causes megaloblastic anaemia and subacute combined degeneration of the cord, with dorsal column and corticospinal signs: loss of vibration and proprioception, spasticity and extensor plantars. That is a myelopathy, not the peripheral neuropathy with cardiac failure described, and it is a disease of animal-product exclusion or of malabsorption rather than of rice polishing.\n\n**Would be correct if** the patients had a macrocytic anaemia with dorsal column signs on a strictly vegan diet or with pernicious anaemia."}'),
  ('CMD-0142', 'Community Medicine', 'Nutrition', 'Diet in pregnancy and lactation', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'What are the additional daily energy and protein allowances recommended in the second and third trimesters of pregnancy, and during the first six months of lactation?', '["Pregnancy: +1,000 kcal and +60 g protein; lactation: no additional requirement", "No additional requirement in either state, since the body becomes more efficient", "Pregnancy: about +300 to 350 kcal and +15 to 25 g protein; lactation: about +600 kcal and +25 g protein", "Pregnancy: +600 kcal; lactation: +300 kcal, because the infant is small", "Pregnancy and lactation both require a halving of energy intake to prevent obesity"]', 2, 2, '## The additional allowances

| State | Additional energy | Additional protein |
|---|---|---|
| Pregnancy, first trimester | minimal | small |
| Pregnancy, second and third trimesters | **+300 to 350 kcal/day** | **+15 to 25 g/day** |
| Lactation, 0-6 months | **+600 kcal/day** | **+25 g/day** |
| Lactation, 6-12 months | +520 kcal/day | +18 g/day |

Lactation requires **more** than pregnancy, which surprises people. The reason is arithmetic: producing roughly 750 mL of milk a day at about 65-70 kcal per 100 mL means exporting around 500 kcal, and conversion is not fully efficient.

```flow
Pregnancy: building ~3.3 kg of fetus + placenta + uterus + breast
           + ~3 kg fat stores, over 9 months -> modest daily increment
Lactation: exporting ~500 kcal of milk EVERY DAY
           -> larger daily increment
```

## The micronutrient increments matter more than the energy

| Nutrient | Change in pregnancy | Reason |
|---|---|---|
| **Folate** | sharply increased; 400 micrograms daily, from before conception | neural tube closes by day 28 |
| **Iron** | sharply increased; 60 mg elemental daily where anaemia is prevalent | expanded red cell mass, fetal and placental needs |
| Calcium | increased | fetal skeleton; 1,000 mg daily, with supplementation where intake is low |
| Iodine | increased | fetal neurodevelopment; deficiency causes cretinism |
| Vitamin D | increased | fetal skeleton, maternal status |
| Vitamin A | modest increase | but **avoid high-dose retinol, which is teratogenic** |
| Zinc, vitamin B12 | increased | growth, haematopoiesis |

> Key point: pregnancy is not a time for "eating for two" in energy terms, since the energy increment is roughly one extra meal-sized snack a day. It is emphatically a time for increased **micronutrient** density, and the mismatch between those two messages is why a woman can gain excessive weight while remaining anaemic and folate deficient.

## Weight gain targets

| Pre-pregnancy BMI | Recommended total gain |
|---|---|
| Under 18.5 | 12.5-18 kg |
| 18.5-24.9 | 11.5-16 kg |
| 25-29.9 | 7-11.5 kg |
| 30 or more | 5-9 kg |

## Why maternal nutrition echoes across generations

A woman who was herself stunted has a smaller pelvis and a higher risk of obstructed labour, and is more likely to bear a low-birth-weight infant. That infant has a higher risk of stunting, and if female, of repeating the cycle. Low birth weight also carries a raised adult risk of diabetes and cardiovascular disease, the developmental origins hypothesis. The practical conclusion is that adolescent girls'' nutrition is a maternal and child health intervention, delivered a decade before the pregnancy.

## Foods and substances to avoid

| Avoid | Reason |
|---|---|
| High-dose vitamin A supplements, liver in excess | teratogenic |
| Alcohol | fetal alcohol spectrum disorder; no safe amount established |
| Tobacco, including smokeless, and second-hand smoke | low birth weight, preterm birth, stillbirth |
| Unpasteurised milk and soft cheese, undercooked meat | listeriosis, toxoplasmosis |
| Large predatory fish | methylmercury |
| Raw or undercooked eggs | salmonella |', '{"0": "An extra 1,000 kcal and 60 g of protein greatly exceeds requirement and would cause excessive weight gain, with a raised risk of gestational diabetes, macrosomia and operative delivery. Saying lactation needs nothing extra is the opposite of the truth, since lactation has the larger requirement of the two.\n\n**Would be correct if** nothing: both halves are wrong, and in opposite directions.", "1": "Metabolic efficiency does improve somewhat in pregnancy, with increased iron and calcium absorption, but it nowhere near covers the needs of fetal growth and milk production. A woman in energy deficit produces a smaller infant and depletes her own stores.\n\n**Would be correct if** nothing: the physiological adaptations reduce but do not eliminate the additional requirement.", "3": "The figures are transposed. Pregnancy needs about 300 to 350 extra kilocalories; lactation needs about 600. The infant''s small size is irrelevant, because what matters is the energy exported in the milk, not the weight of the baby drinking it.\n\n**Would be correct if** the two figures were exchanged.", "4": "Restricting energy intake in pregnancy causes fetal growth restriction, and in lactation reduces milk volume while depleting the mother. Weight management in an obese pregnant woman means a lower rate of gain under supervision, never a halving of intake.\n\n**Would be correct if** nothing: energy restriction is contraindicated in both states."}'),
  ('CMD-0143', 'Community Medicine', 'Nutrition', 'Community nutrition programmes', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In community-based management of acute malnutrition, a 2-year-old child has a mid-upper arm circumference of 11.0 cm, no oedema, and passes the appetite test, with no medical complication. What is the correct management?', '["Inpatient admission for F-75 stabilisation", "Supplementary feeding with a fortified blended flour, reviewed monthly", "Dietary advice to the mother alone, with review in three months", "Immediate blood transfusion and intravenous fluids", "Outpatient therapeutic care with ready-to-use therapeutic food, routine medicines and weekly follow-up, with the child managed at home"]', 0, 4, '## Classifying this child

| Finding | Interpretation |
|---|---|
| MUAC 11.0 cm | below 11.5 cm: **severe acute malnutrition** |
| No oedema | not oedematous malnutrition |
| Appetite test passed | can eat RUTF at home |
| No medical complication | not complicated SAM |

So this is **uncomplicated severe acute malnutrition**, which is managed as an outpatient. That is the central innovation of CMAM: before it, every severely malnourished child was admitted, which limited coverage to the few who could reach and stay in a hospital.

```flow
Severe acute malnutrition
-> appetite test + check for complications
-> PASSES and no complications -> OUTPATIENT therapeutic care (OTP)
-> FAILS, or oedema with anorexia, or a complication
   -> INPATIENT stabilisation, then transfer to OTP when appetite returns
```

## Outpatient therapeutic care

| Component | Detail |
|---|---|
| Ready-to-use therapeutic food | energy-dense lipid paste, about 170-200 kcal/kg/day; needs no water, no cooking, no refrigeration, and is microbiologically safe, which is why it can be used at home |
| Routine medicines | broad-spectrum oral antibiotic (amoxicillin), measles vaccine if due, vitamin A per protocol, deworming after 1 year of age at a follow-up visit |
| Malaria treatment | where endemic and indicated |
| Weekly follow-up | MUAC, weight, oedema, appetite, medical review |
| Discharge | MUAC 12.5 cm or more, or weight-for-height z-score above -2, sustained for two visits, with no oedema for at least two weeks |
| Counselling | feeding, hygiene, continued breastfeeding |

> Key point: iron is **not** added during the early phase, and RUTF contains the iron the child needs in a form appropriate to recovery. Free iron in a severely malnourished child promotes bacterial growth and oxidative damage at a time when antioxidant defences are exhausted.

## The four components of CMAM

| Component | Function |
|---|---|
| Community outreach | active case finding by MUAC, referral, follow-up of defaulters; determines coverage |
| Outpatient therapeutic programme | uncomplicated severe acute malnutrition |
| Inpatient stabilisation centre | complicated severe acute malnutrition |
| Supplementary feeding | moderate acute malnutrition, to prevent deterioration |

Community outreach is the component that determines whether the programme works, because a therapeutic feeding centre with no case finding treats only the children who happen to arrive, usually late.

## Admission criteria for inpatient care

| Criterion |
|---|
| Failed appetite test |
| Bilateral pitting oedema, grade 3, or any oedema with anorexia |
| Any danger sign: hypoglycaemia, hypothermia, severe dehydration, shock, severe anaemia, severe pneumonia, altered consciousness, convulsions |
| Age under 6 months with severe acute malnutrition |
| No carer able to manage outpatient treatment |

## The inpatient phases, for contrast

| Phase | Feed | Key cautions |
|---|---|---|
| Stabilisation | F-75, 100 kcal/kg/day | hypoglycaemia, hypothermia, infection, cautious fluids: heart failure is easily precipitated |
| Transition | gradual move to F-100 or RUTF | monitor for fluid overload |
| Rehabilitation | F-100 or RUTF, free feeding | catch-up growth, iron added |', '{"0": "Inpatient F-75 stabilisation is for **complicated** severe acute malnutrition: failed appetite test, oedema with anorexia, or a danger sign. This child has none, so admission would occupy a scarce bed, expose the child to hospital infection and keep the family from home unnecessarily.\n\n**Would be correct if** the child had failed the appetite test, had grade 3 oedema or any danger sign.", "1": "Supplementary feeding with a fortified blended flour is for **moderate** acute malnutrition, meaning a MUAC of 11.5 to 12.4 cm. At 11.0 cm this child has severe acute malnutrition and needs therapeutic, not supplementary, feeding, and weekly rather than monthly review.\n\n**Would be correct if** the MUAC were between 11.5 and 12.4 cm with no oedema.", "2": "Advice alone, with review in three months, would be appropriate for a child with mild undernutrition or faltering growth. In severe acute malnutrition the mortality risk over the next three months is substantial, and the child needs therapeutic food now.\n\n**Would be correct if** the child were growing adequately with a MUAC in the green range and the concern were feeding practice.", "3": "Transfusion is reserved for severe anaemia, usually a haemoglobin below 4 g/dL or below 6 g/dL with respiratory distress, and it is given slowly with a diuretic because of the risk of heart failure. Intravenous fluids in severe acute malnutrition are dangerous outside shock, because the myocardium is compromised and sodium handling is deranged.\n\n**Would be correct if** the child had severe anaemia or shock, where transfusion and carefully titrated fluid would be indicated under inpatient care."}'),
  ('CMD-0144', 'Community Medicine', 'Nutrition', 'Nutrition transition', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A Pakistani city shows rising obesity and diabetes alongside persisting childhood stunting and anaemia. What is this pattern called, and what does it imply for policy?', '["An epidemiological error, since undernutrition and obesity cannot coexist in one population", "The demographic transition, requiring only family planning services", "The double burden of malnutrition; policies must act on undernutrition and overnutrition together, through measures such as food environment regulation that serve both rather than one at the expense of the other", "Evidence that stunting is genetic rather than nutritional", "A sign that food aid should be increased without any other measure"]', 2, 2, '## The double burden

The coexistence of undernutrition and overnutrition, at population, household and even individual level.

| Level | Example |
|---|---|
| Population | high stunting prevalence alongside rising adult obesity |
| Household | an overweight mother with a stunted child |
| **Individual** | a stunted child who later becomes an overweight adult; or an obese adult with iron or vitamin D deficiency |

## What drives it: the nutrition transition

```flow
Urbanisation + rising incomes + global food supply change
-> cheap energy-dense food: refined carbohydrate, added sugar,
   edible oil, processed snacks
-> falling physical activity: motorised transport, sedentary work,
   no safe space to walk or play
-> more calories, fewer micronutrients
=> obesity and diabetes rise BEFORE undernutrition has been solved
```

| Stage of the nutrition transition | Diet and activity |
|---|---|
| Receding famine | starchy staples, low variety, high activity |
| Degenerative disease | energy-dense, high fat and sugar, sedentary |
| Behavioural change | deliberate shift toward health |

Low- and middle-income countries are passing through these stages faster than high-income countries did, so both burdens are present at once rather than sequentially.

> Key point: the biological link runs through early life. A child stunted in the first 1,000 days has altered metabolic programming, and when later exposed to an energy-dense diet is at **higher** risk of obesity, diabetes and hypertension than a child who was never stunted. Undernutrition early therefore produces non-communicable disease later, which is why the two burdens are not separate problems but two ends of one problem.

## Double-duty actions

Measures that act on both burdens at once, which is what the double burden demands:

| Action | Serves undernutrition | Serves overnutrition |
|---|---|---|
| Protect, promote and support breastfeeding | reduces infection, improves growth | reduces later obesity risk |
| Improve complementary feeding quality | reduces stunting | establishes healthy preferences |
| Regulate marketing of unhealthy food to children | - | reduces consumption |
| Front-of-pack labelling and reformulation | can reduce micronutrient-poor products | reduces sugar, salt, fat |
| School food standards and school meals | provides nutrients | limits junk food |
| Social protection and cash transfers designed with nutrition in mind | improves diet quality | avoids subsidising energy-dense food |
| Antenatal nutrition and anaemia control | improves birth weight | reduces metabolic programming risk |

The warning implicit in that list is that single-burden thinking can backfire: a programme distributing energy-dense food to address underweight, without attention to diet quality, can raise obesity while leaving micronutrient deficiency untouched.', '{"0": "The coexistence is well documented in dozens of countries, including Pakistan, and is one of the central findings of modern nutrition epidemiology. Dismissing it as an error would mean designing policy for a situation that does not exist.\n\n**Would be correct if** nothing: it is observed at population, household and individual level.", "1": "The demographic transition describes the shift from high to low birth and death rates. It is related in that both accompany development, but it is a different phenomenon, and family planning alone does not address diet or obesity.\n\n**Would be correct if** the question concerned falling fertility and mortality and the resulting age structure.", "3": "Stunting is overwhelmingly nutritional and infective in origin, as the WHO growth standards demonstrated by showing that children of all ethnic groups grow similarly under adequate conditions. Attributing it to genetics would remove the case for acting on it.\n\n**Would be correct if** nothing: this reasoning has been tested and rejected.", "4": "Food aid has a role in acute food insecurity and emergencies, but increasing the supply of energy-dense food without attention to diet quality can worsen obesity while leaving micronutrient deficiency and stunting unaddressed. That is precisely the single-burden error the double burden warns against.\n\n**Would be correct if** the situation were an acute food emergency with widespread wasting, where food assistance is the immediate priority, with attention to its nutritional composition."}'),
  ('CMD-0145', 'Community Medicine', 'Nutrition', 'Fluid and electrolyte nutrition', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Why does oral rehydration solution contain glucose as well as sodium, and what happens if the glucose is omitted or the solution is made too concentrated?', '["Glucose is included only to improve the taste, so its omission is harmless", "Glucose drives sodium absorption through the sodium-glucose cotransporter, which remains intact in secretory diarrhoea; without glucose sodium absorption fails, and an over-concentrated solution causes osmotic diarrhoea and hypernatraemia", "Glucose provides the entire caloric requirement during diarrhoea, so a more concentrated solution is better", "Glucose prevents bacterial growth in the solution, so concentration does not matter", "Glucose neutralises the acid produced in diarrhoea, and more is always better"]', 1, 1, '## The physiology that makes oral rehydration work

In cholera and other secretory diarrhoeas, the enterotoxin raises intracellular cyclic AMP and drives chloride and therefore water secretion. Crucially, the **sodium-glucose cotransporter SGLT1 in the brush border remains functional**.

```flow
Glucose in the lumen
-> SGLT1 carries 1 glucose + 2 Na+ into the enterocyte
-> Na+ pumped out basolaterally by Na/K ATPase
-> osmotic gradient drives WATER absorption
-> net absorption exceeds secretion
=> rehydration without any intravenous access
```

This single insight, that glucose-coupled sodium transport survives in secretory diarrhoea, is why oral rehydration therapy could replace intravenous fluid for most cases and has saved tens of millions of lives. It is often described as the most important medical advance of the twentieth century for child survival.

## The composition of low-osmolarity ORS

| Constituent | mmol/L |
|---|---|
| Sodium | 75 |
| Chloride | 65 |
| Glucose (anhydrous) | 75 |
| Potassium | 20 |
| Citrate | 10 |
| **Total osmolarity** | **245** |

| Constituent''s purpose |
|---|
| Sodium: replaces the dominant loss, and is the ion carried by SGLT1 |
| **Glucose: the cotransport driver, in roughly equimolar ratio with sodium** |
| Potassium: replaces stool potassium loss, preventing hypokalaemia and ileus |
| Citrate (or bicarbonate): corrects the metabolic acidosis |

The glucose-to-sodium ratio matters: roughly 1:1 is needed for optimal cotransport. More glucose than that adds osmotic load without benefit.

## What goes wrong when it is made up incorrectly

| Error | Consequence |
|---|---|
| **Too little water (too concentrated)** | hyperosmolar solution draws water into the lumen: **osmotic diarrhoea, hypernatraemia**, which in an infant causes irritability, seizures and cerebral injury |
| Too much water (too dilute) | insufficient sodium and glucose; slow correction, risk of hyponatraemia |
| Glucose omitted | no cotransport, sodium not absorbed, diarrhoea may worsen |
| Sugar substituted in excess, or a soft drink used | very high osmolarity, very low sodium and potassium: worsens diarrhoea |

> Key point: the single most important instruction to a mother is the **volume of water** for the sachet, and that it must be made up fresh and discarded after 24 hours. A sachet dissolved in too little water is more dangerous than no sachet at all.

## Why low-osmolarity replaced the original formulation

| | Original WHO ORS | Low-osmolarity ORS |
|---|---|---|
| Osmolarity | 311 | 245 |
| Sodium | 90 | 75 |
| Glucose | 111 | 75 |

The reduction lowers stool output, reduces vomiting, and reduces the need for unscheduled intravenous fluid, because the lower osmotic load avoids drawing water into the lumen. It is slightly less able to replace sodium in severe cholera in adults, which is the one setting where the higher-sodium formulation retains some advantage, but for children it is clearly superior.

## Home-available fluids, when no sachet is at hand

Rice water, yoghurt drink, soup, or plain water with continued feeding are all better than nothing, and rice-based solutions have the advantage of delivering glucose slowly as starch is digested, keeping luminal osmolarity low. Plain sugary soft drinks are **not** suitable: too much sugar, almost no sodium or potassium.', '{"0": "Taste matters for acceptability, and ORS is not pleasant, but glucose is there for a physiological reason. Omitting it removes the mechanism by which sodium and water are absorbed.\n\n**Would be correct if** nothing: the cotransport role is the whole basis of oral rehydration therapy.", "2": "The glucose in ORS provides only a small fraction of energy needs, which is why **continued feeding** is a separate and essential instruction. Concentrating the solution raises osmolarity and causes osmotic diarrhoea and hypernatraemia.\n\n**Would be correct if** nothing: nutrition during diarrhoea comes from food, not from ORS.", "3": "Glucose does not inhibit bacterial growth; if anything it supports it, which is exactly why made-up solution must be discarded after 24 hours. Concentration matters a great deal.\n\n**Would be correct if** nothing: the 24-hour rule exists because the solution is a good bacterial medium.", "4": "Acidosis in diarrhoea is corrected by the **citrate or bicarbonate**, not by glucose, and more glucose is actively harmful because it raises osmolarity.\n\n**Would be correct if** the constituent named were citrate, which does address the metabolic acidosis."}'),
  ('CMD-0146', 'Community Medicine', 'Environmental and occupational health', 'Arsenic in groundwater', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Villagers along the Indus plain who use hand pumps develop hyperpigmentation with scattered pale spots on the trunk and thickening of the palms and soles. Which contaminant is responsible, what is its most serious long-term consequence, and what is the correct response?', '["Fluoride; the most serious consequence is dental mottling; respond by adding more fluoride", "Nitrate; the most serious consequence is methaemoglobinaemia in adults; respond with vitamin C", "Iron; the most serious consequence is haemochromatosis; respond with venesection", "Arsenic; the most serious consequences are skin, bladder and lung cancer; respond by testing every well and switching to a tested safe source or treated water", "Lead; the most serious consequence is rickets; respond with vitamin D"]', 3, 3, '## Chronic arsenicosis

Naturally occurring arsenic in alluvial aquifers affects large populations in South Asia, including parts of Sindh and Punjab along the Indus. It is colourless, tasteless and odourless, so a well that tastes clean can be heavily contaminated.

| System | Effect |
|---|---|
| **Skin** | raindrop pigmentation (hyperpigmentation with pale macules), **palmar and plantar hyperkeratosis**, Bowen disease, squamous and basal cell carcinoma |
| **Cancer** | skin, **bladder**, **lung**, and probably kidney and liver |
| Vascular | peripheral vascular disease, blackfoot disease, hypertension, ischaemic heart disease |
| Neurological | peripheral neuropathy, cognitive effects in children |
| Metabolic | diabetes |
| Respiratory | chronic cough, bronchiectasis |
| Pregnancy | stillbirth, low birth weight |

```flow
Hand pump sunk into an arsenic-bearing aquifer
-> years of daily consumption
-> skin pigmentation and keratosis appear first (5-10 years)
-> malignancy follows (decades)
=> remove the exposure; the skin changes may improve,
   but the cancer risk persists
```

| WHO guideline value for arsenic in drinking water |
|---|
| 10 micrograms per litre |

## The response

| Step |
|---|
| Test every well, not a sample of wells: concentration varies enormously between adjacent pumps |
| Mark wells with paint: safe and unsafe, so villagers can see at a glance |
| Switch to a tested safe well, a deeper or shallower aquifer, surface water treated properly, or rainwater harvesting |
| Arsenic removal units where no alternative source exists; these need maintenance and monitoring to be meaningful |
| Case detection and management: dermatological surveillance, nutritional support, and surveillance for malignancy |
| Health education: explain that the water looks and tastes normal, which is the hardest message to convey |

> Key point: there is no treatment for chronic arsenicosis. Chelation does not help chronic low-level exposure, and the only effective intervention is **removal of the exposure**. That makes well testing and source substitution the entire programme, and it is why marking wells by colour has been the central practical measure in the region.

## Why this problem was created by a public health success

Hand pumps were installed across South Asia precisely to move people away from faecally contaminated surface water, and they did reduce diarrhoeal disease substantially. The arsenic was unanticipated. It is a reminder that interventions must be monitored for unintended consequences, and that chemical quality, not only microbiological quality, belongs in water surveillance.

## The other chemical contaminants of groundwater in the region

| Contaminant | Effect | Response |
|---|---|---|
| **Fluoride** above 1.5 mg/L | dental and skeletal fluorosis, genu valgum | defluoridation, alternative source |
| **Nitrate** above 50 mg/L | methaemoglobinaemia in bottle-fed infants (blue baby) | alternative source for infant feeds; protect wells from latrines and fertiliser run-off |
| Iron and manganese | taste, staining, not usually toxic at these levels | aeration and filtration |
| Salinity | unpalatable, aggravates hypertension | alternative source, desalination |', '{"0": "Fluorosis is a real and important problem in parts of Pakistan, but it produces mottled teeth, bone pain and skeletal changes, not raindrop pigmentation and palmoplantar keratosis, and the response to excess fluoride is defluoridation, not addition.\n\n**Would be correct if** the villagers had mottled teeth and skeletal changes, where high groundwater fluoride is the cause.", "1": "Nitrate contamination causes methaemoglobinaemia in **bottle-fed infants**, not adults, because of their gut flora and fetal haemoglobin, and it presents with cyanosis. It causes no skin changes, and the treatment of severe methaemoglobinaemia is methylene blue, with ascorbic acid a secondary option.\n\n**Would be correct if** a bottle-fed infant were cyanosed with a normal arterial oxygen tension and a well contaminated by latrines or fertiliser.", "2": "Iron in groundwater causes staining of laundry and a metallic taste but is not a significant toxic hazard at the concentrations found. Haemochromatosis is a genetic disorder of iron absorption, not a consequence of iron in water.\n\n**Would be correct if** the question concerned hereditary haemochromatosis, where venesection is the treatment.", "4": "Lead causes anaemia with basophilic stippling, neurodevelopmental impairment, abdominal colic and renal damage, not raindrop pigmentation. Lead lines appear at the metaphyses on radiographs, which is a different finding from rickets.\n\n**Would be correct if** children near a battery-recycling workshop had anaemia and developmental problems, where lead is the contaminant."}'),
  ('CMD-0147', 'Community Medicine', 'Environmental and occupational health', 'Hospital waste treatment', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which treatment method is preferred for most infectious health care waste, and what category must never be incinerated in a small hospital incinerator?', '["Open burning in a pit is preferred, and nothing is excluded", "Deep burial without treatment is preferred for all categories including sharps", "Autoclaving (steam sterilisation) is preferred for most infectious waste, and chlorinated plastics, cytotoxic drugs, mercury and radioactive waste must not be burned in a simple incinerator", "Incineration is preferred for all waste including mercury thermometers", "Discharge into the municipal sewer is preferred for all liquid and solid waste"]', 2, 2, '## Why autoclaving is preferred

| Method | Suits | Limitations |
|---|---|---|
| **Autoclave (steam at 121 degrees C)** | **most infectious waste, including microbiology cultures and sharps after shredding** | no reduction in volume unless shredded; not for cytotoxics, chemicals or anatomical waste |
| Microwave with steam | infectious waste | similar limits |
| Chemical disinfection | liquid waste, some surfaces | residues; not for solid or anatomical waste |
| Incineration at high temperature with controlled emissions and scrubbing | anatomical and pathological waste, pharmaceuticals, cytotoxics | expensive; needs 850-1,100 degrees C and emission control |
| Encapsulation and safe burial | sharps, small quantities of pharmaceuticals | needs a protected, lined site |
| Sharps pit | sharps in small facilities | must be secure and inaccessible |

Autoclaving is preferred because it destroys pathogens reliably, produces no dioxins or furans, and is cheaper and simpler to operate and maintain than a compliant incinerator.

## What must never go into a simple incinerator

```flow
Low-temperature, uncontrolled burning of:
  PVC and other chlorinated plastics -> DIOXINS and FURANS
                                         (carcinogenic, persistent)
  Mercury thermometers and sphygmomanometers -> MERCURY VAPOUR
  Cytotoxic drugs -> toxic, mutagenic emissions
  Radioactive waste -> dispersal of radioactivity
  Pressurised containers, aerosols -> explosion
```

| Category | Correct route |
|---|---|
| Chlorinated plastics | autoclave then recycle or landfill; avoid PVC procurement |
| Mercury devices | collect, encapsulate, store; replace with digital and aneroid devices |
| Cytotoxics | return to supplier, or high-temperature incineration with emission control |
| Radioactive | decay storage, then disposal through the regulatory authority |
| Pressurised containers | return to supplier; never burn |

> Key point: a low-temperature uncontrolled incinerator in a hospital compound converts a waste problem into an air pollution problem, and dioxins generated are persistent organic pollutants that bioaccumulate in the food chain. The Stockholm Convention lists them specifically, which is why WHO''s policy has shifted away from small-scale incineration toward autoclaving.

## The waste management chain

| Step | Requirement |
|---|---|
| Minimisation | buy less, buy without unnecessary packaging, avoid PVC and mercury |
| Segregation at source | colour-coded containers at the point of generation |
| Internal storage and transport | covered trolleys, dedicated route, limited storage time, 48 hours or less in a hot climate |
| Treatment | autoclave, or appropriate alternative by category |
| Final disposal | landfill, encapsulation, sharps pit |
| Occupational safety | immunisation (hepatitis B), gloves and boots, training, post-exposure prophylaxis protocol |
| Records and responsibility | a named waste management officer, a written plan, monitoring |

## The scale of the problem

Roughly 75-85% of hospital waste is non-risk general waste. Good segregation shrinks the hazardous stream to the 15-25% that truly requires treatment, which is both a safety and an economic argument, since treating everything as infectious multiplies cost several times over.', '{"0": "Open burning is the worst option available: it is incomplete, produces dioxins, furans, particulates and heavy metal vapour at ground level, leaves sharps and residues exposed, and is accessible to scavengers and animals.\n\n**Would be correct if** nothing: open burning of health care waste is specifically to be eliminated.", "1": "Deep burial of untreated infectious waste risks groundwater contamination and exposure if the site is disturbed or scavenged. Sharps may be buried in a secure sharps pit in small facilities as a last resort, but untreated bulk infectious waste should not be.\n\n**Would be correct if** the facility were very small and remote with no treatment capacity, where a secure lined pit is an accepted interim measure for sharps.", "3": "Mercury must never be incinerated: burning volatilises it into the air, from which it deposits and is methylated in water and enters the food chain. Mercury devices are collected and stored, and the policy direction is to phase them out entirely.\n\n**Would be correct if** nothing: the Minamata Convention requires the phase-out of mercury measuring devices.", "4": "Sewer discharge is appropriate for some treated liquid waste and for blood and body fluids in facilities with adequate sewerage, but not for solid, infectious or chemical waste, and in a town with no treatment works it simply moves the hazard downstream.\n\n**Would be correct if** the question concerned the disposal of small volumes of blood and body fluids in a facility connected to a functioning sewage treatment system."}'),
  ('CMD-0148', 'Community Medicine', 'Environmental and occupational health', 'Heat, cold and altitude', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Labourers working outdoors in temperatures of 42 degrees Celsius are at risk of exertional heat illness. Which single measure most effectively reduces the risk during the working day?', '["Salt tablets taken hourly", "Encouraging workers to drink only when thirsty, since thirst accurately reflects need", "Wearing heavier clothing to reduce radiant heat gain", "Work-rest cycling with scheduled shaded rest and adequate water, with heavy work moved to the cooler hours", "Permitting acclimatisation to occur naturally without any change to the work schedule"]', 3, 3, '## The heat balance, and where the intervention acts

Core temperature rises when heat production plus heat gain exceeds heat loss.

| Term | In a labourer at 42 degrees |
|---|---|
| Metabolic heat production | high, from the work itself |
| Radiant and convective gain | high, because ambient exceeds skin temperature |
| Evaporative loss (sweating) | the only effective route, and it fails if humidity is high or fluid is inadequate |

```flow
Reduce heat PRODUCTION -> lighter work, slower pace, mechanisation
Reduce heat GAIN -> shade, reflective barriers, cooler hours
Increase heat LOSS -> airflow, light clothing, water for sweating
Allow RECOVERY -> scheduled rest in shade: this is what work-rest
                  cycling provides, and it addresses production,
                  gain and recovery at once
```

Work-rest cycling with shade and water is the measure recommended by every occupational heat standard, because it is the only one that acts on all three terms of the balance and does not depend on the worker''s own judgement in a state where judgement is already impaired.

| Heat stress level | Work-rest ratio, illustrative |
|---|---|
| Moderate | 45 min work, 15 min rest per hour |
| High | 30 min work, 30 min rest |
| Very high | 15 min work, 45 min rest, or stop |

## The full package

| Measure |
|---|
| Rescheduling heavy work to early morning and evening |
| Shaded rest areas with airflow |
| **Cool water available within easy reach, with scheduled drinking rather than reliance on thirst** |
| Acclimatisation protocol: graded exposure over 7 to 14 days for new and returning workers |
| Light, loose, light-coloured clothing; reflective shields against radiant sources |
| Buddy system: workers watch each other for confusion, which the affected person cannot self-detect |
| Training in recognition of heat illness and the emergency response |
| Identification of susceptible workers: cardiac, renal, diabetic, pregnant, those on relevant drugs |
| An emergency plan: cooling equipment on site, transport arranged |

> Key point: **thirst lags behind need**, and a working adult can lose 1 to 2 litres of sweat per hour while voluntarily replacing only part of it, a phenomenon called voluntary dehydration. Drinking must therefore be scheduled, roughly a cup every 15 to 20 minutes, not left to thirst.

## Acclimatisation: real but limited

Over 7 to 14 days of graded exposure, sweating begins at a lower core temperature, sweat volume rises, sweat sodium falls through aldosterone-mediated conservation, plasma volume expands and heart rate at a given workload falls. It confers genuine protection, but it is lost within about a week away from the heat, which is why the highest-risk workers are the newly arrived and those returning after leave or illness, and why acclimatisation cannot be left to happen by itself under full workload.

## Exertional versus classical heat stroke

| | Classical | Exertional |
|---|---|---|
| Who | elderly, chronically ill, during heatwaves | young, fit, working or exercising |
| Sweating | typically absent, hot dry skin | often **still sweating** |
| Onset | over days | over hours |
| Complications | similar: rhabdomyolysis more prominent in exertional |

The practical warning is that a sweating patient is not thereby excluded: an exertional heat stroke victim may be drenched in sweat and still have a core temperature above 40 degrees with altered consciousness, and the management remains immediate aggressive cooling.', '{"0": "Salt losses do need replacing in heavy prolonged sweating, usually through food and lightly salted drinks. Hourly salt tablets cause gastric irritation and vomiting, can worsen dehydration by osmotic effect, and are not recommended.\n\n**Would be correct if** the question concerned replacement of sodium losses over a prolonged period, where lightly salted fluids or oral rehydration solution are appropriate.", "1": "Thirst is an unreliable guide during heavy work in heat: it appears only after a significant fluid deficit has developed, and voluntary intake falls short of losses. Scheduled drinking is recommended for exactly this reason.\n\n**Would be correct if** the setting were sedentary and temperate, where drinking to thirst is adequate and over-drinking carries its own risk of hyponatraemia.", "2": "Heavier clothing impedes evaporative cooling, which is the only effective route of heat loss when ambient temperature exceeds skin temperature. Clothing should be light, loose and light coloured; reflective barriers are used on equipment, not as added layers on the worker.\n\n**Would be correct if** the hazard were a high radiant heat source such as a furnace, where specialised reflective protective clothing with cooling is used, which is a quite different thing from heavier ordinary clothing.", "4": "Acclimatisation is genuinely protective and should be arranged deliberately through a graded protocol. Allowing it to happen with no change to the work schedule means new workers face full workload while unacclimatised, which is precisely when exertional heat stroke occurs.\n\n**Would be correct if** the question asked about the physiological adaptation itself rather than how to arrange it safely."}'),
  ('CMD-0149', 'Community Medicine', 'Environmental and occupational health', 'Global environmental change and health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which combination correctly pairs a consequence of climate change with the health effect it produces in a country like Pakistan?', '["A cooler climate overall; the main effect is an increase in cold injury", "More frequent and intense heatwaves, floods and droughts; effects include heat illness and death, injury and drowning, water-borne and vector-borne disease outbreaks, food insecurity and displacement", "Reduced rainfall only, whose sole effect is dental caries", "Rising sea level, whose only consequence is loss of tourism revenue", "No measurable health effects, since climate operates on too long a timescale"]', 1, 1, '## Pathways from climate to health

| Pathway | Health effect |
|---|---|
| **Heatwaves** | heat stroke and heat exhaustion, excess cardiovascular and respiratory deaths, reduced work capacity, pregnancy complications |
| **Floods** | drowning and injury, then diarrhoeal disease, cholera, hepatitis A and E, leptospirosis, skin and eye infection, snakebite, displacement, interrupted health services, mental ill health |
| **Drought and crop failure** | food insecurity, malnutrition, stunting, migration |
| **Changed vector range and season** | malaria and dengue extend in altitude and latitude; longer transmission seasons; *Aedes* thrives with erratic water storage |
| **Air quality** | higher ozone; more wildfire and dust; worse respiratory and cardiovascular disease |
| Glacier retreat and altered Indus flow | long-term water insecurity, with agricultural and sanitation consequences |
| Displacement and conflict over resources | the full health burden of displacement |

```flow
Warming + more variable precipitation
-> heatwaves, floods, droughts, glacier melt
-> direct injury and heat illness
   + infectious disease outbreaks
   + food and water insecurity
   + displacement and mental ill health
=> burden falls heaviest on the poorest, who contributed least
```

Pakistan is among the countries most exposed to climate risk while contributing a very small share of global emissions, which is the core of the equity argument in climate and health, and the 2022 floods, which displaced millions and were followed by malaria and diarrhoeal outbreaks, are the clearest local illustration.

> Key point: the health effects are already measurable, not hypothetical. Attribution studies have linked specific heatwaves to excess deaths, and the 2015 Karachi heatwave caused over a thousand deaths in a single event.

## Adaptation and mitigation, and the co-benefits

| Type | Example | Health co-benefit |
|---|---|---|
| Adaptation | heat action plans, early warning systems, cooling centres | fewer heat deaths |
| Adaptation | flood-resilient water and sanitation infrastructure | fewer diarrhoeal outbreaks |
| Adaptation | climate-informed vector and disease surveillance | earlier outbreak detection |
| Adaptation | resilient health facilities with power and water | continuity of care |
| **Mitigation** | clean cooking fuel | fewer COPD, pneumonia and cataract cases now |
| **Mitigation** | active transport, walkable cities, public transport | less obesity, diabetes and road injury; cleaner air |
| **Mitigation** | reduced coal and vehicle emissions | fewer cardiorespiratory deaths now |
| **Mitigation** | less red and processed meat, more plant-based diet | less colorectal cancer and cardiovascular disease |

The mitigation column is the strategically important one: nearly every measure that reduces greenhouse gas emissions also improves health **immediately and locally**, through air quality, physical activity and diet. That makes the health argument for mitigation independent of the climate timescale, and it is the most persuasive case a health ministry can make in a finance ministry''s terms.', '{"0": "The global trend is warming, not cooling. Cold-related mortality remains important and in some places substantial, and mild winters may reduce it somewhat, but this does not offset the heat, flood, drought and infectious disease burden, particularly in a hot country.\n\n**Would be correct if** nothing: the direction of the temperature trend is not in scientific dispute.", "2": "Reduced rainfall in some regions is one expected change, alongside more intense rainfall in others, but attributing dental caries to it is unfounded. The health effects of drought run through food and water insecurity.\n\n**Would be correct if** nothing: there is no such link, although reduced water availability does affect hygiene-related disease.", "3": "Sea level rise threatens the Indus delta with saline intrusion into groundwater and farmland, loss of mangroves that buffer storm surge, displacement of coastal populations and damage to Karachi''s infrastructure. Framing it as a tourism issue misses all of that.\n\n**Would be correct if** the question concerned economic sectors in a tourism-dependent small island state, where tourism loss is one real consequence among several.", "4": "The effects are measurable now. Heatwave mortality, flood-related outbreaks, shifting vector distributions and reduced work capacity have all been documented, and the 2022 Pakistan floods provide a direct national example.\n\n**Would be correct if** nothing: the premise that the timescale precludes measurable effects is contradicted by the evidence."}'),
  ('CMD-0150', 'Community Medicine', 'Environmental and occupational health', 'Milk and food hygiene standards', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which method of milk treatment is described by heating to 72 degrees Celsius for 15 seconds followed by rapid cooling, what is its purpose, and which test confirms it was done adequately?', '["Sterilisation; it destroys all organisms and spores; the lactose test confirms adequacy", "Ultra-high-temperature treatment; it allows room-temperature storage for months; the coliform count confirms adequacy", "Boiling; it destroys all organisms; no test is required", "Homogenisation; it disperses fat globules and kills pathogens; the fat content test confirms adequacy", "High-temperature short-time pasteurisation; it destroys pathogens including Mycobacterium bovis and Brucella while preserving nutritional and sensory quality; the phosphatase test confirms adequacy"]', 0, 4, '## Pasteurisation methods

| Method | Temperature and time |
|---|---|
| Holder (LTLT, low temperature long time) | 63-66 degrees C for 30 minutes |
| **HTST (high temperature short time, flash)** | **72 degrees C for 15 seconds**, then rapid cooling to below 4 degrees C |
| UHT | 135-150 degrees C for 2-4 seconds, aseptically packed |

Pasteurisation is designed to destroy **pathogens**, not all organisms. The time-temperature combinations were chosen with a margin of safety above what is needed to kill *Mycobacterium bovis*, historically the most heat-resistant of the relevant pathogens.

| Pathogen destroyed | Disease prevented |
|---|---|
| *Mycobacterium bovis* | bovine tuberculosis, including abdominal and cervical node disease in children |
| *Brucella abortus* and *melitensis* | brucellosis (undulant fever) |
| *Coxiella burnetii* | Q fever |
| *Salmonella*, *Campylobacter*, pathogenic *E. coli* | gastroenteritis |
| *Listeria monocytogenes* | listeriosis, with its risk in pregnancy |
| *Streptococcus* species | septic sore throat, scarlet fever |

```flow
Raw milk from an infected animal
-> M. bovis, Brucella, Coxiella
-> consumed by children
-> abdominal TB, cervical lymphadenitis, brucellosis
=> PASTEURISATION interrupts this, which is why it is one of
   the oldest and most effective food safety measures
```

## The phosphatase test

Alkaline phosphatase is naturally present in raw milk and is destroyed at a temperature and time **just above** those required to kill the pathogens. So:

| Phosphatase test | Interpretation |
|---|---|
| Negative (enzyme absent) | pasteurisation was adequate |
| Positive (enzyme present) | under-pasteurised, or contaminated with raw milk after processing |

That near-coincidence of inactivation thresholds is what makes it such an elegant indicator: it is a direct functional check on the process, not a surrogate.

> Key point: a positive phosphatase test does not distinguish inadequate heating from post-pasteurisation contamination with raw milk, so both must be investigated. The **coliform count** and standard plate count are used to assess post-pasteurisation hygiene, and the methylene blue reduction and resazurin tests assess the bacteriological quality of raw milk before processing.

## The other tests and what each is for

| Test | Purpose |
|---|---|
| Phosphatase | adequacy of pasteurisation |
| Methylene blue reduction, resazurin | bacteriological quality of raw milk, by rate of dye reduction |
| Standard plate count | total viable organisms |
| Coliform count | post-pasteurisation contamination and general hygiene |
| Specific gravity, lactometer | adulteration with water |
| Fat and solids-not-fat | adulteration and compositional standards |

Adulteration deserves mention in the Pakistani context: dilution with water, often of poor quality, is common, as is the addition of substances to mask it. Formalin and detergents have been detected, and loose milk sold unpasteurised from open containers is a recognised vehicle for both infection and adulterants.

## Why boiling is not the same as pasteurisation

Boiling does destroy pathogens and is the correct advice for a household buying loose raw milk, so it is a valuable public health message. But it alters taste, damages some vitamins (thiamine, vitamin C, B12 and folate are partly lost) and precipitates protein, which is why industrial processing uses the lowest effective temperature rather than boiling.', '{"0": "Sterilisation destroys all organisms including spores and requires much higher temperature or longer time, altering taste and colour. The lactose test is not a measure of heat treatment adequacy.\n\n**Would be correct if** the process were in-bottle sterilisation at 110-115 degrees C for 20-40 minutes, which does destroy spores but gives a cooked flavour.", "1": "UHT treatment uses 135-150 degrees C for a few seconds with aseptic packaging, which does allow unrefrigerated storage for months, so the description of UHT itself is accurate. But it is not 72 degrees for 15 seconds, and the coliform count assesses post-process hygiene rather than the adequacy of the heat treatment.\n\n**Would be correct if** the question had described 135-150 degrees C for 2-4 seconds.", "2": "Boiling is effective at household level and is good advice for loose milk, but it is not the process described, and the assertion that no test is required ignores the need for quality assurance in any commercial process.\n\n**Would be correct if** the question asked what a household should do with raw milk bought loose from a vendor.", "3": "Homogenisation is a mechanical process that forces milk through a fine aperture to break up fat globules so the cream does not separate. It involves no significant heating and kills nothing.\n\n**Would be correct if** the question asked which process prevents cream separation and improves consistency."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0151', 'Community Medicine', 'Maternal and child health', 'Birth spacing and family planning counselling', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A woman with four children, the youngest aged 8 months, says she wants no more children. Her husband has not accompanied her. Which approach to contraception counselling is correct?', '["Insist that she return with her husband before any method can be provided", "Provide only condoms, since all other methods require spousal consent", "Discuss all methods including long-acting reversible and permanent methods, support her informed choice, and provide the method she chooses without requiring her husband''s consent unless the law demands it", "Proceed directly to female sterilisation, since she says her family is complete", "Decline to counsel her, since she is still breastfeeding"]', 2, 2, '## The principles of family planning counselling

| Principle |
|---|---|
| **Voluntary and informed choice**: she chooses, after being told the options |
| **Full range of methods** offered, not the one the provider prefers or has in stock |
| Information on effectiveness, side effects, how to use, return to fertility, and non-contraceptive benefits |
| Confidentiality and privacy |
| **No coercion and no incentive-driven targets**, which have a damaging history in South Asia |
| No unnecessary barriers: no requirement of spousal or parental consent beyond what the law requires, no requirement of a minimum number of children or age for reversible methods |

Spousal consent is not a medical requirement, and imposing it as a condition is a recognised barrier that denies women services they are entitled to. Involving a partner is often helpful for adherence and support, and should be encouraged and offered, but it is her decision whether to involve him.

```flow
She states her intention (no more children)
-> counsel on the FULL range
-> she chooses
-> provide same day if possible, with follow-up arranged
-> if she chooses a permanent method, ensure genuine informed
   consent and offer a reversible method as the alternative
```

> Key point: "wants no more children" is a statement of current intention, not an irrevocable decision. Long-acting reversible methods, the implant and the intrauterine device, give effectiveness equal to or better than sterilisation while remaining reversible, which makes them the appropriate first offer. Sterilisation remains a legitimate choice if that is what she decides after counselling.

## The medical eligibility question here

She is 8 months postpartum and breastfeeding, which affects timing only:

| Method | Status at 8 months postpartum, breastfeeding |
|---|---|
| Progestogen-only pill, implant, DMPA | suitable at any time |
| Copper IUD, levonorgestrel IUS | suitable |
| Combined pill, patch, ring, combined injectable | now suitable, since more than 6 months have passed |
| Lactational amenorrhoea method | no longer reliable: the infant is over 6 months |
| Female or male sterilisation | suitable if family is complete and consent is informed |
| Condoms, diaphragm | suitable |

## Why birth spacing matters, and how to frame it

| Interval under 24 months raises the risk of |
|---|
| Preterm birth |
| Low birth weight and small size for gestational age |
| Neonatal and infant death |
| Maternal anaemia and maternal death |
| Competition for maternal attention and feeding between siblings |

WHO advises waiting at least 24 months after a live birth before the next conception, and at least 6 months after a miscarriage or abortion. Framing contraception as healthy timing and spacing of pregnancy, rather than as limitation, is both accurate and more acceptable in settings where family size is valued.

## The unmet need concept

Unmet need for family planning is the proportion of women of reproductive age who are married or in a union, who want to avoid or delay pregnancy, and are not using any method. It is the key programme indicator, because it measures the gap between women''s own stated intentions and what the service delivers. The commonest reasons for unmet need are fear of side effects, opposition from family, lack of access and misinformation, which tells you that counselling quality and supply reliability matter more than persuasion.', '{"0": "Requiring a husband''s presence or consent for a reversible method is a service barrier rather than a medical or, in most jurisdictions, a legal requirement. It denies care, often permanently, since many women cannot return.\n\n**Would be correct if** the law in force genuinely required spousal consent for a specific permanent procedure, where that legal requirement must be followed while being recorded as the barrier it is.", "1": "Restricting her to condoms limits her to a method with a typical-use failure rate of about 13 per 100 women-years, which is unsuitable for a woman who wants no further pregnancies, and it makes effectiveness depend on her partner.\n\n**Would be correct if** condoms were her informed choice, or if dual protection against sexually transmitted infection were also needed, where condoms are added rather than substituted.", "3": "Moving directly to an irreversible procedure skips the counselling on which valid consent depends, and it denies her the long-acting reversible options that are equally effective. Regret after sterilisation is commonest in women who were young, counselled inadequately, or decided under pressure or soon after a delivery.\n\n**Would be correct if** she chose sterilisation after being counselled on the full range, with documented informed consent.", "4": "Breastfeeding restricts the **choice** of method before six months, chiefly by deferring oestrogen-containing methods, but it never justifies declining to counsel. At 8 months even that restriction has lapsed.\n\n**Would be correct if** nothing: breastfeeding is a reason to tailor the method, not to withhold the service."}'),
  ('CMD-0152', 'Community Medicine', 'Maternal and child health', 'Integrated Management of Newborn and Childhood Illness', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 14-month-old child has cough for four days. Respiratory rate is 48 per minute, there is no chest indrawing, no stridor, no general danger sign, and the child is drinking normally and alert. What is the IMCI classification and management?', '["Cough or cold with no pneumonia; home care only, with no antibiotic", "Severe pneumonia; refer urgently with the first dose of an antibiotic and oxygen", "Very severe disease; refer urgently with ampicillin and gentamicin", "Pneumonia; oral amoxicillin for five days, home care advice, and follow-up in three days", "Asthma; a bronchodilator and an oral corticosteroid"]', 3, 3, '## The IMCI respiratory rate thresholds

| Age | Fast breathing threshold |
|---|---|
| Under 2 months | 60 or more per minute |
| 2 to 11 months | 50 or more per minute |
| **12 months to 5 years** | **40 or more per minute** |

This child is 14 months old, so the threshold is 40. A rate of 48 is therefore **fast breathing**, which with no indrawing, no stridor and no danger sign classifies the child as **pneumonia**, treated at home with oral amoxicillin for five days.

| Classification | Signs | Management |
|---|---|---|
| Severe pneumonia or very severe disease | any general danger sign, chest indrawing, or stridor in a calm child | first dose of antibiotic, oxygen if hypoxic, refer urgently |
| **Pneumonia** | **fast breathing for age**, nothing more severe | **oral amoxicillin for 5 days**, home care advice, review in 3 days |
| Cough or cold | no fast breathing, no indrawing, no danger sign | home care, no antibiotic, return if worse |

```flow
Count the respiratory rate for a FULL minute, child calm
-> compare with the threshold FOR THE AGE
-> look for chest indrawing and for stridor
-> check the four general danger signs
=> the classification follows mechanically
```

## The general danger signs

| Sign |
|---|
| Unable to drink or breastfeed |
| Vomits everything |
| Convulsions, or convulsions during this illness |
| Lethargic or unconscious |

Any one of these makes the illness severe whatever else is found, and requires urgent referral with pre-referral treatment.

> Key point: the respiratory rate threshold **changes with age**, and using the wrong threshold is the commonest error in applying IMCI. A rate of 48 is normal in a 4-month-old and indicates pneumonia in a 14-month-old. It must also be counted over a full minute in a calm child, because crying and fever raise it.

## Why IMCI uses signs rather than diagnoses

IMCI was designed for a health worker with no radiograph and no laboratory, seeing many children quickly. It trades diagnostic precision for **sensitivity and reproducibility**: fast breathing is a crude marker of pneumonia, but it can be taught, counted and acted on reliably, and it catches the children who benefit from antibiotics.

## The IMCI assessment sequence

| Step |
|---|
| Check for general danger signs |
| Ask about the four main symptoms: cough or difficult breathing, diarrhoea, fever, ear problem |
| Check for malnutrition and anaemia in every child |
| Check immunisation and vitamin A status in every child |
| Assess feeding in every child under 2 years and in any undernourished child |
| Address any other problem the mother raises |

The strength of the approach is that a child brought for cough is also weighed, checked for anaemia, immunised if due and assessed for feeding, so the visit addresses the child rather than only the complaint.', '{"0": "A rate of 48 in a 14-month-old is above the threshold of 40 for this age band, so this is fast breathing and the child has pneumonia. Classifying it as a simple cough or cold and withholding the antibiotic risks progression to severe disease.\n\n**Would be correct if** the child were under 12 months, where the threshold is 50, or if the rate were below 40 at this age.", "1": "Severe pneumonia requires chest indrawing, stridor in a calm child, or a general danger sign. The child has none of those and is drinking normally and alert, so urgent referral and oxygen are not needed.\n\n**Would be correct if** there were lower chest wall indrawing or hypoxia, where urgent referral with a first antibiotic dose and oxygen is correct.", "2": "Very severe disease is defined by the general danger signs, none of which is present. Ampicillin with gentamicin is pre-referral treatment for severe illness, used particularly in young infants.\n\n**Would be correct if** the child had a general danger sign, or were a young infant under 2 months with signs of severe illness.", "4": "Recurrent wheeze does raise the possibility of asthma, and IMCI protocols in many countries include a bronchodilator trial for wheeze. But no wheeze is described, this is a first episode of four days, and an oral corticosteroid is not indicated.\n\n**Would be correct if** the child had audible wheeze with a history of recurrent similar episodes, where a bronchodilator trial and reassessment are appropriate."}'),
  ('CMD-0153', 'Community Medicine', 'Maternal and child health', 'Perinatal mortality', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district recorded 10,000 live births, 150 stillbirths and 90 deaths in the first week of life in one year. What is the perinatal mortality rate?', '["About 24 per 1,000 total births", "24 per 1,000 live births", "15 per 1,000 total births", "9 per 1,000 live births", "240 per 1,000 total births"]', 0, 0, '## The definition and calculation

Perinatal mortality rate = (stillbirths + early neonatal deaths, that is deaths in the first 7 days) divided by **total births** (live births + stillbirths), times 1,000.

| Component | Value |
|---|---|
| Stillbirths | 150 |
| Early neonatal deaths (first week) | 90 |
| Numerator | 240 |
| Live births | 10,000 |
| Stillbirths | 150 |
| **Total births (denominator)** | **10,150** |

240 / 10,150 × 1,000 = **23.6, about 24 per 1,000 total births**

> Key point: perinatal mortality is the one rate whose denominator is **total births**, including stillbirths, because a stillborn infant appears in the numerator and must therefore be at risk in the denominator. Every other rate in this family uses live births.

## The family of rates, each with its own definition

| Rate | Numerator | Denominator |
|---|---|---|
| Stillbirth (late fetal death) rate | stillbirths (from 28 weeks, or the national threshold) | total births |
| **Perinatal mortality rate** | **stillbirths + deaths in first 7 days** | **total births** |
| Early neonatal mortality rate | deaths in first 7 days | live births |
| Neonatal mortality rate | deaths in first 28 days | live births |
| Post-neonatal mortality rate | deaths from 28 days to 1 year | live births |
| Infant mortality rate | deaths under 1 year | live births |
| Under-five mortality rate | deaths under 5 years | live births |
| Maternal mortality ratio | maternal deaths | live births |

```flow
Conception
-> 28 weeks ------ birth ------ 7 days -- 28 days ---- 1 year -- 5 years
   |________ PERINATAL _________|
                  |__ EARLY NEONATAL __|
                  |_________ NEONATAL __________|
                  |____________________ INFANT ____________________|
```

## Why perinatal mortality is the indicator of intrapartum care

Stillbirths and first-week deaths share their causes: obstructed labour, intrapartum asphyxia, infection, prematurity, pre-eclampsia and congenital anomaly. Grouping them measures the quality of care around labour and delivery better than either does alone, which is why it is the preferred indicator of obstetric and immediate newborn care.

| Why stillbirths are the neglected half |
|---|
| Often not registered at all, so invisible in statistics |
| Not counted in under-five mortality or in the SDG child survival targets until recently |
| Culturally silenced, with little acknowledgement of the loss |
| Yet roughly as numerous as neonatal deaths worldwide |

The **fresh versus macerated** distinction matters programmatically: a fresh stillbirth usually indicates intrapartum death, which is potentially preventable by better monitoring and timely delivery, while a macerated stillbirth indicates antepartum death, pointing to antenatal causes.', '{"1": "The arithmetic is nearly right but the denominator is wrong in principle. Using live births alone (240/10,000 = 24.0) happens to give almost the same figure here because stillbirths are a small fraction, but the definition requires total births, and in a high-stillbirth setting the difference matters.\n\n**Would be correct if** the rate asked for were one defined on live births, such as the early neonatal mortality rate, which here is 90/10,000 = 9 per 1,000.", "2": "15 per 1,000 total births is close to the stillbirth rate alone: 150/10,150 × 1,000 = 14.8. It omits the 90 early neonatal deaths from the numerator.\n\n**Would be correct if** the question asked for the stillbirth rate.", "3": "9 per 1,000 live births is the early neonatal mortality rate: 90/10,000 × 1,000. It omits the stillbirths entirely.\n\n**Would be correct if** the question asked for the early neonatal mortality rate.", "4": "240 per 1,000 is the numerator mistakenly expressed as though the denominator were 1,000 rather than 10,150, a factor-of-ten error. A perinatal mortality rate of 240 per 1,000 would mean almost a quarter of all births ending in perinatal death, which has never been recorded in any population.\n\n**Would be correct if** nothing: a figure of this magnitude should itself signal a calculation error."}'),
  ('CMD-0154', 'Community Medicine', 'Maternal and child health', 'Child abuse and child protection', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 3-year-old is brought with a spiral fracture of the humerus, said to have occurred when the child fell while walking. There are also several circular burns of uniform size on the back and a healing posterior rib fracture on radiograph. What is the correct response?', '["Accept the explanation given and discharge with analgesia", "Confront the accompanying adult with an accusation before examining the child", "Report the family to the police without examining or treating the child", "Take no action, since injuries in toddlers are common and parental discipline is a private matter", "Suspect physical abuse; document findings carefully, examine the whole child, treat the injuries, admit for safety if needed and refer to child protection services under local law"]', 0, 4, '## Why these findings raise concern

| Finding | Why it is suspicious |
|---|---|
| **Spiral (torsional) fracture of a long bone** in a young child | requires a twisting force, not a simple fall |
| **Posterior rib fractures** | require anteroposterior compression, as in forceful squeezing; highly specific for abuse in infants and toddlers |
| **Multiple circular burns of uniform size** | pattern suggesting cigarette burns; accidental burns are irregular and single |
| Injuries of **different ages** | repeated episodes |
| **Explanation inconsistent with the injury** or with the child''s developmental stage | the central red flag |
| Delay in seeking care | common in abuse |
| Changing or vague history | common in abuse |

```flow
Injury pattern + inconsistent history + injuries of differing ages
-> suspicion of physical abuse
-> examine the WHOLE child, undressed
-> document meticulously, with body maps and, where permitted,
   photographs
-> radiological skeletal survey, coagulation screen, fundoscopy
   as indicated
-> treat injuries; admit if the child cannot safely go home
-> refer to child protection, per law and local protocol
-> consider other children in the household
```

## What the clinician''s role is, and is not

| Is | Is not |
|---|---|
| Recognise and document | investigate the family |
| Treat the injuries | determine guilt |
| Ensure the child''s immediate safety | confront or accuse |
| Refer to the agency with the statutory role | decide the outcome |
| Consider siblings, who are also at risk | - |

> Key point: suspicion, not proof, is the threshold for referral. The clinician''s duty is to recognise, document, treat, protect and refer; establishing what happened and who is responsible is the role of the statutory child protection and legal system. Confronting a carer before the child is safe can precipitate removal of the child from care and loss of the opportunity to protect them.

## Differential diagnosis to consider, not to hide behind

| Condition | Distinguishing features |
|---|---|
| Osteogenesis imperfecta | blue sclerae, family history, wormian bones, osteopenia, dentinogenesis imperfecta |
| Rickets | metaphyseal changes, raised alkaline phosphatase, biochemical profile |
| Bleeding disorder | bruising pattern, coagulation screen, family history |
| Mongolian blue spots | congenital, sacral, do not evolve like bruises |
| Cultural practices such as cupping or coining | characteristic pattern, history volunteered freely |

These must be considered and excluded, but their existence is not a reason to avoid raising the concern.

## The forms of child maltreatment

| Form |
|---|
| Physical abuse |
| Sexual abuse |
| Emotional and psychological abuse |
| Neglect: physical, medical, educational, emotional, supervisory |
| Exploitation: child labour, trafficking, child marriage |
| Witnessing domestic violence |

Neglect is the commonest form and the least often recognised, presenting as faltering growth, poor hygiene, untreated disease, missed immunisation and repeated non-attendance.

## Prevention at population level

Home visiting programmes for high-risk families, parenting support, reduction of harsh physical punishment including in schools, alcohol and substance misuse treatment, management of maternal depression, reducing household poverty, and mandatory reporting with a functioning service to report to. The last clause matters: mandatory reporting without an agency able to respond simply moves the burden back to the clinician.', '{"0": "Accepting an explanation inconsistent with the injury pattern, and with the child''s developmental stage, returns the child to the situation that produced the injuries. Fatal abuse is frequently preceded by an attendance at which injuries were attributed to a fall.\n\n**Would be correct if** nothing: the pattern described cannot be explained by a fall while walking.", "1": "Confrontation before the child is assessed and safe risks the carer removing the child from care, destroys the clinical relationship and compromises any later investigation. The history is taken without accusation, and concerns are communicated to child protection services.\n\n**Would be correct if** nothing: explaining in neutral terms that the injuries require further assessment is appropriate; accusation is not the clinician''s role.", "2": "The child must be examined and treated, and injuries must be documented, before or alongside any referral. Referral is to the agency with the statutory child protection role under local law, which may or may not be the police.\n\n**Would be correct if** nothing: clinical care and protection are not alternatives to one another.", "3": "Toddler injuries are indeed common, and most are accidental, which is why the pattern matters. Spiral and posterior rib fractures with patterned burns of differing ages are not the pattern of ordinary childhood accidents, and the welfare of a child is not a private matter in any professional or legal framework.\n\n**Would be correct if** the injury were a single bruise over a bony prominence in a mobile toddler with a consistent history, which is the pattern of ordinary accidental injury."}'),
  ('CMD-0155', 'Community Medicine', 'Maternal and child health', 'Rights-based approach in maternal health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Reviews of facility childbirth in several countries, including Pakistan, have documented disrespect and abuse of women in labour. Why does this matter for maternal mortality, and what is the correct programmatic response?', '["It does not matter for mortality, since clinical outcomes are determined by drugs and equipment alone", "It matters only in high-income settings where women have choices", "The response is to make facility birth compulsory by law", "Disrespectful care deters women from facility birth, so it reduces skilled birth attendance; the response is to measure and improve respectful maternity care alongside clinical quality, including companionship, privacy, consent, pain relief and freedom from abuse", "The response is to return to home birth with traditional attendants"]', 3, 3, '## The link to mortality

Maternal deaths from haemorrhage, eclampsia and obstructed labour are prevented by skilled attendance with access to emergency obstetric care. Anything that deters a woman from reaching a facility is therefore a cause of maternal death, however indirect it appears.

```flow
A woman is slapped, shouted at, left alone, or denied a companion
-> she tells her family and her neighbours
-> the next woman delivers at home
-> obstructed labour or haemorrhage occurs with no skilled help
-> death or fistula
=> disrespect reduces utilisation, and utilisation determines survival
```

Documented forms of mistreatment include physical abuse, non-consented care, non-confidential care, non-dignified care including verbal abuse, discrimination, abandonment or denial of care, and detention in facilities for non-payment.

> Key point: quality of care has two inseparable dimensions, **provision** of care and **experience** of care. A facility with perfect clinical protocols and abusive staff will not reduce maternal mortality, because women will not come. WHO''s quality framework places experience of care alongside clinical provision for exactly this reason.

## What respectful maternity care contains

| Element |
|---|
| Freedom from harm, ill treatment and physical or verbal abuse |
| Dignity and respect |
| **Informed consent** and the right to refuse, with information and choices |
| Confidentiality and privacy |
| **A companion of the woman''s choice** throughout labour |
| Freedom of position and movement in labour |
| Effective communication in a language she understands |
| Pain relief available and offered |
| Continuity of care and no abandonment |
| Equitable care, free of discrimination |
| No detention for non-payment |

Several of these also improve clinical outcomes directly: continuous companionship shortens labour, reduces operative delivery and increases satisfaction, and freedom of movement and upright positions shorten the first and second stages.

## The response, in programme terms

| Measure |
|---|
| Measure it: exit interviews, observation, community feedback, not only clinical audit |
| Train staff in communication and in respectful care, including the ethics of consent |
| Address the conditions that drive abusive behaviour: understaffing, exhaustion, lack of supplies, absence of supervision, normalisation of abuse in training |
| Permit and facilitate birth companions, which is often resisted on space and infection grounds that do not withstand scrutiny |
| Provide functioning complaint and redress mechanisms |
| Hold facilities accountable through community oversight |
| Eliminate detention for non-payment and the informal charging that drives it |

## Why staff behaviour is partly a systems problem

A midwife alone overnight with twelve labouring women, no analgesia, no functioning suction and no senior support is working in conditions that produce curt and sometimes abusive behaviour in most people. Addressing the behaviour without addressing the conditions produces blame rather than change, which is why staffing, supplies and supervision belong in the response to disrespect alongside training.

## Maternal death review

Maternal death surveillance and response, and near-miss review, are the mechanisms for learning from each death. The principle is that review is **confidential, blame-free and action-oriented**: its purpose is to identify the system failures, including delays in seeking, reaching and receiving care, and to change them. A punitive review produces concealment, and concealment produces repetition.', '{"0": "Clinical outcomes depend on women reaching care in time, which depends on their and their community''s willingness to attend. Drugs and equipment achieve nothing in an empty labour ward, and several respectful care practices, such as continuous companionship, improve clinical outcomes directly.\n\n**Would be correct if** nothing: utilisation is a determinant of outcome, not a separate matter.", "1": "Mistreatment has been documented across settings and affects the poorest and least educated women most, because they are least able to object or to go elsewhere. The consequences are therefore greatest where the choices are fewest.\n\n**Would be correct if** nothing: the evidence base includes studies from low-, middle- and high-income countries.", "2": "Compulsion would be unethical, unenforceable, and would drive women away from the health system altogether, including from antenatal care. Trust is the mechanism by which facility birth increases.\n\n**Would be correct if** nothing: no credible policy proposes compelling facility birth.", "4": "Traditional birth attendants are part of the community and can be valuable in recognising danger signs, referring, and supporting women, so they should be engaged rather than dismissed. But they cannot perform caesarean section, transfuse blood or give parenteral magnesium sulphate, and training them was tried extensively in the 1980s and 1990s without reducing maternal mortality.\n\n**Would be correct if** the question asked how traditional birth attendants can contribute to a referral and support system alongside skilled attendance."}'),
  ('CMD-0156', 'Community Medicine', 'Health systems', 'Health education and promotion', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district runs a hand-washing campaign using posters and loudspeaker announcements. Hand-washing practice does not improve. Which explanation and response are most likely to be correct?', '["The population is uneducated and cannot understand the message; the response is to repeat the posters more often", "Posters are always ineffective; the response is to use television instead", "Behaviour cannot be changed, so resources should be moved to curative services", "The campaign should have included detailed microbiology so that people understand the science", "Knowledge alone rarely changes behaviour; the response is to address the enabling conditions, water and soap at the point of use, together with social norms, cues and skills, as health promotion rather than health education alone"]', 0, 4, '## Health education versus health promotion

| | Health education | Health promotion |
|---|---|---|
| Focus | knowledge, attitudes, skills of individuals | the conditions that make healthy choices possible |
| Tools | information, counselling, teaching | policy, legislation, environment, services, community action, plus education |
| Assumption | people act on what they know | behaviour is shaped by environment, norms, cost and convenience |

The Ottawa Charter defines health promotion as the process of enabling people to increase control over their health, with five action areas:

| Action area | Example for hand hygiene |
|---|---|
| Build healthy public policy | handwashing facilities required in schools and food premises |
| Create supportive environments | **a tap and soap beside every latrine and kitchen** |
| Strengthen community action | community-led total sanitation, local champions |
| Develop personal skills | demonstrating the technique, not just urging it |
| Reorient health services | prevention as part of every clinical contact |

```flow
Poster: "wash your hands with soap"
-> no tap near the latrine
-> no soap, or soap kept for laundry
-> hands washed with water only, or not at all
=> the barrier is PHYSICAL and economic, not informational
```

> Key point: the knowledge-attitude-practice gap is the central finding of health education research. Most people in most settings already know that hand washing prevents disease. What determines whether they do it is whether water and soap are **within arm''s reach at the moment of need**, whether it is habitual, and whether those around them do it.

## What does work for hand hygiene

| Measure | Why |
|---|---|
| Facilities at the point of use: tippy-tap, handwashing station with soap, placed beside the latrine and the kitchen | removes the physical barrier |
| Soap, or soapy water solution where soap cost is a barrier | water alone is much less effective |
| Cues and prompts: coloured paths, stickers, nudges | triggers the habit at the right moment |
| Emotional and social motivators: disgust, nurture, status, affiliation | these change behaviour more reliably than disease-risk messages |
| School-based programmes with children as agents of change | habit formation and household diffusion |
| Demonstration and practice, not exhortation | skills |

Note the fourth entry: campaigns framed around disgust at contamination, or around being a good mother, consistently outperform those framed around germ theory, which is a finding that surprises clinicians and should change how they design messages.

## Models of behaviour, for reference

| Model | Core idea |
|---|---|
| Health belief model | perceived susceptibility, severity, benefits, barriers, cues to action, self-efficacy |
| Stages of change (transtheoretical) | precontemplation, contemplation, preparation, action, maintenance, relapse |
| Theory of planned behaviour | attitude, subjective norm and perceived control shape intention |
| Social cognitive theory | observation, modelling, self-efficacy, reciprocal influence of person and environment |
| Diffusion of innovations | innovators, early adopters, early and late majority, laggards |

Each of them, in different language, says the same thing: **information is one input among several**, and the others are usually the binding constraint.', '{"0": "Attributing failure to the population''s capacity is both inaccurate and unhelpful: most people already know the message. Repeating an intervention that has not worked, without diagnosing why, is the commonest error in health promotion.\n\n**Would be correct if** formative research had shown genuine lack of awareness as the binding constraint, where information would be the right intervention.", "1": "Posters have a limited but real role in prompting and reminding, particularly when placed at the point of action. The problem is not the medium but the assumption that information alone suffices, and television would share that assumption at much greater cost.\n\n**Would be correct if** the aim were to raise awareness of a genuinely unknown issue across a wide population quickly, where mass media are efficient.", "2": "Behaviour change at population level is achievable, as tobacco control, seat belt use, oral rehydration and immunisation uptake all demonstrate. It requires structural measures alongside education rather than education alone.\n\n**Would be correct if** nothing: abandoning prevention would be both ineffective and far more costly.", "3": "More technical detail does not help and usually reduces comprehension and recall. Messages work when they are simple, actionable, repeated at the moment of need, and connected to a motivator people actually care about.\n\n**Would be correct if** the audience were health professionals requiring a mechanistic understanding for their own practice."}'),
  ('CMD-0157', 'Community Medicine', 'Health systems', 'Primary health care workforce in Pakistan', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'What is the role of the lady health worker in Pakistan''s primary health care system, and what feature of the programme''s design accounts for its reach?', '["A community-resident woman, selected from and serving her own community of about 1,000 people, delivering household-level preventive and promotive care with referral; her residence in the community she serves is what gives the programme its reach", "A hospital-based nurse who runs the outpatient department", "A doctor posted to a basic health unit for two years of compulsory service", "A volunteer with no training, payment or supervision", "A specialist in obstetrics who conducts caesarean sections in rural areas"]', 0, 0, '## The lady health worker programme

| Feature | Detail |
|---|---|
| Who | a woman, usually with some secondary education, **selected from and resident in the community she serves** |
| Catchment | roughly 1,000 people, or about 150-200 households |
| Supervision | a lady health supervisor, linked to a basic health unit |
| Payment | a stipend, so she is a paid cadre rather than a volunteer |
| Training | initial training with continuing refresher sessions |
| Base | her own home, which serves as a health house |

## What she does

| Function |
|---|
| Household registration and regular home visits |
| Family planning counselling and supply of condoms, pills and injectables |
| Antenatal identification and referral, postnatal visits, newborn care advice |
| Promotion of breastfeeding and complementary feeding |
| Growth monitoring and nutrition counselling |
| Immunisation promotion, mobilisation and defaulter tracing |
| Treatment of common minor ailments, ORS and zinc for diarrhoea |
| Health education: hygiene, sanitation, danger signs |
| Referral, and accompanying referral where needed |
| Participation in campaigns, notably polio |

```flow
She lives in the community
-> knows every household and every pregnancy
-> can enter homes where a male worker cannot
-> trusted, speaks the language, shares the culture
-> reaches women who would never attend a facility
=> coverage that no facility-based cadre can achieve
```

> Key point: residence and local selection are the design features that make the programme work. A worker who lives elsewhere cannot visit households regularly, is not trusted, and in much of Pakistan a male worker simply cannot enter a house to speak with a woman. This is task shifting done correctly: a defined scope, a stipend, training, supervision and a referral link.

## Where such programmes fail

| Failure | Consequence |
|---|---|
| Supervision absent | performance drifts, no problem-solving support |
| Stipend delayed or unpaid | attrition, demoralisation |
| Supplies and commodities not delivered | she has nothing to offer, and loses credibility |
| Scope expanded indefinitely | the core functions are crowded out by campaign duties |
| No referral pathway that works | detection without treatment |
| Security risks, notably during polio campaigns | workers killed and injured, programme interrupted |

The fourth point deserves emphasis: adding every new vertical priority to the community worker''s task list is the standard way a successful community programme is degraded, because time is fixed.

## The related cadres

| Cadre | Role |
|---|---|
| Community midwife | skilled attendance at normal delivery, antenatal and postnatal care, trained to be deployed in her own community |
| Vaccinator | EPI delivery and outreach sessions |
| Lady health supervisor | supervision of about 20-25 lady health workers |
| Lady health visitor | facility-based maternal and child health care |

## Why community health workers matter in the wider picture

They are the practical answer to the arithmetic of workforce shortage and maldistribution: there will never be enough doctors in rural Pakistan, and most of what reduces maternal and child mortality is preventive, promotive and does not require a doctor. The evidence from community health worker programmes across many countries is that, when trained, supplied, paid and supervised, they reduce child mortality measurably.', '{"1": "A facility-based nurse is a different cadre with a different function. The lady health worker''s distinguishing feature is that she works from her own home in her own community, visiting households.\n\n**Would be correct if** the question concerned the role of a nurse in a basic health unit or hospital outpatient department.", "2": "Compulsory rural service for doctors is a separate workforce policy, with its own weaknesses, and the lady health worker programme does not consist of doctors.\n\n**Would be correct if** the question asked about mandatory rural service schemes for medical graduates.", "3": "She is trained, supervised and paid a stipend. Describing the cadre as untrained unpaid volunteers misses the features that make it function: volunteer programmes without payment or supervision have consistently performed poorly and suffered high attrition.\n\n**Would be correct if** the question concerned purely voluntary community health volunteer schemes, which have a much weaker record for exactly these reasons.", "4": "Caesarean section is a comprehensive emergency obstetric care function requiring a surgeon or trained medical officer, an anaesthetist, an operating theatre and blood. It is far outside the scope of a community health worker, and community midwives are trained for **normal** delivery with referral of complications.\n\n**Would be correct if** the question concerned the staffing of a comprehensive emergency obstetric care facility."}'),
  ('CMD-0158', 'Community Medicine', 'Health systems', 'Decentralisation and district health system', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'What is the district health system, and why is the district regarded as the appropriate unit for health service management?', '["A self-contained network of primary facilities with a referral hospital, serving a defined population under unified management; the district is large enough to support a hospital and a management team, and small enough for managers to know their facilities and population", "The provincial secretariat, which issues all clinical protocols", "A single tertiary teaching hospital serving the whole province", "A group of private clinics operating independently of government", "The national ministry''s statistical reporting unit, with no management function"]', 0, 0, '## The district health system

WHO defines it as a more or less self-contained segment of the national health system, comprising a defined population and all the institutions and sectors whose activities contribute to health within a defined area, under a single management structure.

| Component |
|---|
| Basic health units and rural health centres: primary care |
| A district or tehsil headquarters hospital: first referral level, with emergency obstetric and surgical care |
| Community outreach: lady health workers, vaccinators, community midwives |
| A district health management team with a budget and authority |
| Laboratory, pharmacy, supply chain and transport |
| Links to non-health sectors: water, sanitation, education, agriculture, local government |
| Private and non-governmental providers operating in the district |

## Why the district is the right unit

```flow
Small enough that the manager can VISIT every facility
                   and know the population
Large enough to support a referral hospital with surgery,
                   blood, a laboratory and a management team
=> the level at which planning, supervision and accountability
   can all actually happen
```

| District-level functions |
|---|
| Situation analysis and district health planning |
| Budget allocation across facilities and programmes |
| Supervision and support of facilities |
| Supply chain management |
| Staff deployment within the district |
| Surveillance, outbreak detection and response |
| Referral system management |
| Intersectoral coordination with district administration |
| Community engagement and accountability |

> Key point: the district is where national policy either becomes a service or does not. A national immunisation policy is implemented by a district team that microplans sessions, forecasts vaccine, supervises vaccinators and chases defaulters. Policy without district management capacity is a document.

## Decentralisation: the forms and the conditions for success

| Form | Meaning |
|---|---|
| Deconcentration | administrative authority moved to field offices of the same ministry |
| Delegation | authority transferred to a semi-autonomous body |
| Devolution | authority transferred to elected local government |
| Privatisation | functions transferred to private bodies |

| Conditions for decentralisation to improve services |
|---|
| Authority genuinely transferred, not only responsibility |
| **Funds transferred with the functions**, predictably |
| Management capacity present or built at the receiving level |
| Clear division of responsibilities between levels |
| Accountability mechanisms, upward and to the community |
| Information systems that serve local decisions |

Decentralisation that transfers duties without money or capacity, which is a common pattern, makes services worse while allowing the centre to attribute failure locally. In Pakistan, health is a provincial subject following the 18th Amendment, which gives provinces the authority and makes provincial and district capacity the determining factor in service quality.

## The district health plan

A district plan is built from a situation analysis (demography, disease burden, facility mapping, workforce, utilisation, gaps), priorities set against need and cost-effectiveness, measurable objectives, costed activities, and a monitoring framework. It is the practical embodiment of the planning cycle, and its value lies less in the document than in the analysis and the agreement it forces.', '{"1": "A provincial secretariat sets policy, allocates resources between districts and issues guidance. It is not the district health system, and it is too distant to supervise individual facilities.\n\n**Would be correct if** the question concerned the role of the provincial health department.", "2": "A tertiary teaching hospital provides specialist care and training for a division or province. It is one component of the referral system, not a district health system, and a system built around it would neglect the primary care where most need is met.\n\n**Would be correct if** the question asked about the apex of the referral pyramid.", "3": "Private providers deliver a large share of care in Pakistan and must be engaged, regulated and where possible brought into reporting and referral arrangements. But they are not a system under unified management, which is the defining feature here.\n\n**Would be correct if** the question asked which sector provides most outpatient care in Pakistan, where the private sector is the answer.", "4": "Districts do collect and report data, and that reporting is essential, but the district''s value lies in its management, planning and supervision functions. Treating it as a reporting conduit alone is precisely the failure mode that leaves data unused and services unsupervised.\n\n**Would be correct if** nothing: data collection without local use is a recognised weakness of health information systems, not a description of the district''s role."}'),
  ('CMD-0159', 'Community Medicine', 'Health systems', 'Research ethics', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A researcher plans to study a new treatment in a district hospital. Which set of requirements must be satisfied before participants are enrolled?', '["Review and approval by an independent ethics committee, scientific validity, favourable risk-benefit ratio, fair selection of participants, and voluntary informed consent with confidentiality and the right to withdraw", "Approval by the hospital''s medical superintendent alone, since the hospital owns the patients'' data", "Verbal agreement of the participants only, with no committee review, since the treatment is beneficial", "Nothing, provided the results will be published in a peer-reviewed journal", "Consent of the district administration, which can consent on behalf of the community"]', 0, 0, '## The four principles and their operational requirements

| Principle | Requirement in practice |
|---|---|
| **Respect for autonomy** | voluntary informed consent, right to refuse and to withdraw without penalty, confidentiality, consent in a language and form the participant understands |
| **Beneficence** | the research must be scientifically valid, with a favourable risk-benefit ratio; a badly designed study cannot be ethical, because it exposes people to risk for no knowledge |
| **Non-maleficence** | risks minimised, monitoring arranged, stopping rules, data safety monitoring where appropriate |
| **Justice** | fair selection of participants, no exploitation of vulnerable groups, and benefits accessible to the population that bore the risk |

```flow
Protocol written
-> INDEPENDENT ethics committee (IRB) review and approval
-> trial registered before recruitment
-> individual VOLUNTARY INFORMED CONSENT, documented
-> confidentiality maintained, data protected
-> ongoing monitoring, adverse event reporting
-> results reported honestly, whatever they show
```

## What informed consent requires

| Element |
|---|
| Purpose, procedures and duration of the research |
| Reasonably foreseeable risks and discomforts |
| Expected benefits, to the participant or to others, without overstatement |
| Alternatives available, including standard care outside the study |
| Confidentiality arrangements and who will see the data |
| That participation is **voluntary**, and refusal or withdrawal carries no penalty |
| Whom to contact with questions or in case of injury, and any compensation arrangements |
| Comprehension: understanding is required, not merely a signature; a thumbprint from someone who was not told what the study is is not consent |

> Key point: approval by a hospital administrator is not ethics approval. The committee must be **independent** of the investigator and the institution''s interests, and must include lay members as well as scientists. The requirement exists precisely because investigators, however well intentioned, are not placed to judge the acceptability of risks they themselves wish to impose.

## Vulnerable groups needing extra safeguards

| Group | Safeguard |
|---|---|
| Children | parental or guardian permission plus the child''s assent where capable |
| People lacking capacity | legally authorised representative, and the research must relate to their condition |
| Prisoners, soldiers, employees, students | special attention to whether consent can be voluntary given the dependency |
| Economically or educationally disadvantaged | avoid inducement that overwhelms judgement; ensure comprehension |
| Pregnant women | careful risk assessment, but exclusion by default has itself caused harm through absence of evidence |

## Why these rules exist

| Document | Origin |
|---|---|
| Nuremberg Code (1947) | the Nazi experiments; established voluntary consent as absolute |
| Declaration of Helsinki (1964, revised) | the professional standard for medical research |
| Belmont Report (1979) | followed the Tuskegee syphilis study, in which treatment was withheld from African American men for decades |
| CIOMS guidelines | application to low-resource and international settings |
| ICH Good Clinical Practice | regulatory standard for trials |

The history matters because each rule was written after a specific abuse. The requirement that benefits reach the population that bore the risk, for example, arose from trials conducted in poor countries for products those countries could not afford.

## Publication ethics

Honest reporting, prospective trial registration, declaration of conflicts of interest, appropriate authorship with no gift or ghost authors, and publication of negative results. Selective reporting of favourable findings is a research-integrity failure with direct clinical consequences, because it distorts the evidence base on which treatment decisions rest.', '{"1": "A medical superintendent has administrative authority over the institution but cannot substitute for independent ethics review, and patients'' data are not the hospital''s property to trade. Institutional approval is additionally required, but it is not sufficient.\n\n**Would be correct if** the question concerned the administrative permissions needed alongside, not instead of, ethics approval.", "2": "Individual consent is necessary but not sufficient. Independent review exists to judge whether the study is scientifically sound and whether its risks are acceptable at all, which participants are not placed to assess. The belief that a beneficial-sounding intervention needs no review is the reasoning behind many historical abuses.\n\n**Would be correct if** nothing: consent never substitutes for review, and review never substitutes for consent.", "3": "Peer review assesses a manuscript after the research has been done. It cannot protect participants, and reputable journals now require evidence of prior ethics approval and prospective registration before they will publish.\n\n**Would be correct if** nothing: journal review is downstream of participant protection, not a substitute for it.", "4": "Community engagement and the agreement of local authorities are valuable, sometimes essential for a study to be feasible and respectful, particularly in cluster-randomised or community-level research. But no authority can consent on behalf of an individual: individual informed consent is additionally required wherever individuals are studied.\n\n**Would be correct if** the question asked what community-level engagement is appropriate alongside individual consent."}'),
  ('CMD-0160', 'Community Medicine', 'Health systems', 'Hospital planning and administration', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district hospital wants to assess how efficiently it uses its inpatient beds. Which indicator set is appropriate, and what does a very high bed occupancy rate combined with a long average length of stay suggest?', '["Only the total number of beds, since capacity is what matters", "Bed occupancy rate, average length of stay, bed turnover rate and turnover interval; high occupancy with a long stay suggests the beds are blocked by slow throughput rather than being used efficiently for more patients", "Only the number of operations performed, since surgery is the main hospital activity", "Only the case fatality rate, since outcome is the only valid measure", "Only patient satisfaction scores, since efficiency cannot be measured objectively"]', 1, 1, '## The bed utilisation indicators

| Indicator | Definition | What it tells you |
|---|---|---|
| **Bed occupancy rate** | (inpatient days in a period / (beds × days)) × 100 | how full the hospital is |
| **Average length of stay** | inpatient days / discharges (including deaths) | how long each patient stays |
| **Bed turnover rate** | discharges / beds in a period | how many patients each bed serves |
| **Turnover interval** | average time a bed stays empty between patients | wasted bed time |

These must be read together, because any one alone misleads.

```flow
High occupancy + SHORT stay + high turnover
-> efficient: many patients served per bed
High occupancy + LONG stay + low turnover
-> beds BLOCKED: few patients served despite full wards
-> investigate: delayed investigations, delayed surgery,
   discharge planning, social reasons, lack of step-down care
```

| Occupancy | Interpretation |
|---|---|
| Very low, under about 60% | under-used capacity, or a service people do not want or cannot reach |
| About 80-85% | generally regarded as efficient, with enough slack to admit emergencies |
| Over 90% | no slack: emergency admissions queue, patients are placed on inappropriate wards, infection control suffers |

> Key point: 100% occupancy is not a target but a symptom. A hospital with no empty beds cannot admit an emergency, cannot isolate an infectious patient, and cannot separate clean from contaminated cases. Beyond about 85%, waiting times and adverse events rise steeply.

## Diagnosing a long length of stay

| Cause | Remedy |
|---|---|
| Delays in investigation: no slot, no reagent, no report | laboratory and radiology turnaround |
| Delays to theatre | elective scheduling, emergency theatre access |
| No discharge planning | begin at admission, set an expected discharge date |
| Waiting for a decision by a consultant | daily consultant review, clear plans |
| No step-down or community care | home care, rehabilitation, family support |
| Social factors: no carer, no transport, no money | social support, transport arrangements |
| Admissions that need not have happened at all | day care, outpatient pathways, ambulatory management |

That last line links back to the referral problem: a hospital admitting patients who could be managed at a basic health unit will show high occupancy, and the remedy lies outside its own walls.

## Other hospital performance indicators

| Domain | Indicator |
|---|---|
| Activity | outpatient attendances, admissions, operations, deliveries, caesarean section rate |
| Efficiency | the bed indicators above, theatre utilisation, cost per inpatient day |
| Quality and safety | hospital-acquired infection rates, surgical site infection, mortality by condition, readmission within 30 days, adverse drug events |
| Access | waiting times, proportion of emergency patients seen within target |
| Experience | patient satisfaction, complaints |
| Workforce | staffing per bed, absence, turnover |

Caesarean section rate is worth noting as a two-sided indicator: too low signals lack of access to life-saving surgery, too high signals unnecessary operations, and both are harmful. A population rate in the region of 10 to 15% is generally taken as the range in which maternal and neonatal mortality is lowest.', '{"0": "Bed numbers measure capacity, not its use. A hospital can have ample beds and use them badly, or few beds and use them intensively, and the number alone cannot distinguish these.\n\n**Would be correct if** the question asked about capacity planning against population norms rather than about efficiency of use.", "2": "Operations are one important activity, and theatre utilisation is a legitimate efficiency indicator, but a district hospital''s inpatient work includes medical, paediatric, obstetric and neonatal care, most of it non-surgical.\n\n**Would be correct if** the question concerned the efficiency of operating theatre use specifically.", "3": "Case fatality is an important quality indicator and must be monitored, with adjustment for case mix. But it is an outcome measure and tells you nothing about whether beds are used efficiently; a hospital can have excellent mortality and dreadful throughput.\n\n**Would be correct if** the question asked how to assess clinical outcomes rather than efficiency.", "4": "Patient experience is a genuine dimension of quality and should be measured, not dismissed. But efficiency is measurable, with well-established indicators, and satisfaction can be high in a hospital that uses its beds poorly.\n\n**Would be correct if** the question asked how to assess the experience of care, which is one of the dimensions of quality alongside efficiency."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0141' AND 'CMD-0160';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);
