-- PGET Paper I and FCPS Part 1: Community Medicine, Nutrition, 20 questions (CMD-0101 to CMD-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0101', 'Community Medicine', 'Nutrition', 'Vitamin D and rickets', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 14-month-old child in Karachi has bow legs, widened wrists, a rachitic rosary and delayed closure of the anterior fontanelle. Serum calcium is low-normal, phosphate is low and alkaline phosphatase is markedly raised. Which combination of factors most likely produced this, given the abundant sunshine in the city?', '["Excessive dietary calcium binding phosphate in the gut", "A diet too high in animal protein", "Limited skin exposure to sunlight because of clothing and indoor living, prolonged unsupplemented breastfeeding, and dark skin pigmentation", "Renal tubular acidosis, which is the commonest cause of rickets worldwide", "Vitamin C deficiency, which impairs collagen in growing bone"]', 2, 2, '## Sunshine is not the same as skin exposure

Cutaneous synthesis requires UVB photons to reach **skin**. Several factors interrupt that in an urban Pakistani child:

| Factor | Effect |
|---|---|
| Clothing covering most of the body | blocks UVB |
| Indoor living, narrow streets, high-rise shade, air pollution | reduces incident UVB |
| Dark skin pigmentation | melanin absorbs UVB; several-fold longer exposure needed |
| Maternal vitamin D deficiency | low stores at birth and low breast milk content |
| Prolonged breastfeeding without supplementation | breast milk is a poor source, roughly 20-60 IU/L |
| Glass windows | glass blocks UVB entirely |

```flow
Low cutaneous synthesis + low intake
-> low 25-hydroxyvitamin D
-> reduced intestinal calcium absorption
-> compensatory secondary hyperparathyroidism
-> PTH maintains serum calcium but wastes PHOSPHATE in urine
-> low phosphate, raised alkaline phosphatase
-> failure of mineralisation at the growth plate = RICKETS
```

This explains the biochemistry precisely: calcium low-normal because parathyroid hormone defends it, phosphate low because parathyroid hormone is phosphaturic, alkaline phosphatase high because osteoblasts are working hard on unmineralised matrix.

## Clinical signs by site

| Site | Sign |
|---|---|
| Skull | craniotabes, frontal bossing, delayed fontanelle closure |
| Chest | rachitic rosary (costochondral swelling), Harrison sulcus, pigeon chest |
| Wrists and ankles | widening of the epiphyses |
| Legs | genu varum or valgum, once weight-bearing |
| Spine and pelvis | kyphoscoliosis, narrowed pelvis with later obstetric consequences |
| General | delayed walking, hypotonia, delayed dentition, hypocalcaemic seizures or tetany in infancy |

> Key point: vitamin D deficiency is common in sunny countries, and the paradox resolves once you separate sunshine from skin exposure. It is also common in women who are fully covered, so the mother and infant are frequently deficient together.

## Prevention and treatment

| | Dose |
|---|---|
| Prevention, breastfed infant | 400 IU daily |
| Prevention, pregnancy | 400-600 IU daily, more if deficient |
| Treatment of rickets | 2,000-6,000 IU daily for 8-12 weeks by age, or single high dose (stoss), **with adequate calcium intake** |

Calcium must be given alongside, because giving vitamin D to a child with a low calcium intake mobilises bone and can precipitate hypocalcaemia as mineralisation resumes, the "hungry bone" effect.', '{"0": "Excess dietary calcium does not cause rickets, and the interaction described is backwards: it is phytate and, in very high intake, calcium that can impair absorption of other minerals. Rickets from mineral imbalance occurs with calcium **deficiency**, not excess, as in some African dietary calcium-deficiency rickets.\n\n**Would be correct if** the diet were extremely low in calcium with adequate vitamin D, which produces calcium-deficiency rickets with normal 25-hydroxyvitamin D.", "1": "High animal protein intake has no role in rickets. In this population, inadequate rather than excessive animal food intake is the norm, and milk is a useful source of both calcium and, where fortified, vitamin D.\n\n**Would be correct if** nothing: protein excess does not impair bone mineralisation in children.", "3": "Renal tubular acidosis and other renal causes do produce rickets, and distal RTA should be considered when rickets fails to respond to vitamin D. But nutritional vitamin D deficiency, not renal disease, is overwhelmingly the commonest cause worldwide.\n\n**Would be correct if** the child had a normal vitamin D level with a hyperchloraemic metabolic acidosis and alkaline urine, which points to renal tubular acidosis.", "4": "Vitamin C deficiency causes scurvy, which affects bone through defective collagen and presents with subperiosteal haemorrhage, painful pseudoparalysis, bleeding gums and the characteristic radiological white line of Frankel. It does not produce the rachitic signs described.\n\n**Would be correct if** the child had exquisite limb tenderness, refusal to move, swollen bleeding gums and perifollicular haemorrhages."}'),
  ('CMD-0102', 'Community Medicine', 'Nutrition', 'Zinc and other micronutrients', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which combination correctly pairs a micronutrient with its principal deficiency consequence in a child?', '["Selenium: night blindness and Bitot spots", "Fluoride: megaloblastic anaemia", "Copper: endemic goitre", "Iodine: scurvy with bleeding gums", "Zinc: impaired growth, prolonged diarrhoea, impaired immunity and poor wound healing"]', 0, 4, '## Micronutrients and their deficiency syndromes

| Nutrient | Deficiency consequence |
|---|---|
| **Zinc** | **growth faltering, prolonged and recurrent diarrhoea, impaired cell-mediated immunity, poor wound healing, acrodermatitis, hypogeusia, delayed sexual maturation** |
| Iron | microcytic anaemia, impaired cognition, reduced work capacity |
| Iodine | goitre, cretinism, impaired cognition |
| Vitamin A | night blindness, xerophthalmia, raised measles and diarrhoea mortality |
| Vitamin D | rickets, osteomalacia, hypocalcaemic tetany |
| Vitamin C | scurvy: bleeding gums, perifollicular haemorrhage, poor healing |
| Vitamin B1 (thiamine) | beriberi, Wernicke encephalopathy, infantile beriberi |
| Vitamin B2 (riboflavin) | angular stomatitis, cheilosis, glossitis |
| Niacin | pellagra: dermatitis, diarrhoea, dementia |
| Vitamin B12 and folate | megaloblastic anaemia; B12 also subacute combined degeneration; folate also neural tube defects |
| Selenium | cardiomyopathy (Keshan disease), Kashin-Beck osteoarthropathy |
| Fluoride | dental caries; excess causes fluorosis |
| Copper | anaemia, neutropenia, bone changes, Menkes disease |

## Why zinc matters so much in a diarrhoea programme

```flow
Diarrhoea
-> zinc lost in stool
-> zinc deficiency
-> impaired enterocyte regeneration and immunity
-> longer, more frequent, more severe diarrhoea
=> supplement zinc: breaks the cycle
```

| Zinc in diarrhoea | Effect |
|---|---|
| 20 mg daily for 14 days (10 mg if under 6 months) | duration reduced by about 25%, stool volume by about 30%, and recurrence over the next 2-3 months reduced |

This is why zinc sits alongside low-osmolarity oral rehydration solution as a standard component of diarrhoea management, not an optional extra.

> Key point: zinc deficiency is widespread in diets dominated by unleavened wheat bread, because phytate in whole grain binds zinc and inhibits its absorption. Leavening and fermentation reduce phytate, which is one reason traditional fermentation practices matter nutritionally.

## Sources

| Nutrient | Good sources |
|---|---|
| Zinc | meat, liver, shellfish, eggs, pulses, nuts, whole grains (with phytate caveat) |
| Iron, haem | liver, red meat, fish |
| Iron, non-haem | pulses, dark leafy greens, fortified flour |
| Vitamin A | liver, egg yolk, milk, fortified ghee; beta-carotene in carrots, mango, dark greens |
| Iodine | iodised salt, sea fish |', '{"0": "Night blindness and Bitot spots are vitamin A deficiency. Selenium deficiency causes cardiomyopathy, specifically Keshan disease, and Kashin-Beck osteoarthropathy, in selenium-poor soil regions.\n\n**Would be correct if** the nutrient named were vitamin A.", "1": "Megaloblastic anaemia is due to vitamin B12 or folate deficiency. Fluoride deficiency causes dental caries, and fluoride **excess** causes dental and skeletal fluorosis, which is a real public health problem in parts of Pakistan where groundwater fluoride is high.\n\n**Would be correct if** the nutrient named were vitamin B12 or folate.", "2": "Endemic goitre is iodine deficiency. Copper deficiency causes anaemia unresponsive to iron, neutropenia and bone abnormalities, and the inherited disorder of copper transport is Menkes disease.\n\n**Would be correct if** the nutrient named were iodine.", "3": "Scurvy is vitamin C deficiency. Iodine deficiency causes goitre, cretinism and impaired cognitive development, with no bleeding manifestations.\n\n**Would be correct if** the nutrient named were vitamin C."}'),
  ('CMD-0103', 'Community Medicine', 'Nutrition', 'Milk and infant formula', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which practice does the International Code of Marketing of Breast-milk Substitutes prohibit, and what is the rationale?', '["Free samples and promotional supplies of infant formula to mothers and health facilities, because they undermine the establishment of breastfeeding", "The sale of infant formula in pharmacies, because formula should be available only on prescription", "The manufacture of infant formula altogether, because breastfeeding is always possible", "The use of infant formula in hospitals under any circumstances, including for orphaned infants", "Breastfeeding beyond six months, because complementary food is then required"]', 0, 0, '## What the Code prohibits

| Prohibited |
|---|
| Advertising or promotion of breast-milk substitutes to the public |
| **Free samples to mothers** |
| **Free or subsidised supplies to maternity facilities** |
| Promotion in health facilities, including displays and posters |
| Company representatives advising mothers |
| Gifts or incentives to health workers |
| Pictures of infants or text idealising formula feeding on labels |
| Promotion of products for infants under 6 months |

| Required |
|---|
| Labels must state the superiority of breastfeeding, and the need for professional advice |
| Information to health professionals must be scientific and factual |
| Products must be of adequate quality and appropriate to local conditions |

## The rationale

Lactation is established by suckling in the first days and weeks. A free tin given at discharge displaces feeds during exactly the window in which supply is being set, milk production falls, the mother concludes she has insufficient milk, and by the time the free supply ends she must buy formula she cannot afford.

```flow
Free sample at discharge
-> formula feeds replace some breastfeeds
-> less suckling -> less prolactin -> supply falls
-> "I don''t have enough milk"
-> formula becomes necessary
-> over-dilution to save money + unsafe water
-> malnutrition and diarrhoea
```

> Key point: the Code does not ban formula. It bans **promotion**. Formula is a necessary product for infants who cannot be breastfed, and it belongs on the essential list for that purpose; what the Code prevents is the creation of demand where none need exist.

## Why the consequences are severe in low-income settings

| Problem | Consequence |
|---|---|
| Cost | over-dilution to stretch the tin, so energy and protein intake falls |
| Unsafe water | diarrhoeal disease |
| No means of sterilising bottles | contamination |
| No refrigeration | bacterial multiplication in made-up feeds |
| Loss of the immune factors in breast milk | more infection |

This is why non-breastfed infants in such settings have several times the risk of death from diarrhoea and pneumonia.

## The Baby Friendly Hospital Initiative

| Step, abbreviated |
|---|
| Written breastfeeding policy, staff trained |
| Inform all pregnant women of the benefits |
| Skin-to-skin contact immediately after birth; help initiate within the first hour |
| Show mothers how to breastfeed and maintain lactation |
| Give no food or drink other than breast milk unless medically indicated |
| Rooming-in: keep mother and baby together 24 hours a day |
| Encourage feeding on demand |
| Avoid teats and pacifiers |
| Refer mothers to ongoing support on discharge |', '{"1": "The Code does not restrict where formula is sold or require a prescription. It restricts promotion, and it insists that formula be available to those who need it, of good quality and correctly labelled.\n\n**Would be correct if** nothing: making formula prescription-only would deny it to infants who legitimately need it.", "2": "Breastfeeding is not always possible: maternal death, severe illness, certain medications, infant metabolic disorders such as galactosaemia, and some cases of maternal HIV without access to antiretroviral therapy all require substitutes. The Code explicitly accepts the legitimate need for formula.\n\n**Would be correct if** nothing: the Code''s purpose is to regulate marketing, not to abolish the product.", "3": "Hospitals must be able to feed an infant whose mother has died or cannot feed. What the Code prohibits is routine, promotional or unnecessary use, and free supplies from manufacturers; medically indicated use is permitted.\n\n**Would be correct if** nothing: an absolute ban in hospitals would endanger orphaned and specific-need infants.", "4": "Breastfeeding is recommended to continue to 24 months and beyond, **alongside** complementary food from six months. Complementary feeding adds to breast milk; it does not replace it.\n\n**Would be correct if** nothing: the recommendation is to continue breastfeeding, not to stop it."}'),
  ('CMD-0104', 'Community Medicine', 'Nutrition', 'Lathyrism and food toxins', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'In a drought-affected rural area, several young men develop a spastic paraparesis with scissoring gait over weeks, with no sensory loss and no bladder involvement. Their diet has consisted largely of one pulse for several months. Which condition is this, and what is the responsible agent?', '["Epidemic dropsy, from argemone oil contaminating mustard oil", "Aflatoxicosis, from Aspergillus flavus on groundnuts", "Endemic fluorosis, from high fluoride groundwater", "Neurolathyrism, from the excitotoxic amino acid beta-ODAP in Lathyrus sativus (khesari dal)", "Ergotism, from Claviceps purpurea on rye"]', 3, 3, '## The clinical picture and its cause

Neurolathyrism is a crippling spastic paraparesis of the lower limbs, affecting mainly young men, caused by prolonged heavy consumption of the pulse *Lathyrus sativus*, known as khesari dal or grass pea.

| Feature | Detail |
|---|---|
| Toxin | beta-N-oxalyl-amino-L-alanine (beta-ODAP, formerly BOAA) |
| Mechanism | an excitotoxic analogue of glutamate acting at AMPA receptors; selective damage to upper motor neurones, the Betz cells and corticospinal tracts |
| Who | adolescent and young adult males, disproportionately |
| Onset | weeks to months of heavy intake, often with a sudden onset of leg stiffness |
| Signs | spastic paraparesis, scissoring gait, exaggerated reflexes, extensor plantars, **sensation and bladder spared** |
| Course | irreversible once established |

```flow
Drought: other crops fail
-> Lathyrus survives (hardy, drought resistant)
-> becomes the staple by necessity
-> beta-ODAP accumulates
-> upper motor neurone excitotoxicity
-> permanent spastic paraparesis
```

> Key point: the sparing of sensation and bladder function is what marks this out as a pure upper motor neurone, corticospinal disorder, distinguishing it from a compressive myelopathy or transverse myelitis, which affect sensory tracts and bladder as well.

## Prevention

| Measure |
|---|
| Ban or discourage cultivation and sale, where enforceable |
| Education against sole dependence on the pulse |
| Detoxification: steeping in hot water and discarding it, or parboiling, removes much of the toxin |
| Dietary diversification and food security during drought |
| Breeding of low-ODAP varieties |
| Fortification of the diet with other pulses and cereals |

## The other food toxins for comparison

| Condition | Agent | Source | Picture |
|---|---|---|---|
| Epidemic dropsy | sanguinarine | argemone oil adulterating mustard oil | bilateral pitting oedema, glaucoma, cardiac failure, erythema |
| Aflatoxicosis | aflatoxin B1 from *Aspergillus flavus* | damp-stored groundnut, maize | acute hepatitis; chronic exposure causes hepatocellular carcinoma, synergising with hepatitis B |
| Ergotism | ergot alkaloids from *Claviceps purpurea* | infected rye, bajra | gangrenous (vasospasm) or convulsive forms |
| Endemic fluorosis | fluoride | groundwater above 1.5 mg/L | mottled teeth, skeletal fluorosis, genu valgum |
| Cassava neuropathy (konzo) | cyanogenic glycosides | inadequately processed bitter cassava | spastic paraparesis, so a genuine mimic of lathyrism |', '{"0": "Epidemic dropsy is caused by argemone oil adulterating mustard oil, and it presents with bilateral pitting oedema of the legs, erythema, glaucoma and cardiac failure, not with a spastic paraparesis.\n\n**Would be correct if** the men had painless bilateral leg oedema, skin erythema and visual symptoms after consuming adulterated mustard oil.", "1": "Aflatoxin is hepatotoxic and hepatocarcinogenic. Acute poisoning presents with jaundice, vomiting and hepatic failure, and chronic exposure with hepatocellular carcinoma. It has no neurological syndrome of this kind.\n\n**Would be correct if** the presentation were acute hepatitis or jaundice in a group eating mouldy stored groundnuts or maize.", "2": "Skeletal fluorosis does cause disabling bone and joint disease, with genu valgum, limited spinal movement and sometimes neurological compression from vertebral osteophytes, so it is a cause of crippling in some Pakistani districts. But it produces skeletal deformity and secondary compression rather than a pure corticospinal paraparesis, and it develops over years, with mottled teeth as an early clue.\n\n**Would be correct if** the men had mottled teeth, bone pain, restricted spinal movement and radiological osteosclerosis after years of high-fluoride water.", "4": "Ergotism gives either the gangrenous form, with burning extremity pain and peripheral vascular occlusion, or the convulsive form, with seizures and psychosis. Neither matches a slowly progressive spastic paraparesis.\n\n**Would be correct if** the presentation were burning limb pain progressing to gangrene, or seizures and hallucinations, after eating ergot-infected grain."}'),
  ('CMD-0105', 'Community Medicine', 'Nutrition', 'Nutrition programmes in Pakistan', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Which description correctly matches a nutrition intervention delivered through Pakistan''s health system with its target and mechanism?', '["Monthly iron injections for all schoolchildren to prevent anaemia", "Universal protein powder distribution to all households to prevent kwashiorkor", "Biannual vitamin A supplementation for children 6-59 months, delivered with immunisation campaigns, to reduce xerophthalmia and all-cause child mortality", "Routine growth hormone for stunted children to reverse stunting", "Mandatory intravenous micronutrient infusion at every antenatal visit"]', 2, 2, '## Vitamin A supplementation: the model intervention

| Feature | Detail |
|---|---|
| Target | children 6-59 months, and postpartum women in some protocols |
| Dose | 100,000 IU at 6-11 months; 200,000 IU every 6 months from 12-59 months |
| Delivery | child health weeks, national immunisation days, routine EPI contacts, lady health workers |
| Effect | prevents xerophthalmia and blindness; reduces all-cause under-five mortality by roughly 12-24% where deficiency is prevalent |
| Why biannual | vitamin A is fat soluble and stored in the liver, so a large dose lasts months |

```flow
High-dose vitamin A
-> stored in hepatic stellate cells
-> released steadily as retinol bound to RBP
-> maintains epithelial integrity and immune function
-> fewer deaths from measles and diarrhoea
```

> Key point: the mortality benefit, not the eye disease alone, is what makes this one of the most cost-effective child survival interventions available. Vitamin A maintains epithelial barriers and immune function, so deficiency raises case fatality from measles and diarrhoea sharply.

## Pakistan''s nutrition interventions through the health system

| Intervention | Target |
|---|---|
| Vitamin A, biannual high dose | children 6-59 months |
| Iron and folic acid | pregnant women; adolescent girls in some programmes |
| Zinc with low-osmolarity ORS | every child with diarrhoea |
| Deworming, albendazole or mebendazole | preschool and school-age children in endemic areas |
| Therapeutic feeding (RUTF) through CMAM | severe acute malnutrition |
| Supplementary feeding | moderate acute malnutrition, pregnant and lactating women |
| Universal salt iodisation | whole population |
| Wheat flour fortification with iron and folic acid; oil and ghee with vitamins A and D | whole population |
| Infant and young child feeding counselling | mothers of children under two |

## Why the fat-soluble and water-soluble logic differs

| | Storage | Dosing implication |
|---|---|---|
| Fat soluble: A, D, E, K | stored in liver and fat | intermittent high dose possible; overdose possible |
| Water soluble: B group, C | little storage, excreted | need regular intake; overdose rare |

This is precisely why vitamin A can be given twice a year while iron and folic acid must be taken daily or at least weekly, and it is also why vitamin A dosing must be recorded, since excess causes raised intracranial pressure, bulging fontanelle, vomiting and, in pregnancy, teratogenicity.', '{"0": "Iron is given orally for prevention of anaemia. Injectable iron is reserved for specific indications, mainly severe anaemia with intolerance of or failure to respond to oral iron, and it is unsuitable for mass programmes because of cost, the need for supervised administration and the risk of hypersensitivity.\n\n**Would be correct if** the programme described weekly iron and folic acid **tablets** for adolescent girls, which is a recognised intervention.", "1": "Protein powder distribution reflects an outdated view that protein deficiency is the central problem. The deficit in most undernourished populations is total energy plus micronutrients, and the modern therapeutic product is ready-to-use therapeutic food, which is energy dense with added micronutrients, given to the specific children who need it rather than to all households.\n\n**Would be correct if** the question described ready-to-use therapeutic food given to children with severe acute malnutrition through a CMAM programme.", "3": "Growth hormone has no role in nutritional stunting, which results from inadequate nutrition and repeated infection rather than from growth hormone deficiency. It is expensive, requires injection and would not work.\n\n**Would be correct if** the child had documented growth hormone deficiency, which is an endocrine diagnosis entirely distinct from stunting.", "4": "Intravenous micronutrients at antenatal visits would be dangerous, unaffordable and unnecessary: oral iron and folic acid are effective, cheap and safe, and intravenous access at every visit would introduce infection risk.\n\n**Would be correct if** nothing: no antenatal programme uses routine intravenous micronutrients."}'),
  ('CMD-0106', 'Community Medicine', 'Environmental and occupational health', 'Excreta disposal', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A village has no sewerage. A sanitation programme must choose a latrine design. Which option best meets the requirements of safe excreta disposal where water for flushing is scarce and groundwater is 15 metres deep?', '["An open trench latrine used communally, which is the cheapest option", "A ventilated improved pit latrine, which controls odour and flies by a vent pipe with a dark superstructure, and requires no water", "A bucket latrine emptied daily by a sweeper", "A conventional cistern-flush water closet connected to a soak pit", "A simple unlined pit with no cover, sited next to the hand pump"]', 1, 1, '## Why the ventilated improved pit latrine

| Requirement | How the VIP latrine meets it |
|---|---|
| No water needed | dry system, no flush |
| Odour controlled | vent pipe carries gases above the roof; airflow driven by wind and solar heating of a dark pipe |
| Flies controlled | flies are attracted to light, so a **dark** superstructure plus a fly screen at the top of the vent traps those that enter from the pit and emerge toward the light in the pipe |
| Excreta isolated from human contact | covered squat hole over a lined pit |
| Groundwater protected | pit base kept at least 2-3 m above the water table, and sited at least 30 m from and downhill of any well |

```flow
Dark superstructure, lit vent pipe
-> flies from the pit fly UP the pipe toward light
-> trapped by the screen, die
-> odour drawn up the warm pipe and out above roof level
=> no smell inside, no fly escape
```

## The sanitation ladder

| Rung | Description |
|---|---|
| Open defecation | no facility |
| Unimproved | pit without a slab, hanging or bucket latrine |
| Limited | improved facility shared between households |
| Basic | improved facility not shared |
| Safely managed | improved, not shared, with excreta safely treated or disposed of |

> Key point: the health gain from sanitation depends on **community-wide** coverage, not individual ownership. One household with a latrine in a village that otherwise defecates in the open gains relatively little, because the environment remains contaminated. This is the rationale for community-led total sanitation approaches aimed at open-defecation-free status rather than a count of latrines built.

## The diseases prevented

| Route | Diseases |
|---|---|
| Faeco-oral, water borne | cholera, typhoid, hepatitis A and E, rotavirus, shigellosis, amoebiasis, giardiasis |
| Soil transmitted | ascaris, hookworm, trichuris, strongyloides |
| Water washed | trachoma, scabies, skin and eye infection |
| Vector related | filariasis from culicine breeding in polluted water |

Hookworm deserves particular mention, since it penetrates the skin of bare feet from soil contaminated by faeces, so sanitation plus footwear is the preventive pair.

## Siting rules worth remembering

| Rule |
|---|
| At least 30 m from any water source, and downhill of it |
| Pit base at least 2 m, preferably 3 m, above the highest water table |
| Not in a flood-prone spot |
| Close enough to the house to be used at night, especially by women and children |', '{"0": "Open trench latrines are used only in acute emergencies as a short-term measure, because they offer no fly or odour control, no privacy and poor containment. They are not a sanitation solution for a village.\n\n**Would be correct if** the setting were the first days of a refugee emergency, where trench latrines are a recognised temporary expedient before better facilities are built.", "2": "Bucket latrines require manual handling of fresh excreta, which exposes the worker to infection, is unacceptable on grounds of human dignity, and is prohibited or being phased out in most jurisdictions.\n\n**Would be correct if** nothing: manual scavenging is a practice to be abolished, not a design to be chosen.", "3": "A cistern-flush water closet needs a reliable piped water supply, which the question states is not available. A soak pit is acceptable for the effluent of a septic tank where the water table is deep, but the flush requirement is the problem.\n\n**Would be correct if** piped water were available and sufficient, where a pour-flush or cistern-flush latrine with a septic tank and soak pit is a good solution.", "4": "An uncovered unlined pit beside the hand pump violates every siting and containment principle: flies and animals have access, the pit may collapse, and faecal organisms will reach the well.\n\n**Would be correct if** nothing: this is the arrangement that causes the outbreaks sanitation exists to prevent."}'),
  ('CMD-0107', 'Community Medicine', 'Environmental and occupational health', 'Occupational health services', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A factory employs 600 workers. Which examination should be performed before a worker is placed in a job involving exposure to a hazardous dust, and what is its primary purpose?', '["A pre-placement examination, to assess fitness for the specific job and establish a baseline against which future changes can be measured", "A pre-employment examination, whose main purpose is to exclude any worker with a chronic illness from the workforce", "No examination; periodic examinations alone are sufficient", "A post-exposure examination only, performed after any symptomatic episode", "An exit examination at the end of employment, which is the only legally required examination"]', 0, 0, '## The purposes of occupational health examinations

| Examination | Timing | Purpose |
|---|---|---|
| **Pre-placement** | before starting a specific job | assess fitness **for that job**; record a baseline (spirometry, audiogram, chest radiograph, blood indices as relevant) |
| Periodic | at set intervals during employment | detect early effects while they are still reversible or before progression |
| Return to work | after illness or injury | assess fitness to resume, with adjustments |
| Exit | on leaving | document the state of health at departure; medico-legal record |

> Key point: the modern term is **pre-placement**, not pre-employment, and the change of word carries the change of purpose. The aim is to match the worker to a suitable job, not to screen people out of employment. Excluding workers with chronic illness is discriminatory, and the proper response to an unsuitable exposure is to place the person in a different job or to control the hazard.

## Why the baseline matters

```flow
Baseline spirometry and chest film recorded on day 1
-> periodic repeats at defined intervals
-> a fall in FEV1 greater than expected for age is DETECTABLE
-> worker removed from exposure, control measures reviewed
=> without a baseline, individual decline is invisible
```

A single abnormal value years later cannot be interpreted without the starting point, which is also decisive for any later claim of occupational causation.

## The core functions of an occupational health service

| Function |
|---|
| Identification and assessment of workplace hazards: walk-through survey, monitoring, measurement against exposure limits |
| Control of hazards by the hierarchy: elimination, substitution, engineering, administrative, personal protection |
| Health surveillance: pre-placement, periodic and return-to-work examinations |
| Treatment of occupational injury and illness, and first aid provision |
| Immunisation where indicated: hepatitis B for health workers, tetanus |
| Health education and training, including on the hazard itself |
| Record keeping, notification of occupational disease, and compensation support |
| Attention to welfare: drinking water, sanitation, canteen, rest, working hours |

## The notifiable occupational diseases

In most jurisdictions these include pneumoconioses, occupational asthma, noise-induced hearing loss, lead and other heavy metal poisoning, occupational dermatitis, occupational cancers such as mesothelioma and bladder cancer from aromatic amines, and musculoskeletal disorders. Notification serves surveillance, compensation and workplace inspection.

## Why 600 workers matters

Most national legislation sets a workforce threshold above which a factory must provide an occupational health service, an ambulance room, a first-aid trained person and a medical officer. A factory of 600 is above the threshold in most such laws, so this is a legal duty and not a voluntary benefit.', '{"1": "Using the examination to exclude anyone with a chronic illness is discriminatory, is prohibited under disability and employment law in many jurisdictions, and is not its purpose. Fitness is assessed in relation to the specific job, and reasonable adjustment or alternative placement is the proper response.\n\n**Would be correct if** nothing: this describes the historical misuse of pre-employment screening, which is why the terminology changed.", "2": "Periodic examinations without a baseline cannot distinguish an occupational effect from a pre-existing condition or from normal ageing, which undermines both the clinical purpose and any compensation claim.\n\n**Would be correct if** nothing: the baseline is what makes the periodic examinations interpretable.", "3": "Waiting for symptoms defeats the purpose of surveillance. Pneumoconiosis, noise-induced hearing loss and many chemical effects are irreversible by the time symptoms appear.\n\n**Would be correct if** the question concerned the investigation of an acute exposure incident, where post-exposure assessment and biological monitoring are indeed appropriate.", "4": "An exit examination is valuable for documenting health at departure and for later medico-legal purposes, but it is the least useful of the four for protecting the worker, since by then the exposure is over and any damage is done.\n\n**Would be correct if** the question asked which examination documents the worker''s health state at the end of employment for compensation purposes."}'),
  ('CMD-0108', 'Community Medicine', 'Environmental and occupational health', 'Pesticide poisoning', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A cotton farm worker is brought in with pinpoint pupils, profuse salivation, bronchorrhoea, bradycardia, vomiting and muscle fasciculation after spraying a pesticide. What is the mechanism, and which two drugs form the mainstay of treatment?', '["Blockade of sodium channels; lidocaine and magnesium", "Inhibition of cytochrome oxidase; hydroxocobalamin and sodium thiosulphate", "Inhibition of acetylcholinesterase, causing accumulation of acetylcholine; atropine for the muscarinic effects and pralidoxime to reactivate the enzyme", "Uncoupling of oxidative phosphorylation; dantrolene and cooling", "Blockade of GABA receptors; diazepam alone with no antidote"]', 2, 2, '## The toxidrome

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
| Nicotinic | **M**uscle fasciculation, weakness, **T**achycardia, **W**eakness, **H**ypertension, **F**asciculation | MTWHF (the weekdays) |
| Central | confusion, seizures, coma, respiratory depression | - |

Death is from respiratory failure: bronchorrhoea and bronchospasm flood the airway, the respiratory muscles are paralysed by depolarising blockade, and the central respiratory drive is depressed.

## Treatment

| Drug | Action | Endpoint |
|---|---|---|
| **Atropine** | competitively blocks muscarinic receptors | **drying of secretions and clear chest**, not pupil size or heart rate; doubling doses until achieved, then infusion |
| **Pralidoxime (or obidoxime)** | reactivates acetylcholinesterase before it "ages" | nicotinic effects, muscle weakness |
| Diazepam | seizure control, reduces central toxicity | seizures |
| Oxygen, airway, ventilation | supports the lethal mechanism | - |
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

The means-restriction point matters greatly: pesticide self-poisoning is among the commonest methods of suicide in rural South Asia, and national bans on the most lethal compounds have produced measurable falls in overall suicide rates.', '{"0": "Sodium channel blockade with these antidotes does not describe any pesticide toxidrome. Pyrethroids act on sodium channels, prolonging their opening, but they cause paraesthesia, tremor and in severe cases seizures, not a cholinergic syndrome, and lidocaine is not the treatment.\n\n**Would be correct if** the poisoning were a severe local anaesthetic or class I antiarrhythmic toxicity, where sodium channel blockade is the mechanism.", "1": "Inhibition of cytochrome oxidase with hydroxocobalamin and thiosulphate is cyanide poisoning, which presents with sudden collapse, severe lactic acidosis and a normal or high venous oxygen saturation, without cholinergic features.\n\n**Would be correct if** the patient had collapsed after smoke inhalation or cyanide exposure with profound lactic acidosis.", "3": "Uncoupling of oxidative phosphorylation describes dinitrophenol and the substituted phenol herbicides, which cause hyperthermia, sweating and tachycardia. Dantrolene and cooling belong to malignant hyperthermia management, and the picture is not cholinergic.\n\n**Would be correct if** the patient were hyperthermic and tachycardic after exposure to a dinitrophenol compound, or had malignant hyperthermia under anaesthesia.", "4": "GABA receptor blockade describes organochlorines such as lindane and endosulfan, which cause seizures and are managed with benzodiazepines and supportive care, with no specific antidote. But those patients do not have miosis, salivation and bronchorrhoea.\n\n**Would be correct if** the patient had presented with seizures after organochlorine exposure, where diazepam and supportive care are indeed the management."}'),
  ('CMD-0109', 'Community Medicine', 'Environmental and occupational health', 'Water supply quantity and treatment', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A rural water supply scheme draws from a surface reservoir. Which sequence correctly describes conventional treatment, and which step is primarily responsible for removing turbidity?', '["Disinfection, then filtration, then coagulation; disinfection removes turbidity", "Filtration, then boiling, then storage; boiling removes turbidity", "Aeration, then fluoridation, then distribution; fluoridation removes turbidity", "Sedimentation alone is sufficient for a surface source; no other step is needed", "Coagulation and flocculation, sedimentation, filtration, then disinfection; coagulation and flocculation followed by sedimentation and filtration remove turbidity"]', 0, 4, '## The conventional treatment train

```flow
Raw surface water (turbid, with organisms)
-> SCREENING: removes debris
-> AERATION: removes taste, odour, iron, manganese, CO2
-> COAGULATION (alum) + FLOCCULATION: fine particles clump
-> SEDIMENTATION: flocs settle out
-> FILTRATION (rapid or slow sand): removes remaining particles,
   most bacteria, cysts and helminth ova
-> DISINFECTION (chlorination): kills remaining pathogens,
   leaves a protective residual
-> storage and distribution
```

| Step | Chief function |
|---|---|
| Screening | gross debris |
| Aeration | dissolved gases, iron, manganese, taste and odour |
| Coagulation and flocculation | aggregate colloidal particles so they can settle |
| Sedimentation | removes the flocs, and with them most turbidity |
| **Filtration** | final turbidity removal; 98-99% of bacteria, plus cysts and ova which chlorine does not reliably kill |
| Disinfection | kills remaining bacteria and viruses; provides residual protection |

> Key point: disinfection cannot substitute for the earlier steps. Chlorine is consumed by organic matter, is shielded by particles, and does **not** reliably kill *Cryptosporidium* oocysts or *Giardia* cysts at usual doses. Those are removed physically, by coagulation, sedimentation and filtration. That is why the order matters: clarify first, then disinfect.

## Alum coagulation, in brief

Aluminium sulphate hydrolyses to form aluminium hydroxide floc, which neutralises the negative surface charge on colloidal clay and organic particles so they can aggregate. Optimum pH is about 6.5 to 7.5, and the dose is set by a jar test on the actual raw water, because the demand varies with turbidity and organic load.

## Slow versus rapid sand filtration

| | Slow sand | Rapid sand |
|---|---|---|
| Rate | 0.1-0.4 m/h | 5-15 m/h |
| Mechanism | biological: the schmutzdecke, a living mat at the surface | mainly physical and chemical |
| Needs prior coagulation | usually no | yes |
| Bacterial removal | excellent, 99.9% | good, 99%, relies on disinfection after |
| Land required | large | small |
| Operation | simple, scraping of the top layer | backwashing, skilled operation |
| Suits | rural schemes with low turbidity and available land | urban works with variable high turbidity |

## Household and small-scale treatment

| Method | Notes |
|---|---|
| Boiling | rolling boil for 1 minute; kills all pathogens; does **not** remove turbidity, chemicals or taste |
| Chlorine tablets or solution | effective against bacteria and viruses; poor against *Cryptosporidium*; needs clear water |
| Ceramic or membrane filters | remove protozoa and bacteria |
| Solar disinfection (SODIS) | clear PET bottles in sunlight, needs low turbidity |
| Three-pot system, cloth filtration | reduces turbidity and, for cholera, substantially reduces risk |', '{"0": "Disinfection does not remove turbidity, and applying it first wastes the chlorine on organic matter while particles shield the organisms. Coagulation after filtration serves no purpose.\n\n**Would be correct if** nothing: the sequence is the reverse of correct practice.", "1": "Boiling kills pathogens but leaves every particle, dissolved salt and chemical exactly where it was, so turbid water remains turbid after boiling.\n\n**Would be correct if** the question asked which household method most reliably kills all pathogens, where boiling is the answer.", "2": "Fluoridation adjusts fluoride concentration to prevent dental caries, at about 0.7 to 1.0 mg/L, and has nothing to do with turbidity. In parts of Pakistan the problem is fluoride **excess** in groundwater, requiring defluoridation rather than addition.\n\n**Would be correct if** the question concerned caries prevention in a community with low natural fluoride.", "3": "Plain sedimentation removes only the coarser suspended matter and leaves colloidal turbidity, bacteria, viruses and protozoa. A surface source needs the full train.\n\n**Would be correct if** the source were deep groundwater of low turbidity and good bacteriological quality, where disinfection alone may suffice."}'),
  ('CMD-0110', 'Community Medicine', 'Environmental and occupational health', 'Ergonomics and musculoskeletal disorders', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Workers at a garment factory doing repetitive sewing develop wrist pain, numbness in the thumb, index and middle fingers, and night-time symptoms relieved by shaking the hand. Which approach addresses the cause rather than the symptom?', '["Wrist splints issued to every worker, with no change to the task", "Ergonomic redesign of the workstation and task: tool and seat design, wrist posture, cycle time, job rotation and rest breaks", "Analgesics provided at the factory clinic as required", "Surgical decompression for all affected workers, after which they return to the same task", "Replacing affected workers with new recruits"]', 1, 1, '## The condition and its cause

The distribution (thumb, index, middle and radial half of ring finger), nocturnal symptoms and relief by shaking the hand are carpal tunnel syndrome, from median nerve compression beneath the flexor retinaculum. Repetitive forceful wrist flexion and extension, awkward wrist posture, vibration and sustained grip all raise carpal tunnel pressure.

```flow
Repetitive wrist flexion/extension + sustained grip
-> raised carpal tunnel pressure
-> impaired median nerve microcirculation
-> oedema, demyelination
-> sensory symptoms first, then thenar wasting
=> remove the ergonomic cause or it recurs after any treatment
```

## Ergonomic intervention: fitting the job to the worker

| Element | Change |
|---|---|
| Tool design | handles that keep the wrist neutral; reduce grip force required; reduce vibration |
| Workstation height and layout | elbow at about 90 degrees, work within easy reach, wrist neutral |
| Seating | adjustable height, lumbar support, footrest |
| Task organisation | reduce repetition rate, increase cycle time, job rotation, micro-breaks |
| Training | posture, technique, early reporting of symptoms |
| Environment | lighting so workers do not adopt awkward postures to see |

> Key point: ergonomics means **fitting the task to the worker**, not training the worker to endure the task. A splint, an analgesic or an operation all leave the worker returning to the same movement that caused the problem, so recurrence is near certain.

## The wider burden

Work-related musculoskeletal disorders are among the commonest occupational conditions worldwide and the leading cause of sickness absence and of disability-adjusted life years lost from work. The group includes:

| Disorder | Typical exposure |
|---|---|
| Carpal tunnel syndrome | repetitive wrist work, vibration, forceful grip |
| Tenosynovitis, de Quervain | repetitive thumb and wrist movement |
| Lateral and medial epicondylitis | repetitive gripping and forearm rotation |
| Rotator cuff disorders | overhead work |
| Low back pain | manual handling, lifting with trunk flexion and twisting, whole-body vibration, prolonged sitting |
| Hand-arm vibration syndrome | vibrating tools; blanching of fingers, sensory loss |

## Manual handling, as the companion problem

| Principle |
|---|
| Eliminate the lift: mechanical aids, trolleys, hoists, better layout |
| Reduce the load, or split it |
| Keep the load close to the body, between knee and shoulder height |
| Avoid twisting while loaded |
| Team lifting for awkward loads |
| Training is the weakest control, as always |

Note the hierarchy again: redesign beats behaviour. Back-pain prevention programmes based on lifting training alone have a poor record, while those that change the task and the equipment succeed.', '{"0": "Splints can relieve nocturnal symptoms and are a reasonable adjunct, particularly worn at night. But issuing them without changing the task means the causative exposure continues through every working day, and splints worn during work can themselves force compensatory awkward postures.\n\n**Would be correct if** splinting were used as symptomatic treatment alongside ergonomic change, or in pregnancy-related carpal tunnel syndrome that will resolve spontaneously.", "2": "Analgesics relieve pain without altering compression, and they allow the worker to continue the damaging movement with less warning, risking progression to axonal loss and thenar wasting.\n\n**Would be correct if** short-term analgesia were given while the ergonomic assessment and modification were being arranged.", "3": "Surgical decompression is effective for established carpal tunnel syndrome with significant nerve compromise, so it has a clear clinical role. But returning the worker to the unchanged task invites recurrence, and operating on a series of workers from the same production line should prompt a workplace investigation, not a surgical list.\n\n**Would be correct if** an individual had severe symptoms with electrophysiological evidence of significant compression that had failed conservative management, **with** the workstation also modified.", "4": "Replacing affected workers transfers the hazard to new people and conceals the problem. It is also the practice that makes occupational disease invisible in surveillance data, since the affected leave the workforce and are never counted.\n\n**Would be correct if** nothing: this is the opposite of occupational health practice and would breach employment and safety law in most jurisdictions."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('CMD-0111', 'Community Medicine', 'Maternal and child health', 'Emergency obstetric care', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A woman delivers at a rural health centre and bleeds heavily immediately afterwards. The uterus is soft and poorly contracted. Which is the correct first sequence of actions?', '["Immediate laparotomy for hysterectomy", "Insert a urinary catheter and observe for one hour before acting", "Give tranexamic acid alone and arrange transfer", "Perform manual removal of the placenta before any uterotonic", "Uterine massage and a uterotonic (oxytocin, or misoprostol if oxytocin is unavailable), with simultaneous intravenous access, fluids and a call for help"]', 0, 4, '## The causes of postpartum haemorrhage: the four Ts

| Cause | Share | Clue |
|---|---|---|
| **Tone**: uterine atony | about 70% | soft, boggy uterus |
| **Trauma**: tears, rupture, inversion | about 20% | well-contracted uterus but continued bleeding |
| **Tissue**: retained placenta or clots | about 10% | placenta incomplete or undelivered |
| **Thrombin**: coagulopathy | about 1% | oozing from puncture sites, non-clotting blood |

A soft, poorly contracted uterus is atony, the commonest cause, and it responds to massage and uterotonics.

```flow
PPH recognised
-> CALL FOR HELP + ABC
-> rub up the fundus (bimanual massage)
-> OXYTOCIN 10 IU IM, or infusion
   (misoprostol 800 mcg sublingual if no oxytocin/no cold chain)
-> two large IV lines, crystalloid, blood cross-matched
-> empty the bladder, examine for tears, check placenta complete
-> tranexamic acid 1 g IV within 3 hours
-> still bleeding? bimanual compression, aortic compression,
   balloon tamponade, NASG, then surgical measures
```

> Key point: the single greatest determinant of survival is **speed**. A woman can exsanguinate from postpartum haemorrhage in under two hours, and the actions above are performed simultaneously rather than in sequence. Blood loss is routinely underestimated by half at the bedside, so act on the clinical state, not on the estimate.

## Prevention: active management of the third stage

| Component |
|---|
| Prophylactic uterotonic within one minute of birth: oxytocin 10 IU IM is first choice; heat-stable carbetocin or misoprostol where cold chain fails |
| Controlled cord traction with counter-traction on the uterus, by a skilled provider |
| Uterine massage after delivery of the placenta, with assessment of tone |

This reduces the incidence of postpartum haemorrhage by about 60%, which is why a uterotonic at every birth is the single highest-impact intervention for maternal mortality in Pakistan, where haemorrhage is the leading cause of maternal death.

## The signal functions of emergency obstetric care

| Basic (BEmOC), 7 functions |
|---|
| Parenteral antibiotics |
| Parenteral uterotonics |
| Parenteral anticonvulsants (magnesium sulphate) |
| Manual removal of the placenta |
| Removal of retained products |
| Assisted vaginal delivery |
| Neonatal resuscitation |

| Comprehensive (CEmOC) adds |
|---|
| Caesarean section |
| Blood transfusion |

The standard is at least 5 BEmOC and 1 CEmOC facility per 500,000 population, functioning 24 hours a day. A facility that can perform all seven basic functions but has no uterotonic in stock performs none of them, which is why availability of the drug, not the designation of the building, is what should be monitored.', '{"0": "Hysterectomy is the last resort, used after uterotonics, tamponade and conservative surgical measures have failed, and it is not available at a rural health centre. Going straight to it would be both impossible here and wrong even where it is possible.\n\n**Would be correct if** bleeding continued despite uterotonics, tamponade and conservative surgery in a facility with surgical capability, where hysterectomy is life-saving.", "1": "Emptying the bladder is a genuine part of management, because a full bladder impedes uterine contraction, so the action is not useless. But observing for an hour while a woman bleeds from atony is fatal delay.\n\n**Would be correct if** catheterisation were performed as one of several simultaneous steps, which it should be, rather than as a reason to wait.", "2": "Tranexamic acid reduces death from bleeding when given within three hours and should be given, but it is an adjunct. It does not contract the uterus, and transferring a bleeding woman without first controlling the atony means she bleeds in the vehicle.\n\n**Would be correct if** tranexamic acid were given alongside massage, uterotonics and resuscitation, which is the correct combined approach.", "3": "Manual removal is the treatment for a **retained** placenta, which is the Tissue cause. Here the uterus is soft, which points to atony, and the question gives no indication that the placenta is undelivered. Manual removal without indication risks infection, haemorrhage and uterine inversion.\n\n**Would be correct if** the placenta were undelivered after 30 minutes with active bleeding, where manual removal under analgesia and antibiotic cover is indicated."}'),
  ('CMD-0112', 'Community Medicine', 'Maternal and child health', 'Pre-eclampsia and eclampsia', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A woman at 34 weeks has a blood pressure of 170/115 mmHg, 3+ proteinuria, headache and epigastric pain, and then has a generalised seizure. Which drug is first choice for the seizure and for preventing further seizures, and why?', '["Intravenous diazepam, because it acts fastest on any seizure", "Intravenous phenytoin, because it is the standard anticonvulsant for generalised seizures", "Nifedipine, because controlling blood pressure is sufficient to stop the seizures", "Magnesium sulphate, which is superior to diazepam and phenytoin in preventing recurrent eclamptic seizures and reduces maternal death", "Thiopentone with intubation as the first-line measure in all cases"]', 3, 3, '## Why magnesium sulphate

Large randomised trials, chiefly the Magpie trial and the eclampsia collaborative trials, established that magnesium sulphate is superior to both diazepam and phenytoin for preventing recurrent eclamptic seizures, and that it reduces maternal mortality. It also halves the risk of progression from pre-eclampsia to eclampsia.

| Comparison | Result |
|---|---|
| Magnesium versus diazepam | fewer recurrent seizures, fewer maternal deaths |
| Magnesium versus phenytoin | fewer recurrent seizures, fewer pneumonias and ICU admissions |
| Magnesium versus placebo in severe pre-eclampsia | eclampsia risk more than halved |

```flow
Eclamptic seizure
-> protect airway, left lateral, oxygen, do not restrain
-> MAGNESIUM SULPHATE loading dose
   4 g IV over 5-20 min (+ 10 g IM in the Pritchard regimen)
-> maintenance 1 g/h IV, or 5 g IM alternate buttocks 4-hourly
-> continue 24 h after the last seizure or after delivery
-> control BP: labetalol, hydralazine or nifedipine
-> DELIVER: definitive treatment is delivery
```

> Key point: magnesium is an anticonvulsant **for eclampsia specifically**, not a general anticonvulsant. Antihypertensives lower blood pressure and prevent maternal stroke, but they do not prevent seizures; magnesium prevents seizures but is not an antihypertensive. Both are needed, and neither replaces the other.

## Monitoring magnesium

Toxicity is dose related and is monitored clinically, not by levels in most settings.

| Sign | Approximate level |
|---|---|
| Therapeutic | 2-3.5 mmol/L |
| **Loss of patellar reflex** | 3.5-5 mmol/L: the first warning |
| Respiratory depression | 5-6.5 mmol/L |
| Cardiac arrest | above 12 mmol/L |

| Before each dose, check |
|---|
| Patellar reflex present |
| Respiratory rate above 16 per minute |
| Urine output above 30 mL/h in the previous 4 hours (magnesium is renally excreted) |

**Antidote: calcium gluconate 1 g (10 mL of 10%) intravenously.**

## The definitive treatment

Delivery. Magnesium and antihypertensives stabilise the woman so that delivery can be undertaken safely; they are not a treatment for the disease, whose origin is the placenta. At 34 weeks with severe features and eclampsia, delivery proceeds after stabilisation, by the quickest safe route.

## Severe features of pre-eclampsia

| Feature |
|---|
| Systolic 160 mmHg or more, or diastolic 110 mmHg or more |
| Thrombocytopenia, raised transaminases, raised creatinine |
| Pulmonary oedema |
| Headache, visual disturbance, epigastric or right upper quadrant pain |
| Eclampsia |
| HELLP syndrome: haemolysis, elevated liver enzymes, low platelets |', '{"0": "Diazepam does terminate seizures and is used where magnesium is genuinely unavailable, so it is not useless. But it is inferior for preventing recurrence, and it causes maternal and neonatal respiratory depression and sedation that obscures neurological assessment.\n\n**Would be correct if** magnesium sulphate were entirely unavailable, where diazepam is the recognised second choice.", "1": "Phenytoin is appropriate for status epilepticus of other causes but is inferior to magnesium in eclampsia, with more recurrent seizures and more complications in the trials, and it requires careful rate-controlled administration with cardiac monitoring.\n\n**Would be correct if** the seizure were due to a pre-existing epilepsy rather than eclampsia, where conventional anticonvulsants apply.", "2": "Antihypertensives are essential to prevent intracranial haemorrhage, the commonest cause of death in eclampsia, so nifedipine, labetalol or hydralazine must be given. But blood pressure control alone does not prevent further seizures, and treating only the pressure leaves the woman at risk.\n\n**Would be correct if** the question asked which drug prevents maternal stroke in severe hypertension of pregnancy.", "4": "General anaesthesia with thiopentone and intubation is reserved for refractory seizures, airway compromise or the need for operative delivery under general anaesthesia. Using it first in every case would be unnecessary, unavailable in most settings and hazardous.\n\n**Would be correct if** seizures continued despite adequate magnesium and a second agent, where intubation and general anaesthesia become necessary."}'),
  ('CMD-0113', 'Community Medicine', 'Maternal and child health', 'Adolescent health', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A 16-year-old married girl attends with her first pregnancy at 20 weeks. Which set of risks is specifically increased in adolescent pregnancy, and what is the appropriate programmatic response?', '["No increased risk, since 16-year-olds are physiologically adult", "Only an increased risk of gestational diabetes, managed by diet", "Reduced risk of complications because of youth and elasticity of tissues", "Pre-eclampsia, preterm birth, low birth weight, obstructed labour and maternal death; respond with adolescent-friendly services, intensified antenatal care, nutrition support and delay of subsequent pregnancy", "Increased risk only of postnatal depression, managed by counselling alone"]', 3, 3, '## The risks of adolescent pregnancy

| Risk | Mechanism |
|---|---|
| Pre-eclampsia and eclampsia | higher incidence in primigravid adolescents |
| Preterm birth and low birth weight | immature uterine and placental development, poor nutrition, infection |
| **Obstructed labour and obstetric fistula** | **incomplete pelvic growth: the pelvis continues to grow for several years after menarche** |
| Maternal death | higher in girls under 20, and sharply higher under 16 |
| Anaemia and micronutrient deficiency | competing demands of her own growth and the pregnancy |
| Unsafe abortion | where pregnancy is unwanted and services inaccessible |
| Perinatal and neonatal death | consequences of the above |
| Interrupted education, lost earning capacity | social consequences, which perpetuate the cycle |

```flow
Pregnancy before pelvic growth is complete
-> cephalopelvic disproportion
-> obstructed labour
-> prolonged pressure of the fetal head on the bladder and vagina
-> ischaemic necrosis
-> vesicovaginal fistula, incontinence, social isolation
   (plus stillbirth and often secondary infertility)
```

> Key point: the pelvis reaches adult dimensions several years after menarche, so a girl may be capable of conceiving well before she is capable of delivering safely. This is the physiological basis for the obstructed labour and fistula risk, and it is the reason delaying first pregnancy is a maternal survival intervention and not only a social one.

## The programmatic response

| Level | Action |
|---|---|
| Primary prevention | keep girls in school; raise the age at marriage and enforce it; comprehensive sexuality education; contraceptive access for married adolescents |
| During this pregnancy | adolescent-friendly antenatal care: private, non-judgemental, confidential; more frequent contacts; iron, folic acid and calcium; screening for pre-eclampsia and anaemia; tetanus toxoid; birth planning with skilled attendance and a facility capable of caesarean section |
| Delivery | facility birth, with partograph monitoring and a low threshold for referral |
| Postpartum | postnatal visits; **contraception before discharge** to delay the next pregnancy by at least 24 months; support to return to education |

## Adolescent-friendly services: the characteristics

| Characteristic |
|---|
| Accessible: convenient hours and location, affordable |
| Acceptable: private, confidential, non-judgemental staff |
| Appropriate: covers the full range of needs, including mental health and nutrition |
| Effective: competent providers with the necessary commodities |
| Equitable: serves married and unmarried, in and out of school |

The confidentiality point is decisive. Adolescents avoid services where they fear being reported to family or treated with disapproval, so the attitude of the staff determines whether the service is used at all.', '{"0": "Physiological maturity for safe childbearing is not reached at menarche. The pelvis continues to grow, nutritional demands compete with the girl''s own growth, and the epidemiological data on maternal mortality in girls under 20 are unambiguous.\n\n**Would be correct if** nothing: this belief contributes directly to the maternal deaths the question concerns.", "1": "Gestational diabetes is associated with higher maternal age, obesity and family history, not with adolescence, so this is the wrong risk entirely, and naming only one risk understates the problem severely.\n\n**Would be correct if** the woman were older, obese or had a strong family history of diabetes, where gestational diabetes screening is the priority.", "2": "Tissue elasticity does not compensate for an incompletely grown pelvis, and the data show higher rather than lower complication rates. This reasoning is a common and dangerous misconception.\n\n**Would be correct if** nothing: the direction of risk is the opposite.", "4": "Postnatal depression is indeed more common in adolescent mothers and should be looked for, so the risk is real. But confining the answer to it ignores the obstetric risks that kill, and counselling alone is not the response to obstructed labour or pre-eclampsia.\n\n**Would be correct if** the question asked specifically about the mental health consequences of adolescent motherhood."}'),
  ('CMD-0114', 'Community Medicine', 'Maternal and child health', 'Immunisation practice', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A health worker finds that the vaccine vial monitor on a vial of measles vaccine has an inner square darker than the outer circle. What does this mean, and what should be done?', '["The vial has been exposed to excessive cumulative heat and must be discarded, whatever the expiry date", "The vial is still usable, since the monitor only indicates freezing", "The vial should be frozen to restore potency before use", "The vial can be used if the expiry date has not passed", "The monitor indicates correct storage and the vial is in ideal condition"]', 0, 0, '## Reading a vaccine vial monitor

The VVM is a heat-sensitive label whose inner square darkens progressively with cumulative heat exposure.

| Appearance | Interpretation | Action |
|---|---|---|
| Inner square **lighter** than the outer circle | usable | use, using the earliest VVM stage first |
| Inner square the **same colour** as the outer circle | discard point reached | **discard** |
| Inner square **darker** than the outer circle | discard point passed | **discard** |

```flow
Inner square darker than outer circle
-> cumulative heat exposure exceeded
-> potency not assured
=> DISCARD, regardless of expiry date
```

> Key point: the VVM and the expiry date are **independent**. A vial can be within its expiry date and already spoilt by heat, or at the end of its stated life and still indicating usable. Both must be checked, and either one alone can condemn the vial. The change is also irreversible, so nothing can restore it.

## What the VVM does not detect

The VVM records **heat**, not freezing. Freezing damages the freeze-sensitive vaccines, and it does so invisibly.

| Freeze-sensitive (never freeze) | Heat-sensitive |
|---|---|
| Hepatitis B | OPV (most heat sensitive of all) |
| Pentavalent (DTP-HepB-Hib) | Measles, BCG (reconstituted, especially) |
| IPV | Rotavirus |
| PCV | - |
| Tetanus and diphtheria toxoids | - |
| Any aluminium-adjuvanted vaccine | - |

Freezing an adjuvanted vaccine causes irreversible loss of potency through agglomeration of the adjuvant, and it also increases local reactions. It is detected by the **shake test**: a frozen and thawed vial shows flocculation that settles rapidly leaving a clear supernatant, while a never-frozen vial remains smoothly cloudy.

## Cold chain essentials

| Point | Requirement |
|---|---|
| Storage temperature, most vaccines | +2 to +8 degrees C |
| OPV at national and provincial level | -20 degrees C |
| Vaccine carrier in the field | +2 to +8 degrees C with conditioned ice packs |
| Ice pack conditioning | leave until the ice begins to melt and water sloshes inside, to avoid freezing freeze-sensitive vaccines |
| Diluent | must be the manufacturer''s own, and cooled to the same temperature before reconstitution |
| Reconstituted measles and BCG | discard after 6 hours or at the end of the session, whichever is sooner |
| Multi-dose vial policy | applies to vials with preservative, not to reconstituted lyophilised vaccines |
| Arrangement in the refrigerator | never in the door or on the floor of the cabinet; allow air circulation |

## Why it matters

A vaccine that has lost potency produces no immunity but generates a vaccination record, a mark on the finger and a mother''s confidence. The child is counted as covered and is in fact susceptible, which is one of the hidden reasons outbreaks occur in areas reporting high coverage.', '{"1": "The VVM is a heat indicator, not a freeze indicator. Freezing is detected separately, by the shake test or by a freeze indicator in the cold box.\n\n**Would be correct if** the device in question were a freeze indicator or freeze-tag, which does signal freezing.", "2": "The change is a chemical reaction that is irreversible, and freezing would additionally destroy freeze-sensitive vaccines. Nothing restores a vaccine past its discard point.\n\n**Would be correct if** nothing: no manipulation recovers a heat-damaged vaccine.", "3": "Expiry date and VVM status are independent checks, and either can condemn a vial. Using a vial because the date is valid when the monitor says discard is a direct route to giving an ineffective vaccine.\n\n**Would be correct if** the inner square were lighter than the outer circle and the expiry date had not passed, where both checks are satisfied.", "4": "Ideal condition is indicated by an inner square clearly **lighter** than the outer circle. A darker inner square is the opposite, and reading it this way round would mean systematically using spoilt vaccine.\n\n**Would be correct if** the inner square were much lighter than the reference circle."}'),
  ('CMD-0115', 'Community Medicine', 'Maternal and child health', 'Postnatal care', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'According to WHO recommendations, when should postnatal contacts occur for a mother and baby after an uncomplicated facility birth, and what is the rationale for the timing?', '["Within 24 hours, then on days 3, 7-14 and at 6 weeks, because most maternal and neonatal deaths occur in the first week and especially the first 24 hours", "A single visit at 6 weeks, which is when the uterus has involuted", "Daily visits for 40 days, following traditional practice", "Only if the mother reports a problem, since routine visits have no benefit", "At 3 months, to coincide with the first immunisation visit"]', 0, 0, '## The schedule

| Contact | Timing |
|---|---|
| 1 | within 24 hours of birth (and before discharge if in a facility, with at least 24 hours of stay) |
| 2 | day 3 (48-72 hours) |
| 3 | between day 7 and day 14 |
| 4 | at 6 weeks |

## The rationale: deaths cluster early

```flow
Maternal deaths:
  ~45% occur within 24 hours of delivery
  ~two-thirds within the first week
Neonatal deaths:
  ~one-third within 24 hours
  ~three-quarters within the first week
=> the contacts must be FRONT-LOADED
```

A single 6-week visit, which was common practice for decades, arrives after almost all the deaths it might have prevented.

## What each contact covers

| For the mother | For the baby |
|---|---|
| Bleeding, lochia, uterine tone | breathing, feeding, warmth |
| Blood pressure, signs of pre-eclampsia | weight, jaundice |
| Temperature, signs of sepsis | cord: redness, discharge, smell |
| Perineum and any wound | eye discharge |
| Breast examination, feeding technique, engorgement, mastitis | danger signs: not feeding, convulsions, fast or difficult breathing, fever or hypothermia, movement only when stimulated |
| Anaemia; iron and folic acid continued for 3 months | immunisation status: BCG, OPV-0, hepatitis B |
| Mood: screen for postnatal depression | - |
| **Contraception** and birth spacing | - |
| Nutrition, rest, hygiene | - |

> Key point: the mother and baby are assessed **together**, at the same contacts, because their problems are linked: a mother with sepsis or depression cannot feed and care for her baby, and a baby who is not feeding is often the first sign that something is wrong with the mother.

## The maternal danger signs to teach before discharge

| Sign |
|---|
| Heavy bleeding, soaking a pad in under an hour |
| Fever, foul-smelling discharge |
| Severe headache, visual disturbance, convulsions |
| Difficulty breathing |
| Calf pain or swelling |
| Severe abdominal pain |
| Thoughts of harming herself or the baby |

## Why 24 hours in the facility matters

Discharging a woman two hours after delivery, which is common where beds are scarce, sends her home during the window of greatest risk from postpartum haemorrhage and the baby''s window of greatest risk from hypothermia and failure to establish feeding. The recommendation of at least 24 hours'' stay exists for that reason.', '{"1": "A single 6-week visit was the old model and is too late to prevent the deaths that cluster in the first week. Uterine involution is complete by then, but so is almost all the mortality.\n\n**Would be correct if** the only purpose of postnatal care were to confirm involution and offer contraception, which was the historical conception of the visit.", "2": "The traditional 40-day period of rest and seclusion has cultural importance and can be worked with constructively, but daily professional visits for 40 days are neither feasible nor necessary, and they would consume the health workforce several times over.\n\n**Would be correct if** nothing in service terms, although family support during that period is a resource to build on.", "3": "Routine postnatal contacts have clear benefit: they detect sepsis, haemorrhage, pre-eclampsia, depression and neonatal problems in women who have not recognised the danger signs, and they are the occasion for contraception and feeding support. Waiting for the mother to report a problem relies on her recognising it, which is precisely what she may not do.\n\n**Would be correct if** nothing: the evidence supports routine early contacts.", "4": "Three months is far too late, and immunisation begins at birth with BCG, OPV-0 and hepatitis B, then at 6 weeks, so even the stated link is wrong.\n\n**Would be correct if** nothing: no schedule places the first postnatal contact at 3 months."}'),
  ('CMD-0116', 'Community Medicine', 'Health systems', 'Universal health coverage', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Universal health coverage is often depicted as a cube with three dimensions. What are they, and which dimension does a scheme covering only inpatient hospital care fail to address?', '["Doctors, nurses and hospitals; such a scheme fails on nurses", "Prevention, cure and rehabilitation; such a scheme fails on rehabilitation only", "Cost, quality and speed; such a scheme fails on speed", "Primary, secondary and tertiary care; such a scheme fails on tertiary care", "Population covered, services covered and proportion of costs covered; such a scheme fails on the range of services, since outpatient care and medicines are excluded"]', 0, 4, '## The three dimensions

| Dimension | Question |
|---|---|
| **Population coverage** | who is covered? |
| **Service coverage** | which services are included? |
| **Financial coverage** | what proportion of the cost is covered, and how much is left out of pocket? |

Progress toward universal health coverage means expanding along all three, and a scheme can look impressive on one while failing on another.

```flow
Inpatient-only scheme
-> population coverage may be wide (all eligible households)
-> financial protection for admissions may be good
-> but SERVICE coverage is narrow:
   outpatient visits, chronic disease drugs, diagnostics excluded
=> the largest share of household health spending is untouched
```

## Why outpatient medicines matter most to households

| Component of out-of-pocket spending | Typical share |
|---|---|
| Medicines, mostly outpatient | the largest single component in South Asia |
| Outpatient consultations and diagnostics | substantial |
| Inpatient care | large per episode but infrequent |

Inpatient episodes are catastrophic when they happen but rare. Outpatient drug costs for hypertension, diabetes, asthma and epilepsy are incurred every month, by far more people, and they are the commonest reason a household stops treatment. A scheme that covers only admissions therefore leaves the chronic-disease majority paying as before.

> Key point: this is the structural limitation of Pakistan''s main social health protection scheme, which provides inpatient cover to eligible households. It is a real advance on no protection at all, and it prevents impoverishment from hospitalisation, but it does not address the outpatient medicine costs that dominate household health spending.

## Measuring progress

| Indicator |
|---|
| Service coverage index: a composite of 14 tracer indicators across reproductive and child health, infectious disease, non-communicable disease and service capacity |
| Incidence of catastrophic health expenditure: spending above 10% of household consumption |
| Incidence of impoverishing health expenditure: households pushed below the poverty line by health spending |

## The trade-offs and how to make them fairly

Expansion cannot be simultaneous on all three axes, so choices are unavoidable. The widely accepted sequencing principles are:

| Principle |
|---|
| Expand coverage of **high-priority** services first, chosen by cost-effectiveness, the extent to which they serve the worst off, and the financial protection they afford |
| Include the **worst-off** groups as priority is expanded, rather than reaching the easiest first |
| Move away from out-of-pocket payment toward **prepayment and pooling** as services expand |

The second principle matters: expanding to the easiest-to-reach urban formal-sector population first, which is administratively simplest, widens inequity even as national coverage figures improve.', '{"0": "These are inputs to a health system, not the dimensions of coverage. The framework asks who, what and how much of the cost, not which cadres exist.\n\n**Would be correct if** the question concerned the building blocks of a health system, which are service delivery, workforce, information, medicines and technology, financing, and leadership and governance.", "1": "Prevention, cure and rehabilitation are levels of care, and they do form part of what \"services covered\" means, so the option touches something real. But they are not the three axes of the coverage cube, and an inpatient-only scheme fails on far more than rehabilitation.\n\n**Would be correct if** the question asked for the scope of comprehensive care rather than the dimensions of coverage.", "2": "Cost, quality and speed is a general project-management triangle, not a health coverage framework, and speed is not a dimension of universal health coverage.\n\n**Would be correct if** the question were about project trade-offs in any field, which is not a public health framework.", "3": "Levels of care are a way of organising services, and an inpatient-only scheme does in fact cover secondary and tertiary care while neglecting primary care, so the reasoning is nearly inverted: it fails on **primary**, not tertiary.\n\n**Would be correct if** the question asked which level of care an inpatient scheme neglects, where the answer would be primary and outpatient care."}'),
  ('CMD-0117', 'Community Medicine', 'Health systems', 'Referral systems', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district health officer finds that the district headquarters hospital outpatient department is crowded with patients who could be managed at a basic health unit, while basic health units see few patients. Which measure addresses the root of this pattern?', '["Imposing a fee at the hospital outpatient department to deter self-referral", "Strengthening primary facilities so that they are credible: reliable staffing, essential medicines, basic diagnostics and acceptable opening hours, with a functioning two-way referral link", "Refusing to see any patient at the hospital without a referral slip", "Expanding the hospital outpatient department to accommodate the demand", "Closing basic health units that see few patients, to save money"]', 1, 1, '## Why patients bypass primary care

| Reason | What it tells you |
|---|---|
| Staff frequently absent | the facility cannot be relied on |
| Medicines out of stock | the visit yields nothing |
| No laboratory, no basic diagnostics | the patient is sent on anyway |
| Inconvenient hours | people work |
| Perceived low quality, no trust | the hospital is believed to be better, and often is |
| No real cost difference to the patient | nothing restrains the choice |

Bypassing is a **rational response to a real quality difference**. People are not confused; they are choosing the facility that will actually help them.

```flow
Primary facility unreliable
-> patients bypass it
-> hospital overcrowded; its specialists do primary care
-> hospital quality falls for those who truly need it
-> primary facility underused
-> further neglected, loses staff and supplies
=> a self-reinforcing spiral
```

> Key point: the only intervention that breaks the spiral is making the first level worth attending. Restrictions and fees attack the symptom and push the poor out of care altogether, since the better off pay or find another route while the poor simply go without.

## A functioning referral system

| Feature |
|---|
| Clear referral criteria for each level, known to the staff |
| A referral note that travels with the patient, stating the reason, findings and treatment given |
| **Back-referral**: a reply to the referring facility, so the patient is followed up locally and the referring clinician learns |
| Transport, and communication between levels |
| Stabilisation before transfer, with care en route |
| Feedback and supervision linking the levels, so the hospital supports rather than merely receives |

The back-referral is the step most often missing. Without it the primary facility never sees the outcome, learns nothing, and loses credibility with the patient who was simply sent away.

## Gatekeeping: when it works and when it fails

Gatekeeping, requiring referral for specialist access, improves efficiency in systems where primary care is strong, well staffed and trusted. Imposed on a weak primary tier it simply denies access, because the gate exists but there is nobody competent behind it. **Strengthen first, gatekeep second.**

## Why closing underused facilities is the wrong lesson

Low utilisation is a symptom of poor quality or poor access, not proof that the population does not need the service. Closure moves care further away, which reduces use most among those with least ability to travel: the poor, women, the elderly and the disabled.', '{"0": "A fee deters the poor more than anyone else, because the better off absorb it, so it improves the queue while worsening equity, and it can prevent people with serious illness from attending at all. Out-of-pocket charges are also the financing mechanism that universal health coverage policy seeks to reduce.\n\n**Would be correct if** nothing: user fees have repeatedly been shown to reduce necessary as well as unnecessary use.", "2": "Refusing unreferred patients is gatekeeping without a functioning gate. Where primary facilities are unreliable, it blocks access to the only service that works, and seriously ill patients will be turned away or will present late.\n\n**Would be correct if** the primary tier were strong, trusted and accessible, where referral requirements do improve efficiency, and even then with exemption for emergencies.", "3": "Expanding the hospital to meet the demand entrenches the problem: it is far more expensive to deliver primary care in a hospital, it diverts specialists from the work only they can do, and it confirms to the population that the primary tier can be ignored.\n\n**Would be correct if** the hospital were genuinely overcrowded with patients needing secondary care, where capacity expansion is the appropriate response.", "4": "Closure treats low utilisation as a verdict on need rather than on quality, and it increases distance to care for exactly the groups least able to travel.\n\n**Would be correct if** a facility were redundant because the population had moved away, which is a different situation from one that is avoided because it does not function."}'),
  ('CMD-0118', 'Community Medicine', 'Health systems', 'Health economics', 'hard', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'Two programmes are compared. Programme A costs Rs 2 million and averts 400 DALYs. Programme B costs Rs 3 million and averts 500 DALYs. If the budget is Rs 3 million and only one can be chosen, which analysis is relevant and what does it show?', '["Cost-benefit analysis in rupees only, which shows B is better because it costs more", "Cost minimisation, which always selects the cheaper programme, so A wins outright", "Average cost-effectiveness: A at Rs 5,000 and B at Rs 6,000 per DALY averted, so A is more efficient per DALY, but B averts more DALYs within the available budget, and the remaining Rs 1 million from choosing A must be considered", "Neither can be compared because the outcomes are measured in DALYs rather than money", "Cost-utility analysis is irrelevant when a budget constraint exists"]', 2, 2, '## The two ratios

| Programme | Cost | DALYs averted | Cost per DALY averted |
|---|---|---|---|
| A | Rs 2,000,000 | 400 | **Rs 5,000** |
| B | Rs 3,000,000 | 500 | **Rs 6,000** |

A is more efficient per DALY averted. But efficiency per unit is not the whole decision when a fixed budget must be spent.

```flow
Budget Rs 3 million
Option 1: choose B -> 500 DALYs averted, budget fully used
Option 2: choose A -> 400 DALYs averted, Rs 1 million UNSPENT
   -> what does that Rs 1 million buy?
   -> if it buys more than 100 DALYs anywhere, A plus that is better
   -> if it buys less, or cannot be spent, B is better
```

So the answer depends on the **opportunity cost** of the leftover rupee, which is why cost-effectiveness ratios inform rather than determine a decision made under a budget constraint.

## The incremental ratio

The incremental cost-effectiveness ratio of B over A is:

(3,000,000 - 2,000,000) / (500 - 400) = 1,000,000 / 100 = **Rs 10,000 per additional DALY averted**

That is the real question: is an extra DALY worth Rs 10,000 at the margin? If the district can avert a DALY elsewhere for less than Rs 10,000, the extra million is better spent there.

> Key point: the incremental ratio, not the average ratio, is what matters when choosing between mutually exclusive options. Comparing average ratios alone leads to the wrong decision whenever the options differ in scale.

## The types of economic evaluation

| Type | Costs | Outcomes | Use |
|---|---|---|---|
| Cost minimisation | money | assumed identical | choosing between equivalent options |
| Cost effectiveness | money | natural units: deaths averted, cases cured, mmHg | comparing interventions with the same outcome |
| **Cost utility** | money | DALYs or QALYs | comparing across different diseases and outcomes |
| Cost benefit | money | money, including the value placed on health | comparing health with non-health investment |

Cost-utility analysis is the one that permits comparison between, say, cataract surgery and an immunisation programme, because the DALY provides a common outcome unit. That is exactly what a district health officer with one budget and many diseases needs.

## What a full evaluation must also state

| Element |
|---|
| The perspective: health system, or society including patient costs and lost productivity |
| The time horizon, and the discount rate applied to future costs and benefits |
| Whether costs are incremental or average, and whether capital is annuitised |
| Sensitivity analysis, since every input is uncertain |
| Equity considerations, which no ratio captures |', '{"0": "Cost-benefit analysis values outcomes in money, which allows comparison with non-health investments, but it does not conclude that a more expensive programme is better. Higher cost is a reason against, not for.\n\n**Would be correct if** both programmes'' health gains had been converted to monetary value and B''s net benefit exceeded A''s, which is a different and much more demanding analysis.", "1": "Cost minimisation applies only when the outcomes of the options are equivalent. Here they are not: B averts 100 more DALYs, so the cheaper option cannot be selected on cost alone.\n\n**Would be correct if** two programmes averted identical numbers of DALYs, where the cheaper is unambiguously preferred.", "3": "DALYs are precisely the common unit that makes such comparisons possible, through cost-utility analysis. Requiring outcomes in money would prevent comparison of most health interventions.\n\n**Would be correct if** nothing: the DALY exists to solve this problem.", "4": "A budget constraint is the central reason cost-utility analysis exists. Without a constraint everything worthwhile would simply be funded and no ranking would be needed.\n\n**Would be correct if** nothing: the constraint makes the analysis necessary rather than irrelevant."}'),
  ('CMD-0119', 'Community Medicine', 'Health systems', 'Governance and accountability', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district finds that absenteeism among basic health unit staff is high and drug stocks disappear. Which combination of measures is most likely to improve accountability?', '["Increasing salaries alone, since well-paid staff do not misbehave", "Community oversight through a health facility management committee with published information, combined with supportive supervision, biometric or spot-check attendance monitoring, and stock records open to inspection", "Transferring all staff to new postings every three months", "Removing all record keeping, since paperwork wastes clinical time", "Centralising all decisions at provincial level so that local discretion is eliminated"]', 1, 1, '## The two routes of accountability

| Route | Mechanism |
|---|---|
| The **long route**: citizen to politician to ministry to facility | elections, policy, administrative hierarchy; slow and diffuse |
| The **short route**: citizen directly to the facility | community committees, published information, complaint mechanisms, social audit; immediate and local |

Where the long route is weak, the short route does much of the work. A health facility management committee that knows the staff roster, can see the drug register and has a channel to the district office creates a form of oversight that no distant inspectorate can match, because the community is present every day.

```flow
Information published locally
   (roster, opening hours, drug stock, entitlements, how to complain)
-> community knows what to expect
-> deviation becomes visible
-> committee and district supervisor can act
=> absence and leakage become harder
```

## Why no single measure works

| Measure alone | Why it fails |
|---|---|
| Higher salaries | necessary but not sufficient: absence persists where there is no monitoring, and better-paid absence is still absence |
| Monitoring without support | staff may be absent because there is no drug supply, no electricity, or no safe housing; punishing them does not fix that |
| Supervision without information | the supervisor cannot detect what is not recorded |
| Community oversight without authority | a committee that can observe but not act loses interest |

So the effective package is **information plus oversight plus support plus consequence**.

> Key point: supportive supervision, meaning a visit that solves problems, checks quality and teaches, outperforms inspection that only finds fault. Inspection produces concealment; supervision produces improvement. The distinction is one of the better-established findings in health systems research.

## The drug leakage problem specifically

| Control |
|---|
| A stock register with opening balance, receipts, issues and closing balance, reconciled at each visit |
| Physical count against the register on supervisory visits |
| Separation of ordering, receiving and dispensing functions where staffing allows |
| Patient-level dispensing records, so issues can be matched to attendances |
| Publication of the facility''s drug entitlement, so the community knows what should be available |
| Prescription audit, which also detects irrational prescribing |

Note that the same records serve both accountability and clinical purposes, which is why removing record keeping to save clinical time is a false economy.

## The governance building block

WHO''s leadership and governance block covers strategic policy frameworks, effective oversight, coalition building, regulation, attention to system design and accountability. It is the hardest block to measure and the one whose failure undermines all the others: medicines that do not arrive, staff who are not present and data that are not true will defeat any amount of clinical knowledge.', '{"0": "Adequate pay is a necessary condition and underpayment certainly drives absence and informal charging, so this is not irrelevant. But evidence from many settings shows that pay rises without monitoring and support do not by themselves reduce absenteeism.\n\n**Would be correct if** the question asked which single factor most contributes to staff dissatisfaction and attrition.", "2": "Frequent transfer destroys continuity of care, prevents any relationship with the community, and removes all incentive to invest in the facility. It is also used punitively and corrosively in many systems.\n\n**Would be correct if** nothing: short-cycle transfer is a recognised governance pathology rather than a remedy.", "3": "Records are the instrument of accountability and also of clinical care: the stock register, the attendance roster and the patient register are how absence and leakage become visible at all. Removing them guarantees that neither can be detected.\n\n**Would be correct if** the specific registers were genuinely duplicative, where rationalising the number of forms, not abolishing records, is the answer.", "4": "Full centralisation removes the local discretion needed to respond to local circumstances, lengthens every decision, and replaces local accountability with distant procedure. Decentralisation with accountability, not centralisation, is the general direction of reform.\n\n**Would be correct if** the problem were inconsistent standards or inequitable allocation between districts, where some central standard setting and pooled procurement genuinely help."}'),
  ('CMD-0120', 'Community Medicine', 'Health systems', 'Health information and research', 'moderate', 'Park''s Textbook of Preventive and Social Medicine; Ilyas Community Medicine; WHO and Pakistan national guidelines', 'A district health officer wants to know the true prevalence of hypertension in the district. Routine facility records show 6%. A household survey finds 28%. Which explanation accounts for the discrepancy, and which figure should be used for planning?', '["The survey is wrong because it included people who had never been diagnosed", "The facility figure is more reliable because it is based on clinical diagnosis", "Both figures are equally valid measures of prevalence and should be averaged", "Facility records capture only those who attended and were measured, so they understate prevalence; the survey figure should be used for planning", "The discrepancy proves the survey instrument was faulty and the survey should be repeated"]', 3, 3, '## Why facility data understate prevalence

Facility records describe **the people who came**, not the population. For a condition that is usually asymptomatic, the gap is enormous.

| Filter | Effect |
|---|---|
| Only those who attend a facility appear | the healthy, the distant and the poor are missing |
| Only those whose blood pressure was measured | measurement is often omitted |
| Only those recorded | documentation is incomplete |
| Only those who attended for another reason and were screened opportunistically | highly selective |

```flow
Population with hypertension (28%)
-> some never attend
-> of those attending, some not measured
-> of those measured, some not recorded
=> facility prevalence 6%
=> this is a measure of DETECTED, not TRUE, prevalence
```

This is the hypertension care cascade, and each step loses people:

| Step | Typical attrition |
|---|---|
| Have hypertension | 100% |
| Aware of the diagnosis | often under half |
| On treatment | fewer |
| Controlled to target | often under a fifth of the total |

> Key point: a population-based survey with standardised measurement is the correct instrument for prevalence; facility data measure service activity. Using facility data as prevalence understates need, under-resources the service, and makes the programme look adequate when most cases are undiagnosed.

## What each data source is good for

| Source | Valid use | Invalid use |
|---|---|---|
| Facility records / HMIS | service volume, workload, treatment outcomes, drug needs for those enrolled | population prevalence, incidence |
| Household survey (PDHS, NNS, STEPS) | prevalence, coverage, equity, behavioural risk factors | rare diseases, incidence without repeat rounds |
| Civil registration | births, deaths, cause of death, where complete | anything, where registration is incomplete |
| Disease registry (cancer) | incidence and survival within its catchment | national rates, where coverage is partial |
| Surveillance | trends, outbreak detection | absolute burden |
| Verbal autopsy | broad cause-of-death patterns where certification is absent | precise diagnosis |

## The planning implication

A district planning on 6% would procure a fraction of the antihypertensives needed, train too few staff and set targets it could meet without finding anyone new. Planning on 28% reveals the real task: finding the undiagnosed, which means opportunistic screening at every adult contact, and then retaining them in care, which is the harder half.

## Triangulation

Where sources disagree, the correct response is to ask what each one measures and to use them together. Here the two figures are **both informative**: 28% is the prevalence, 6% is the detection, and their ratio is the awareness gap, which is itself the most useful single number for programme design.', '{"0": "Including people who have never been diagnosed is exactly what a prevalence survey must do, since most hypertension is undiagnosed. Restricting measurement to the already-diagnosed would make the survey a measure of diagnosis, not of disease.\n\n**Would be correct if** nothing: this reasoning would define away the undiagnosed majority.", "1": "Clinical diagnosis is not the issue; selection is. A standardised survey measurement, usually repeated readings on more than one occasion, is at least as accurate per person and is applied to a representative sample rather than a self-selected one.\n\n**Would be correct if** the survey had used a single casual reading with no standardisation, where some overestimation from white-coat effect would be expected, although nothing close to the gap described.", "2": "They measure different things, so averaging produces a number that means nothing: it is neither the prevalence nor the detection rate.\n\n**Would be correct if** two independent surveys of the same population had produced different estimates, where pooling with attention to precision would be reasonable.", "4": "A large gap between survey and facility data is the expected finding for an asymptomatic condition, not evidence of instrument failure. Repeating the survey would reproduce it.\n\n**Would be correct if** the survey had produced an implausible figure such as 80%, or internally inconsistent results, which would warrant checking the instrument and the fieldwork."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Community Medicine', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'CMD-0101' AND 'CMD-0120';

INSERT INTO question_counters (prefix, n) VALUES ('CMD', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
