-- PGET Paper I and FCPS Part 1: Biochemistry, Carbohydrate metabolism, 20 questions (BCH-0021 to BCH-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0021', 'Biochemistry', 'Carbohydrate metabolism', 'Glycolysis disorders', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 6-year-old boy has had chronic jaundice and splenomegaly since infancy. Haemoglobin is 8.5 g/dL with a raised reticulocyte count. The blood film shows echinocytes (burr cells), there are no Heinz bodies, and the osmotic fragility test is normal. Red cell 2,3-bisphosphoglycerate is raised. Which enzyme is most likely deficient?', '["Glucose-6-phosphate dehydrogenase", "Spectrin", "Hexokinase", "Glucose-6-phosphatase", "Pyruvate kinase"]', 0, 4, 'Mature red cells have **no mitochondria**, so **glycolysis is their only source of ATP**. **Pyruvate kinase (PK) deficiency** (autosomal recessive) is the commonest glycolytic enzyme defect causing **chronic extravascular haemolysis**.

```flow
PK deficiency
→ ATP ↓ in red cell
→ Na+/K+ pump fails, cell loses K+ and water
→ rigid, spiculated cells (echinocytes)
→ removed by spleen (extravascular haemolysis, splenomegaly)
Upstream intermediates back up
→ 2,3-BPG ↑ → O2 curve shifts right → anaemia well tolerated
```

## Telling the common hereditary haemolytic anaemias apart
| Feature | **PK deficiency** | G6PD deficiency | Hereditary spherocytosis |
|---|---|---|---|
| Inheritance | AR | X-linked | AD (mostly) |
| Pattern | **Chronic**, from infancy | **Episodic**, after oxidant stress | Chronic |
| Film | **Echinocytes** | **Heinz bodies, bite cells** | **Spherocytes** |
| Key test | PK assay | G6PD assay (after crisis settles) | Osmotic fragility ↑ / EMA binding |
| 2,3-BPG | **↑** | Normal | Normal |

> Chronic haemolysis + echinocytes + 2,3-BPG ↑ + normal osmotic fragility = pyruvate kinase deficiency.', '{"0": "G6PD deficiency gives **episodic** haemolysis with Heinz bodies and bite cells after an oxidant trigger, and 2,3-BPG is not raised.\n\n**Would be correct if** haemolysis followed **fava beans, primaquine or dapsone** with Heinz bodies on the film.", "1": "Spectrin defects cause hereditary spherocytosis: spherocytes and a **raised** osmotic fragility.\n\n**Would be correct if** the film showed **spherocytes** with a positive family history and increased osmotic fragility.", "2": "Hexokinase deficiency is very rare and, being proximal, **lowers** 2,3-BPG, worsening tissue oxygen delivery.\n\n**Would be correct if** haemolysis came with a **low** 2,3-BPG level.", "3": "Glucose-6-phosphatase is absent from red cells; its deficiency (von Gierke disease) causes fasting hypoglycaemia and hepatomegaly, not haemolysis.\n\n**Would be correct if** the child had **fasting hypoglycaemia, lactic acidosis and a large liver**."}'),
  ('BCH-0022', 'Biochemistry', 'Carbohydrate metabolism', 'HMP shunt', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 25-year-old man from Sindh is given primaquine after treatment for vivax malaria. Two days later he has dark urine and jaundice. The blood film shows bite cells, and supravital staining shows Heinz bodies. What is the primary biochemical defect?', '["Reduced ATP production by glycolysis", "Reduced NADPH production by the hexose monophosphate shunt", "Defective red cell membrane cytoskeleton", "Loss of GPI-anchored complement regulators", "Reduced synthesis of β-globin chains"]', 1, 1, 'This is **G6PD deficiency** (X-linked). G6PD is the **rate-limiting enzyme of the hexose monophosphate (HMP, pentose phosphate) shunt**, the red cell''s only source of **NADPH**.

```flow
G6PD ↓ → NADPH ↓
→ glutathione cannot be kept reduced (glutathione reductase needs NADPH)
→ H2O2 and oxidants accumulate
→ haemoglobin oxidised and precipitates (Heinz bodies)
→ splenic macrophages bite them out (bite cells)
→ intravascular + extravascular haemolysis
```

## Common triggers
| Group | Examples |
|---|---|
| **Drugs** | **Primaquine**, dapsone, sulfonamides, nitrofurantoin, rasburicase, high-dose aspirin |
| **Food** | **Fava beans** (favism) |
| **Illness** | Infections (commonest trigger), DKA |

## HMP shunt at a glance
| Phase | Key enzymes | Products |
|---|---|---|
| **Oxidative** (irreversible) | **G6PD** (rate-limiting) | **NADPH**, ribulose-5-P, CO2 |
| Non-oxidative (reversible) | Transketolase (**TPP**), transaldolase | Ribose-5-P for nucleotides |

Test G6PD levels **after the crisis settles**: young reticulocytes have more enzyme and can give a falsely normal result.

> Heinz bodies + bite cells after an oxidant = G6PD deficiency = NADPH ↓.', '{"0": "Low red cell ATP from a glycolytic defect causes chronic haemolysis with echinocytes, not oxidant-triggered Heinz bodies.\n\n**Would be correct if** the patient had **pyruvate kinase deficiency** with lifelong haemolysis.", "2": "Cytoskeleton defects (spectrin, ankyrin) give spherocytes and chronic haemolysis, not drug-triggered episodes.\n\n**Would be correct if** the film showed **spherocytes** and osmotic fragility was increased.", "3": "Loss of CD55/CD59 (PIG-A mutation) causes paroxysmal nocturnal haemoglobinuria with complement-mediated haemolysis and thrombosis.\n\n**Would be correct if** he had **morning dark urine, pancytopenia and hepatic vein thrombosis**, with flow cytometry showing CD55/CD59 loss.", "4": "Reduced β-globin synthesis is β-thalassaemia: microcytosis and target cells, not episodic oxidative haemolysis.\n\n**Would be correct if** the film showed **microcytic hypochromic cells with target cells** and HbA2 was raised."}'),
  ('BCH-0023', 'Biochemistry', 'Carbohydrate metabolism', 'Glycogen storage diseases', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 5-month-old girl has seizures before her morning feed. She has a doll-like face, thin limbs and a protuberant abdomen with a large liver and enlarged kidneys. Blood shows glucose 1.8 mmol/L, raised lactate, raised uric acid and raised triglycerides. Glucagon injection does not raise her blood glucose. Which enzyme is deficient?', '["Lysosomal acid α-1,4-glucosidase", "Glucose-6-phosphatase", "Glycogen debranching enzyme", "Muscle glycogen phosphorylase", "Glycogen branching enzyme"]', 1, 1, '**Von Gierke disease (GSD type I)**: deficiency of **glucose-6-phosphatase** in liver and kidney. The liver can break down glycogen to glucose-6-phosphate but **cannot release free glucose** into the blood.

```flow
G6Pase ↓ → glucose-6-P trapped in liver
→ severe fasting hypoglycaemia (no response to glucagon)
→ excess G6-P pushed into glycolysis → lactate ↑
→ into HMP shunt → purine synthesis ↑ → uric acid ↑
→ into lipogenesis → triglycerides ↑
→ glycogen accumulates → hepatomegaly, renomegaly
```

## Glycogen storage diseases
| Type | Name | Enzyme | Hallmarks |
|---|---|---|---|
| **I** | **Von Gierke** | **Glucose-6-phosphatase** | **Severe hypoglycaemia, lactic acidosis**, hyperuricaemia, hyperlipidaemia, hepatomegaly |
| **II** | **Pompe** | **Lysosomal acid α-glucosidase** | **Cardiomegaly**, hypotonia; normal glucose |
| **III** | **Cori** | **Debranching enzyme** | Milder type I, **normal lactate**, limit dextrin |
| **IV** | Andersen | Branching enzyme | Cirrhosis, early death |
| **V** | **McArdle** | **Muscle phosphorylase** | Exercise cramps, **myoglobinuria**, no lactate rise |
| VI | Hers | Liver phosphorylase | Mild hepatomegaly and hypoglycaemia |

**Treatment**: frequent feeds, **uncooked cornstarch**, avoid fructose and galactose (they also end as G6-P).

> Hypoglycaemia + lactic acidosis + gout + big liver, no glucagon response = von Gierke (G6Pase).', '{"0": "Pompe disease is a lysosomal storage disorder: glycogen builds up in heart and muscle with normal blood glucose.\n\n**Would be correct if** the infant had **massive cardiomegaly, hypotonia and a large tongue** with normal glucose.", "2": "Debranching enzyme deficiency (Cori) gives a milder picture with **normal lactate and uric acid**, because gluconeogenesis is intact.\n\n**Would be correct if** hypoglycaemia came with **normal lactate** and glycogen with **short outer branches** (limit dextrin).", "3": "Muscle phosphorylase deficiency (McArdle) affects only muscle and causes no hypoglycaemia or hepatomegaly.\n\n**Would be correct if** a young adult had **cramps and dark urine on exercise**.", "4": "Branching enzyme deficiency (Andersen) produces abnormal amylopectin-like glycogen leading to **cirrhosis** in infancy.\n\n**Would be correct if** the infant had **progressive liver failure and cirrhosis**."}'),
  ('BCH-0024', 'Biochemistry', 'Carbohydrate metabolism', 'Glycogen storage diseases', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 19-year-old man gets painful muscle cramps within minutes of heavy exercise and passed dark brown urine after a football match. If he rests briefly and restarts at a slower pace, he can continue (''second wind''). In an ischaemic forearm exercise test, venous ammonia rises but lactate does not. Which enzyme is deficient?', '["Hepatic glycogen phosphorylase", "Muscle glycogen phosphorylase", "Carnitine palmitoyltransferase II", "Glucose-6-phosphatase", "Lysosomal acid α-1,4-glucosidase"]', 1, 1, '**McArdle disease (GSD type V)**: deficiency of **myophosphorylase**. Muscle cannot release glucose-1-phosphate from glycogen, so it has **no glycogen fuel during intense, anaerobic exercise**.

```flow
Intense exercise → myophosphorylase absent
→ no glycogen breakdown in muscle → ATP ↓
→ cramps, contracture, rhabdomyolysis → myoglobinuria (dark urine)
→ no lactate produced (flat lactate curve)
After ~10 min → blood glucose and fatty acids reach muscle → "second wind"
```

## Exercise intolerance: glycogen vs fat
| Feature | **McArdle (GSD V)** | **CPT-II deficiency** |
|---|---|---|
| Trigger | **Short, intense** exercise | **Prolonged** exercise, fasting, cold |
| Second wind | **Yes** | No |
| Lactate on forearm test | **Does not rise** | Rises normally |
| CK at rest | Raised | Usually normal between attacks |

Blood glucose is normal: the liver enzyme is unaffected.

> Cramps + myoglobinuria + second wind + flat lactate = McArdle.', '{"0": "Hepatic phosphorylase deficiency (Hers, type VI) causes mild hepatomegaly and fasting hypoglycaemia, not exercise symptoms.\n\n**Would be correct if** a child had a **large liver and mild fasting hypoglycaemia** with normal muscles.", "2": "CPT-II deficiency impairs fatty acid oxidation: attacks come after **prolonged** exercise or fasting, and lactate rises normally.\n\n**Would be correct if** myoglobinuria followed **hours of exercise or a long fast**, with no second wind.", "3": "Glucose-6-phosphatase works in liver and kidney, not muscle; its loss causes fasting hypoglycaemia.\n\n**Would be correct if** an infant had **hypoglycaemia, lactic acidosis and hepatomegaly** (von Gierke).", "4": "Acid maltase deficiency (Pompe) stores glycogen in lysosomes; the adult form causes slowly progressive proximal weakness and respiratory failure, not second-wind cramps.\n\n**Would be correct if** an infant had **cardiomegaly and hypotonia**, or an adult had **progressive proximal weakness with diaphragm involvement**."}'),
  ('BCH-0025', 'Biochemistry', 'Carbohydrate metabolism', 'Glycogen storage diseases', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 4-month-old infant has poor feeding, a weak cry, marked hypotonia and a large tongue. Chest X-ray shows massive cardiomegaly and ECG shows a short PR interval with giant QRS complexes. Blood glucose is normal. Muscle biopsy shows vacuoles full of glycogen inside lysosomes. What is deficient?', '["Glucose-6-phosphatase", "Glycogen debranching enzyme", "Muscle glycogen phosphorylase", "α-Galactosidase A", "Lysosomal acid α-1,4-glucosidase (acid maltase)"]', 0, 4, '**Pompe disease (GSD type II)**: deficiency of **lysosomal acid α-1,4-glucosidase (acid maltase)**. It is both a **glycogen storage disease and a lysosomal storage disease**.

Cytoplasmic glycogen metabolism is normal, so **blood glucose is normal**. Glycogen taken into lysosomes cannot be digested, so it accumulates in **heart, skeletal muscle and liver**.

## Pompe disease
| Form | Features |
|---|---|
| **Infantile** | **Cardiomegaly**, hypertrophic cardiomyopathy, hypotonia ("floppy baby"), macroglossia; death within 1–2 years if untreated |
| Late onset | Proximal weakness, respiratory muscle failure |
| Treatment | **Enzyme replacement** (alglucosidase alfa) |

> "Pompe trashes the pump": glycogen in lysosomes, big heart, normal glucose.', '{"0": "Glucose-6-phosphatase deficiency causes severe fasting hypoglycaemia and hepatomegaly, not cardiomegaly.\n\n**Would be correct if** the infant had **hypoglycaemic seizures, lactic acidosis and a large liver**.", "1": "Debranching enzyme deficiency (Cori) can involve muscle and heart, but glycogen is cytoplasmic and there is fasting hypoglycaemia.\n\n**Would be correct if** a child had **hepatomegaly with fasting hypoglycaemia and normal lactate**.", "2": "Muscle phosphorylase deficiency (McArdle) presents in teens or adults with exercise cramps, not infantile cardiomegaly.\n\n**Would be correct if** a young adult had **exercise cramps, myoglobinuria and a second wind**.", "3": "α-Galactosidase A deficiency is Fabry disease: a sphingolipidosis with painful neuropathy, angiokeratomas and renal failure.\n\n**Would be correct if** a young man had **burning hand and foot pain, angiokeratomas and proteinuria**."}'),
  ('BCH-0026', 'Biochemistry', 'Carbohydrate metabolism', 'Fructose metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 7-month-old boy was well on breast milk. Since his mother began giving him fruit juice and sweetened cereal, he vomits after feeds and has had a hypoglycaemic convulsion. He has hepatomegaly and jaundice. Urine is positive for reducing sugar but negative on a glucose oxidase strip. Which enzyme is deficient?', '["Aldolase B", "Fructokinase", "Galactose-1-phosphate uridyltransferase", "Glucose-6-phosphatase", "Lactase"]', 0, 0, '**Hereditary fructose intolerance (HFI)**: autosomal recessive deficiency of **aldolase B**. Symptoms start when **fructose, sucrose or sorbitol** enters the diet.

```flow
Fructose → (fructokinase) → fructose-1-phosphate
Aldolase B absent → fructose-1-P accumulates in liver, kidney, gut
→ traps phosphate → Pi ↓ → ATP ↓
→ glycogen phosphorylase and gluconeogenesis inhibited → hypoglycaemia
→ liver damage (jaundice, hepatomegaly), proximal tubule damage
```

## Fructose disorders compared
| Feature | **HFI** | Essential fructosuria |
|---|---|---|
| Enzyme | **Aldolase B** | **Fructokinase** |
| Metabolite | **Fructose-1-P** (toxic) | Fructose (harmless) |
| Symptoms | **Vomiting, hypoglycaemia, liver failure** | None |
| Urine | Reducing sugar (fructose) | Reducing sugar (fructose) |
| Treatment | Remove fructose, **sucrose**, **sorbitol** | None |

A positive reducing-sugar test with a negative glucose oxidase strip means a non-glucose reducing sugar (fructose or galactose). Here the timing with fruit and sugar points to fructose.

> Symptoms after fruit or sucrose + hypoglycaemia + liver damage = aldolase B.', '{"1": "Fructokinase deficiency (essential fructosuria) is benign: fructose simply spills into the urine.\n\n**Would be correct if** the child were **completely well** and fructose was found by chance in the urine.", "2": "GALT deficiency (classic galactosaemia) starts within days of **milk** feeding, not after fruit is introduced.\n\n**Would be correct if** a **newborn** developed vomiting, jaundice, cataracts and E. coli sepsis after starting breast milk or formula.", "3": "Von Gierke disease causes fasting hypoglycaemia from birth, unrelated to fruit, with lactic acidosis and no reducing sugar in urine.\n\n**Would be correct if** hypoglycaemia occurred **after a short fast** whatever the diet, with lactic acidosis and gout.", "4": "Lactase deficiency causes bloating and osmotic diarrhoea after milk; it does not cause hypoglycaemia or liver damage.\n\n**Would be correct if** the child had **watery diarrhoea and flatulence after milk** with a positive hydrogen breath test."}'),
  ('BCH-0027', 'Biochemistry', 'Carbohydrate metabolism', 'Galactose metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 6-day-old breast-fed neonate has poor feeding, vomiting, jaundice and hepatomegaly. Slit-lamp examination shows bilateral early cataracts, and blood culture grows Escherichia coli. Urine is positive for reducing substances. Which enzyme is deficient?', '["Galactokinase", "Galactose-1-phosphate uridyltransferase", "Aldolase B", "UDP-galactose 4-epimerase deficiency limited to red cells", "Lactase"]', 1, 1, '**Classic galactosaemia**: autosomal recessive deficiency of **galactose-1-phosphate uridyltransferase (GALT)**. Lactose in milk is split into glucose and galactose, and galactose cannot be converted to glucose.

```flow
Lactose → glucose + galactose
Galactose → (galactokinase) → galactose-1-P
GALT absent → galactose-1-P accumulates → liver, kidney, brain damage
Excess galactose → (aldose reductase) → galactitol → lens swelling → cataracts
```

## Galactose disorders
| Feature | **GALT deficiency** (classic) | **Galactokinase deficiency** |
|---|---|---|
| Toxic metabolite | **Galactose-1-P** + galactitol | Galactitol only |
| Liver failure, vomiting | **Yes** | No |
| **E. coli sepsis** | **Characteristic** | No |
| Cataracts | Yes | **Yes (main feature)** |
| Intellectual disability | Yes | No |
| Treatment | **Lactose-free diet** (soy formula), stop breast feeding | Remove galactose |

> Newborn on milk + jaundice + cataracts + E. coli sepsis = GALT deficiency.', '{"0": "Galactokinase deficiency causes only cataracts (from galactitol); the baby is otherwise well.\n\n**Would be correct if** an **otherwise healthy infant** had bilateral cataracts and galactose in the urine.", "2": "Aldolase B deficiency (hereditary fructose intolerance) appears when fructose or sucrose is introduced, usually at weaning.\n\n**Would be correct if** symptoms began **after fruit juice or sweetened foods** were started.", "3": "A red-cell-limited epimerase deficiency is benign and causes no symptoms.\n\n**Would be correct if** a newborn screen showed raised galactose-1-P in an **entirely well** baby with normal liver function.", "4": "Lactase deficiency causes diarrhoea and bloating; galactose never reaches the blood, so there are no cataracts or sepsis.\n\n**Would be correct if** the baby had **watery stools and colic** with acidic stools, but no jaundice or cataracts."}'),
  ('BCH-0028', 'Biochemistry', 'Carbohydrate metabolism', 'Gluconeogenesis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'During a prolonged fast, the liver makes glucose from several precursors. Which of the following CANNOT provide carbons for the net synthesis of glucose in humans?', '["Lactate", "Alanine", "Glycerol", "Propionate", "Palmitate (an even-chain fatty acid)"]', 0, 4, '**Even-chain fatty acids** are oxidised completely to **acetyl-CoA**. Humans cannot make net glucose from acetyl-CoA, because:
- **Pyruvate dehydrogenase is irreversible** (acetyl-CoA cannot become pyruvate).
- In the TCA cycle, the **2 carbons of acetyl-CoA enter and 2 carbons leave as CO2**, so there is no net gain of oxaloacetate.

## Gluconeogenic precursors
| Precursor | Entry point | Comes from |
|---|---|---|
| **Lactate** | → pyruvate (LDH) | RBCs, exercising muscle (**Cori cycle**) |
| **Alanine** | → pyruvate (ALT) | Muscle protein (**glucose-alanine cycle**) |
| **Glycerol** | → DHAP | Adipose triglyceride breakdown |
| **Propionate / odd-chain FA** | → propionyl-CoA → **succinyl-CoA** | Odd-chain fatty acids, some amino acids |
| Most amino acids | → TCA intermediates or pyruvate | Muscle protein |
| **Even-chain FA, leucine, lysine** | → acetyl-CoA only | **Not gluconeogenic** |

Fatty acid oxidation still **supports** gluconeogenesis: it supplies the **ATP**, and its acetyl-CoA **activates pyruvate carboxylase**.

> Acetyl-CoA cannot make net glucose: even-chain fats, leucine and lysine are not gluconeogenic.', '{"0": "Lactate is converted to pyruvate by LDH and then to glucose in the liver (Cori cycle).\n\n**Would be correct if** humans lacked **lactate dehydrogenase** activity in the liver.", "1": "Alanine is transaminated to pyruvate and is the main gluconeogenic amino acid from muscle.\n\n**Would be correct if** the question asked about the purely ketogenic amino acids **leucine or lysine**.", "2": "Glycerol from triglyceride breakdown enters as DHAP via glycerol kinase in the liver.\n\n**Would be correct if** the question were about **adipose tissue**, which lacks glycerol kinase and cannot reuse glycerol itself.", "3": "Propionate becomes succinyl-CoA, a TCA intermediate that adds net carbons for oxaloacetate and glucose.\n\n**Would be correct if** severe **vitamin B12 deficiency** blocked methylmalonyl-CoA mutase, so propionate could no longer reach succinyl-CoA."}'),
  ('BCH-0029', 'Biochemistry', 'Carbohydrate metabolism', 'Glucose transport', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'After a meal, insulin increases glucose uptake into which tissues by moving GLUT-4 transporters from intracellular vesicles to the cell membrane?', '["Skeletal muscle and adipose tissue", "Liver and pancreatic β cells", "Brain neurons and placenta", "Red blood cells and the blood-brain barrier", "Small intestine and spermatozoa"]', 0, 0, '**GLUT-4** is the only **insulin-responsive** glucose transporter. Insulin binding triggers a signal (PI3K pathway) that moves GLUT-4 vesicles to the membrane in **skeletal muscle and adipose tissue** (and heart). Exercise also moves GLUT-4 to the membrane independently of insulin.

## Glucose transporters
| Transporter | Main sites | Feature |
|---|---|---|
| **GLUT-1** | **RBCs, blood-brain barrier**, placenta | Basal uptake, insulin-independent |
| **GLUT-2** | **Liver, β cells**, kidney, gut (basolateral) | **High Km**, bidirectional, glucose sensor |
| **GLUT-3** | **Neurons**, placenta | Low Km, high affinity |
| **GLUT-4** | **Skeletal muscle, adipose**, heart | **Insulin-dependent** |
| **GLUT-5** | Small intestine, sperm | **Fructose** transport |
| SGLT-1 / SGLT-2 | Gut / proximal tubule | Na+-coupled active transport (SGLT-2 blocked by gliflozins) |

> Insulin moves GLUT-4: muscle and fat.', '{"1": "Liver and β cells use GLUT-2, which is insulin-independent and lets glucose move in both directions.\n\n**Would be correct if** the question asked for the **high-Km transporter that lets β cells sense glucose**.", "2": "Neurons and placenta use GLUT-3, a high-affinity transporter that works without insulin.\n\n**Would be correct if** the question asked how **neurons keep glucose uptake** steady even at low blood glucose.", "3": "RBCs and the blood-brain barrier use GLUT-1, which does not need insulin.\n\n**Would be correct if** the question asked which transporter is defective in **GLUT-1 deficiency** (seizures, low CSF glucose).", "4": "Gut and sperm use GLUT-5, the fructose transporter.\n\n**Would be correct if** the question asked how **fructose** is absorbed from the intestine."}'),
  ('BCH-0030', 'Biochemistry', 'Carbohydrate metabolism', 'Gluconeogenesis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'The first step of gluconeogenesis from pyruvate occurs in mitochondria. The enzyme that carries it out requires biotin and is allosterically activated by acetyl-CoA. What is its product?', '["Phosphoenolpyruvate", "Acetyl-CoA", "Oxaloacetate", "Malonyl-CoA", "Lactate"]', 2, 2, '**Pyruvate carboxylase** (mitochondrial) adds CO2 to pyruvate to make **oxaloacetate**. It needs **biotin** and ATP, and is **activated by acetyl-CoA** (a signal that fatty acids are being burned and glucose should be made).

```flow
Pyruvate → (pyruvate carboxylase; biotin, ATP; + acetyl-CoA) → oxaloacetate
→ (PEP carboxykinase; GTP) → phosphoenolpyruvate
→ … reverse glycolysis …
→ fructose-1,6-BP → (fructose-1,6-bisphosphatase) → fructose-6-P
→ glucose-6-P → (glucose-6-phosphatase) → glucose
```

## Biotin-dependent carboxylases
| Enzyme | Reaction | Pathway |
|---|---|---|
| **Pyruvate carboxylase** | Pyruvate → **oxaloacetate** | Gluconeogenesis, TCA refill |
| **Acetyl-CoA carboxylase** | Acetyl-CoA → **malonyl-CoA** | Fatty acid synthesis |
| **Propionyl-CoA carboxylase** | Propionyl-CoA → methylmalonyl-CoA | Odd-chain FA, some amino acids |

**Raw egg white** contains **avidin**, which binds biotin and can cause deficiency.

> Pyruvate carboxylase: biotin, acetyl-CoA activates, makes oxaloacetate.', '{"0": "Phosphoenolpyruvate is made in the **next** step by PEP carboxykinase, which uses GTP, not biotin.\n\n**Would be correct if** the question asked for the product of **PEP carboxykinase**.", "1": "Acetyl-CoA is made from pyruvate by pyruvate dehydrogenase (TPP, lipoate, CoA, FAD, NAD+), which is inhibited, not activated, by acetyl-CoA.\n\n**Would be correct if** the question asked for the product of **pyruvate dehydrogenase**.", "3": "Malonyl-CoA comes from acetyl-CoA carboxylase, a biotin enzyme of fatty acid synthesis.\n\n**Would be correct if** the enzyme were **acetyl-CoA carboxylase**, activated by citrate and insulin.", "4": "Lactate comes from pyruvate via lactate dehydrogenase in the cytosol, using NADH.\n\n**Would be correct if** the question asked what pyruvate becomes in **anaerobic conditions** such as in red cells."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0031', 'Biochemistry', 'Carbohydrate metabolism', 'Glycogen storage diseases', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 2-year-old boy has hepatomegaly and mild fasting hypoglycaemia. Blood lactate and uric acid are normal, and CK is mildly raised. Liver biopsy shows excess glycogen whose outer branches are unusually short. Which enzyme is deficient?', '["Glucose-6-phosphatase", "Glycogen branching enzyme", "Hepatic glycogen phosphorylase", "Glycogen debranching enzyme (α-1,6-glucosidase)", "Lysosomal acid α-1,4-glucosidase"]', 3, 3, '**Cori disease (GSD type III)**: deficiency of the **debranching enzyme**. Phosphorylase shortens the outer chains until it reaches 4 residues from a branch point, then stops. Without debranching, glycogen with **short outer chains (limit dextrin)** builds up.

## Why lactate stays normal
| | **Von Gierke (I)** | **Cori (III)** |
|---|---|---|
| Glucose release from glycogen | Blocked at the last step | Partly possible (outer chains) |
| **Gluconeogenesis** | **Blocked** (needs G6Pase) | **Intact** |
| Lactate, uric acid | **↑** | **Normal** |
| Hypoglycaemia | Severe | Milder |
| Muscle involvement | No | **Often (CK ↑, weakness)** |
| Glycogen structure | Normal | **Abnormal (limit dextrin)** |

## Glycogen breakdown
```flow
Glycogen → (phosphorylase, PLP) → glucose-1-P from outer chains
→ stops 4 residues before each branch
→ debranching enzyme: moves 3 residues (transferase) + frees 1 glucose at the α-1,6 bond
→ phosphorylase continues
```

> Hypoglycaemia + hepatomegaly + NORMAL lactate + short outer chains = Cori (debranching).', '{"0": "Glucose-6-phosphatase deficiency blocks both glycogenolysis and gluconeogenesis, so lactate and uric acid are high.\n\n**Would be correct if** the child had **severe hypoglycaemia with lactic acidosis and hyperuricaemia**.", "1": "Branching enzyme deficiency (Andersen) gives long, unbranched glycogen chains and progressive cirrhosis.\n\n**Would be correct if** biopsy showed **long-chain, poorly branched glycogen** with cirrhosis.", "2": "Hepatic phosphorylase deficiency (Hers) gives mild hepatomegaly and hypoglycaemia but normal glycogen structure and no muscle involvement.\n\n**Would be correct if** biopsy showed **normal glycogen structure** with normal CK.", "4": "Acid maltase deficiency (Pompe) causes cardiomegaly with normal blood glucose.\n\n**Would be correct if** the infant had **massive cardiomegaly and hypotonia**."}'),
  ('BCH-0032', 'Biochemistry', 'Carbohydrate metabolism', 'Fructose metabolism', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A healthy 30-year-old woman has a routine urine test showing a positive reducing-sugar test but a negative glucose oxidase strip. Blood glucose is normal and she has no symptoms. Further testing identifies fructose in the urine. Which enzyme is most likely deficient?', '["Aldolase B", "Galactokinase", "Fructokinase", "Sorbitol dehydrogenase", "Glucose-6-phosphatase"]', 2, 2, '**Essential fructosuria**: a benign autosomal recessive deficiency of **fructokinase**. Fructose is not phosphorylated, so it is not trapped in cells and simply **spills into the urine**. No toxic metabolite forms.

## Fructose metabolism in the liver
```flow
Fructose → (fructokinase) → fructose-1-P
→ (aldolase B) → DHAP + glyceraldehyde
→ glycolysis or gluconeogenesis
```

| Defect | Block | Result |
|---|---|---|
| **Fructokinase** | First step | Fructose in blood and urine, **harmless** |
| **Aldolase B** | Second step | **Fructose-1-P traps phosphate**: hypoglycaemia, liver failure |

A small amount of fructose is also phosphorylated by **hexokinase** to fructose-6-P, so fructose is still partly used.

> Benign fructose in urine = fructokinase. Symptomatic after fruit = aldolase B.', '{"0": "Aldolase B deficiency (hereditary fructose intolerance) causes vomiting, hypoglycaemia and liver damage after fructose.\n\n**Would be correct if** she developed **vomiting and hypoglycaemia** after eating fruit or sugar.", "1": "Galactokinase deficiency puts galactose, not fructose, in the urine and causes cataracts.\n\n**Would be correct if** the reducing sugar were **galactose** and she had **early cataracts**.", "3": "Sorbitol dehydrogenase converts sorbitol to fructose; low activity in tissues contributes to diabetic complications, not fructosuria.\n\n**Would be correct if** the question asked why **sorbitol accumulates in the lens, retina and nerves** in diabetes.", "4": "Glucose-6-phosphatase deficiency causes severe fasting hypoglycaemia in infancy.\n\n**Would be correct if** an infant had **hypoglycaemia, lactic acidosis and hepatomegaly**."}'),
  ('BCH-0033', 'Biochemistry', 'Carbohydrate metabolism', 'Polyol pathway', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 50-year-old man with poorly controlled type 2 diabetes has early cataracts and a glove-and-stocking peripheral neuropathy. Part of the damage is caused by intracellular accumulation of an osmotically active sugar alcohol. Which enzyme forms this compound?', '["Sorbitol dehydrogenase", "Hexokinase", "Aldose reductase", "Glucose-6-phosphate dehydrogenase", "Glycogen synthase"]', 2, 2, 'In hyperglycaemia, excess glucose enters cells that do not need insulin (lens, retina, Schwann cells, kidney). **Aldose reductase** reduces glucose to **sorbitol**, using NADPH. These tissues have **little sorbitol dehydrogenase**, so sorbitol cannot leave or be converted to fructose.

```flow
Glucose ↑ → (aldose reductase, NADPH) → sorbitol
Sorbitol dehydrogenase low in lens / retina / nerve / kidney
→ sorbitol trapped (cannot cross membranes)
→ water drawn in (osmotic damage)
→ NADPH used up → glutathione ↓ → oxidative stress
→ cataract, retinopathy, neuropathy, nephropathy
```

## Polyol pathway
| Enzyme | Reaction | Cofactor | Tissues with low activity |
|---|---|---|---|
| **Aldose reductase** | Glucose → **sorbitol**; galactose → **galactitol** | **NADPH** | — |
| **Sorbitol dehydrogenase** | Sorbitol → fructose | NAD+ | **Lens, retina, Schwann cells, kidney** |

The **seminal vesicles** use this pathway normally to make fructose for sperm.

> Diabetic cataract and neuropathy: aldose reductase makes sorbitol.', '{"0": "Sorbitol dehydrogenase removes sorbitol by converting it to fructose; its **low** activity is why sorbitol builds up.\n\n**Would be correct if** the question asked which enzyme is **deficient in the lens** so sorbitol cannot be cleared.", "1": "Hexokinase phosphorylates glucose for glycolysis; it does not form a sugar alcohol.\n\n**Would be correct if** the question asked which enzyme **traps glucose in most cells** as glucose-6-phosphate.", "3": "G6PD generates NADPH in the HMP shunt; it does not make sorbitol.\n\n**Would be correct if** the question asked which enzyme deficiency causes **oxidant-induced haemolysis**.", "4": "Glycogen synthase builds glycogen, not sugar alcohols.\n\n**Would be correct if** the question asked which enzyme **insulin activates** to store glucose in liver and muscle."}'),
  ('BCH-0034', 'Biochemistry', 'Carbohydrate metabolism', 'Pyruvate metabolism', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 1-year-old boy has developmental delay, hypotonia and episodes of ataxia. Blood lactate, pyruvate and alanine are all raised, with a normal lactate-to-pyruvate ratio. Symptoms worsen after high-carbohydrate meals. Which dietary change is most appropriate?', '["A high-carbohydrate, low-fat diet", "Avoidance of fructose and sucrose", "A lactose-free diet", "A ketogenic diet, high in fat and in lysine and leucine", "Protein restriction with sodium benzoate"]', 3, 3, 'This is **pyruvate dehydrogenase (PDH) complex deficiency** (often X-linked E1α). Pyruvate cannot enter the TCA cycle as acetyl-CoA, so it is diverted to **lactate** (LDH) and **alanine** (ALT). The brain, which depends on glucose oxidation, suffers most.

```flow
Glucose → glycolysis → pyruvate
PDH blocked ✗ → acetyl-CoA ↓ → TCA cycle and ATP ↓ (brain)
Pyruvate piles up → lactate ↑ + alanine ↑
Carbohydrate load → more pyruvate → worse acidosis
```

## Treatment logic
| Fuel | Route to acetyl-CoA | Needs PDH? |
|---|---|---|
| Glucose | via pyruvate | **Yes** (blocked) |
| **Fatty acids** | β-oxidation | **No** |
| **Lysine, leucine** | Purely ketogenic | **No** |

So: **ketogenic diet** (high fat, ketogenic amino acids). **Thiamine** helps some forms (TPP is the E1 cofactor).

## PDH cofactors (memory: "Tender Loving Care For Nancy")
**T**PP (B1), **L**ipoic acid, **C**oA (B5), **F**AD (B2), **N**AD+ (B3). **Arsenic** inhibits lipoic acid.

A normal lactate:pyruvate ratio points to a block at PDH; a high ratio points to a respiratory chain (redox) defect.

> PDH deficiency: lactate + alanine ↑; treat with ketogenic diet (lysine, leucine).', '{"0": "A high-carbohydrate diet floods the blocked pathway with pyruvate and worsens lactic acidosis.\n\n**Would be correct if** the child had **von Gierke disease**, where frequent carbohydrate (cornstarch) feeds prevent hypoglycaemia.", "1": "Removing fructose and sucrose treats hereditary fructose intolerance.\n\n**Would be correct if** symptoms followed **fruit and sugar** with hypoglycaemia and liver damage (aldolase B deficiency).", "2": "A lactose-free diet treats galactosaemia or lactase deficiency.\n\n**Would be correct if** a **newborn** had jaundice, cataracts and E. coli sepsis on milk feeds.", "4": "Protein restriction with ammonia scavengers treats urea cycle defects.\n\n**Would be correct if** the child had **hyperammonaemia** with vomiting and encephalopathy after protein meals."}'),
  ('BCH-0035', 'Biochemistry', 'Carbohydrate metabolism', 'Red cell metabolism', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Mature red blood cells metabolise glucose but cannot use the TCA cycle or oxidative phosphorylation. What is their main source of ATP?', '["β-oxidation of fatty acids", "The hexose monophosphate shunt", "Anaerobic glycolysis, ending in lactate", "Oxidation of ketone bodies", "Glycogenolysis from red cell glycogen stores"]', 2, 2, 'Mature RBCs have **no nucleus, ribosomes or mitochondria**. They rely entirely on **glycolysis**, ending with pyruvate reduced to **lactate** (regenerating NAD+). Net yield is **2 ATP per glucose**.

## How red cells use glucose
| Pathway | Share | Purpose |
|---|---|---|
| **Glycolysis** | ~90% | **ATP** (Na+/K+ pump, shape), **NADH** for methaemoglobin reductase |
| **Rapoport-Luebering shunt** | Part of glycolysis | **2,3-BPG** (lowers O2 affinity); this bypass sacrifices 1 ATP |
| **HMP shunt** | ~10% | **NADPH** → reduced glutathione (oxidant defence) |

Red cells take up glucose by **GLUT-1** (insulin-independent). The lactate they produce goes to the liver for gluconeogenesis (**Cori cycle**).

> RBCs: glycolysis for ATP, HMP shunt for NADPH, no mitochondria.', '{"0": "β-oxidation takes place in mitochondria, which red cells lack.\n\n**Would be correct if** the question asked about the main fuel of **resting skeletal muscle or the heart**.", "1": "The HMP shunt makes NADPH and ribose but no ATP.\n\n**Would be correct if** the question asked how red cells **protect themselves against oxidant damage**.", "3": "Ketone bodies are oxidised in mitochondria, so red cells cannot use them.\n\n**Would be correct if** the question asked about the **brain''s** fuel in prolonged starvation.", "4": "Red cells store essentially no glycogen.\n\n**Would be correct if** the question asked about the fuel for **short bursts of intense exercise in skeletal muscle**."}'),
  ('BCH-0036', 'Biochemistry', 'Carbohydrate metabolism', 'Fasting and fed states', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 40-year-old man has eaten nothing for 3 days but has drunk water. His blood glucose is 3.8 mmol/L. What is now the main source of his blood glucose?', '["Hepatic gluconeogenesis from amino acids, glycerol and lactate", "Hepatic glycogenolysis", "Glycogenolysis in skeletal muscle", "Conversion of ketone bodies to glucose", "Gluconeogenesis from even-chain fatty acids"]', 0, 0, '**Liver glycogen is largely used up within about 24 hours** of fasting. After that, blood glucose depends on **gluconeogenesis** in the liver (and, in prolonged fasting, the kidney).

## Fuel timeline in fasting
| Time | Main glucose source | Other changes |
|---|---|---|
| Fed (0–4 h) | Dietary glucose | Insulin ↑, storage |
| 4–24 h | **Liver glycogenolysis** + rising gluconeogenesis | Glucagon ↑ |
| **1–3 days** | **Gluconeogenesis** (muscle amino acids, glycerol, lactate) | Lipolysis ↑, ketone bodies ↑ |
| **Weeks** | Gluconeogenesis (reduced), **kidney** contributes | **Brain uses ketone bodies**, sparing muscle protein |

## Why muscle glycogen cannot help
Muscle **lacks glucose-6-phosphatase**, so its glycogen gives glucose-6-P for the muscle''s own use only.

> After the first day of fasting, blood glucose comes from gluconeogenesis.', '{"1": "Liver glycogen is the main source only for the first ~12–24 hours, and is exhausted by day 3.\n\n**Would be correct if** he had fasted only **overnight** (8–12 hours).", "2": "Muscle lacks glucose-6-phosphatase and cannot release free glucose into the blood.\n\n**Would be correct if** the question asked about the fuel for the **muscle''s own contraction** during sprinting.", "3": "Ketone bodies cannot be converted to glucose; they are an alternative fuel that spares glucose.\n\n**Would be correct if** the question asked what the **brain increasingly burns** after weeks of starvation.", "4": "Even-chain fatty acids give acetyl-CoA, which cannot make net glucose.\n\n**Would be correct if** the question asked what **supplies the ATP** that drives hepatic gluconeogenesis."}'),
  ('BCH-0037', 'Biochemistry', 'Carbohydrate metabolism', 'Regulation of glycolysis and gluconeogenesis', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In the fasting state, glucagon raises cAMP in hepatocytes and activates protein kinase A. Through which change does this most directly switch the liver from glycolysis to gluconeogenesis?', '["Rise in fructose-2,6-bisphosphate", "Activation of glycogen synthase", "Activation of hepatic pyruvate kinase", "Fall in acetyl-CoA concentration", "Fall in fructose-2,6-bisphosphate"]', 0, 4, '**Fructose-2,6-bisphosphate (F-2,6-BP)** is the strongest activator of **PFK-1** (glycolysis) and inhibitor of **fructose-1,6-bisphosphatase** (gluconeogenesis). Its level is set by the bifunctional enzyme **PFK-2 / FBPase-2**.

```flow
Fasting → glucagon ↑ → cAMP ↑ → PKA
→ phosphorylates bifunctional enzyme
→ PFK-2 OFF, FBPase-2 ON
→ fructose-2,6-BP ↓
→ PFK-1 less active (glycolysis ↓)
→ FBPase-1 released from inhibition (gluconeogenesis ↑)
PKA also phosphorylates and inactivates hepatic pyruvate kinase
```

## Fed vs fasting liver
| | Fed (insulin) | Fasting (glucagon) |
|---|---|---|
| Bifunctional enzyme | Dephosphorylated: **PFK-2 active** | Phosphorylated: **FBPase-2 active** |
| **F-2,6-BP** | **↑** | **↓** |
| Glycolysis | ↑ | ↓ |
| Gluconeogenesis | ↓ | ↑ |
| Pyruvate kinase | Active | **Inactive** (phosphorylated) |
| Glycogen | Synthase active | **Phosphorylase active** |

> Glucagon lowers F-2,6-BP: glycolysis off, gluconeogenesis on.', '{"0": "A rise in F-2,6-BP stimulates PFK-1 and glycolysis; this is the fed, insulin-driven state.\n\n**Would be correct if** the question asked how **insulin after a meal** stimulates hepatic glycolysis.", "1": "Glucagon and PKA **inactivate** glycogen synthase by phosphorylation.\n\n**Would be correct if** the question asked how **insulin** promotes glycogen storage after a meal.", "2": "PKA **inactivates** hepatic pyruvate kinase, which prevents PEP being wasted back to pyruvate.\n\n**Would be correct if** the question asked about the **fed state**, when dephosphorylated pyruvate kinase is active.", "3": "In fasting, acetyl-CoA **rises** from β-oxidation and activates pyruvate carboxylase, which supports gluconeogenesis.\n\n**Would be correct if** the question asked about the **fed state**, when fatty acid oxidation is suppressed."}'),
  ('BCH-0038', 'Biochemistry', 'Carbohydrate metabolism', 'Alcohol and carbohydrate metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A thin 45-year-old man is brought in confused after two days of binge drinking with almost no food. Blood glucose is 2.1 mmol/L and lactate is raised. Which mechanism best explains his hypoglycaemia?', '["Ethanol directly stimulating insulin secretion", "Ethanol inhibiting intestinal glucose absorption", "Acetaldehyde blocking glucose-6-phosphatase", "A raised NADH/NAD+ ratio diverting pyruvate and oxaloacetate away from gluconeogenesis", "Ethanol increasing glucose uptake by skeletal muscle"]', 3, 3, 'Ethanol is oxidised in the liver by **alcohol dehydrogenase** and **aldehyde dehydrogenase**, both of which reduce NAD+ to **NADH**. The high **NADH/NAD+ ratio** pushes equilibria the wrong way for gluconeogenesis.

```flow
Ethanol → acetaldehyde → acetate (NAD+ → NADH at each step)
NADH/NAD+ ↑
→ pyruvate → lactate (lactic acidosis)
→ oxaloacetate → malate
→ DHAP → glycerol-3-P (also fuels fatty liver)
→ gluconeogenic substrates drained → gluconeogenesis ↓
+ starved for 2 days → liver glycogen already gone
→ HYPOGLYCAEMIA
```

## Effects of high NADH in alcohol use
| Effect | Clinical result |
|---|---|
| Pyruvate → lactate | **Lactic acidosis** |
| OAA → malate, gluconeogenesis ↓ | **Fasting hypoglycaemia** |
| Glycerol-3-P ↑, β-oxidation ↓ | **Fatty liver** |
| Acetyl-CoA → ketones | **Alcoholic ketoacidosis** |
| Lactate competes with urate excretion | **Hyperuricaemia**, gout |

Always give **thiamine** with (or before) glucose in a malnourished drinker.

> Alcohol hypoglycaemia = NADH ↑ blocks gluconeogenesis in a person with no glycogen.', '{"0": "Ethanol does not significantly stimulate insulin secretion; insulin is low in this state.\n\n**Would be correct if** the patient had taken a **sulfonylurea**, which causes hypoglycaemia with high insulin and C-peptide.", "1": "He has eaten almost nothing, so absorption is not the issue, and ethanol does not block glucose absorption.\n\n**Would be correct if** the question asked about drugs like **acarbose** that slow carbohydrate digestion.", "2": "Acetaldehyde does not inhibit glucose-6-phosphatase.\n\n**Would be correct if** the patient had **von Gierke disease**, an inherited deficiency of glucose-6-phosphatase.", "4": "Ethanol does not increase muscle glucose uptake.\n\n**Would be correct if** the hypoglycaemia followed **prolonged strenuous exercise** on an empty stomach, or an insulin overdose."}'),
  ('BCH-0039', 'Biochemistry', 'Carbohydrate metabolism', 'Oxidative phosphorylation', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A young woman bought ''slimming pills'' online. She now has fever of 40.5 °C, sweating, tachycardia and rapid breathing. The pills contain 2,4-dinitrophenol. Which change best describes its effect on mitochondria?', '["Oxygen consumption and ATP synthesis both fall", "Oxygen consumption falls while ATP synthesis stays normal", "Electron transport stops at complex IV", "Oxygen consumption increases while ATP synthesis falls", "ATP synthase is directly blocked"]', 3, 3, '**2,4-Dinitrophenol (DNP)** is an **uncoupler**. It carries protons back across the inner mitochondrial membrane, **dissipating the proton gradient** without passing through ATP synthase.

```flow
Uncoupler → proton gradient collapses
→ ATP synthase cannot make ATP (ATP ↓)
→ electron transport runs faster to restore gradient (O2 consumption ↑)
→ energy released as HEAT → hyperthermia
```

## Inhibitors vs uncouplers
| Agent | Site | O2 consumption | ATP synthesis | Clinical clue |
|---|---|---|---|---|
| **Uncouplers** (2,4-DNP, **aspirin overdose**, thermogenin in brown fat) | Proton gradient | **↑** | **↓** | **Hyperthermia** |
| **Rotenone**, amytal | Complex I | ↓ | ↓ | |
| Antimycin A | Complex III | ↓ | ↓ | |
| **Cyanide, CO**, azide, H2S | **Complex IV** | ↓ | ↓ | Lactic acidosis, bright red venous blood (cyanide) |
| **Oligomycin** | **ATP synthase (F0)** | ↓ | ↓ | |

**Thermogenin (UCP-1)** in **brown fat** is the body''s natural uncoupler for heat in newborns.

> Uncoupler: O2 use ↑, ATP ↓, heat ↑.', '{"0": "Both falling is what happens with electron transport inhibitors or ATP synthase inhibitors, not uncouplers.\n\n**Would be correct if** she had taken **cyanide** or **oligomycin**.", "1": "No mitochondrial poison lowers oxygen use while keeping ATP normal.\n\n**Would be correct if** the question asked about a **healthy resting cell with a low ATP demand**, where respiratory control slows both together.", "2": "Blocking complex IV stops oxygen use and ATP production together.\n\n**Would be correct if** the poison were **cyanide or carbon monoxide** (e.g. a house fire victim).", "4": "Directly blocking ATP synthase builds up the proton gradient, which then slows electron transport and oxygen use.\n\n**Would be correct if** the agent were **oligomycin**."}'),
  ('BCH-0040', 'Biochemistry', 'Carbohydrate metabolism', 'TCA cycle', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'In the TCA cycle, one step produces a high-energy phosphate bond (GTP or ATP) by substrate-level phosphorylation. Which enzyme catalyses this step?', '["Succinyl-CoA synthetase (succinate thiokinase)", "Isocitrate dehydrogenase", "α-Ketoglutarate dehydrogenase", "Succinate dehydrogenase", "Malate dehydrogenase"]', 0, 0, '**Succinyl-CoA synthetase** converts **succinyl-CoA → succinate**. The energy of the thioester bond makes **GTP** (or ATP in some tissues). This is the **only substrate-level phosphorylation** in the TCA cycle.

## TCA cycle energy yield (per acetyl-CoA)
| Step | Enzyme | Product |
|---|---|---|
| Isocitrate → α-KG | **Isocitrate dehydrogenase** (**rate-limiting**) | NADH + CO2 |
| α-KG → succinyl-CoA | **α-KG dehydrogenase** (TPP, lipoate, CoA, FAD, NAD+) | NADH + CO2 |
| Succinyl-CoA → succinate | **Succinyl-CoA synthetase** | **GTP** |
| Succinate → fumarate | **Succinate dehydrogenase** (= **complex II**) | **FADH2** |
| Malate → oxaloacetate | Malate dehydrogenase | NADH |

**Total per turn**: 3 NADH + 1 FADH2 + 1 GTP ≈ **10 ATP**.

Glycolysis has its own two substrate-level steps: **phosphoglycerate kinase** and **pyruvate kinase**.

> The only GTP-making step in the TCA cycle: succinyl-CoA synthetase.', '{"1": "Isocitrate dehydrogenase is the rate-limiting step and yields NADH, not GTP.\n\n**Would be correct if** the question asked for the **rate-limiting enzyme** of the TCA cycle.", "2": "α-Ketoglutarate dehydrogenase makes NADH and CO2 and needs the same cofactors as PDH.\n\n**Would be correct if** the question asked which TCA enzyme is **impaired in thiamine deficiency**.", "3": "Succinate dehydrogenase makes FADH2 and is also complex II of the electron transport chain.\n\n**Would be correct if** the question asked for the TCA enzyme **embedded in the inner mitochondrial membrane**.", "4": "Malate dehydrogenase makes NADH and regenerates oxaloacetate.\n\n**Would be correct if** the question asked which step **regenerates oxaloacetate** to close the cycle."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0021' AND 'BCH-0040';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
