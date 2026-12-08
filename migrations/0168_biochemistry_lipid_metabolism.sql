-- PGET Paper I and FCPS Part 1: Biochemistry, Lipid metabolism, 20 questions (BCH-0041 to BCH-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0041', 'Biochemistry', 'Lipid metabolism', 'Fatty acid oxidation', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A previously well 18-month-old girl becomes lethargic and then has a seizure after 16 hours without food during a viral illness with vomiting. Blood glucose is 1.9 mmol/L, urine ketones are negative, ammonia is mildly raised and urine shows dicarboxylic acids. Plasma acylcarnitines show raised octanoylcarnitine (C8). Which enzyme is most likely deficient?', '["Glucose-6-phosphatase", "Carnitine palmitoyltransferase II", "Medium-chain acyl-CoA dehydrogenase", "HMG-CoA lyase", "Pyruvate carboxylase"]', 2, 2, '**MCAD deficiency** is the commonest fatty acid oxidation disorder (autosomal recessive). During fasting the liver cannot fully oxidise fatty acids, so it lacks **acetyl-CoA for ketone bodies** and **ATP for gluconeogenesis**.

```flow
Fasting + illness → lipolysis ↑
→ β-oxidation stalls at medium chains (C6-C10)
→ acetyl-CoA ↓ → ketone bodies ↓ (HYPOKETOTIC)
→ ATP ↓ + no acetyl-CoA to activate pyruvate carboxylase → gluconeogenesis ↓ → HYPOGLYCAEMIA
→ medium-chain acids ω-oxidised → dicarboxylic aciduria
→ octanoylcarnitine (C8) ↑
```

## Hypoglycaemia: are ketones appropriate?
| Ketones | Think of |
|---|---|
| **Low (hypoketotic)** | **Fatty acid oxidation defects (MCAD)**, carnitine deficiency, **hyperinsulinism** |
| High | Normal fasting, ketotic hypoglycaemia, GSD (except type I), adrenal insufficiency |

**Management**: **avoid fasting**, give IV dextrose during illness, frequent feeds. Can present as **sudden infant death**.

> Fasting hypoglycaemia + NO ketones + C8 acylcarnitine = MCAD deficiency.', '{"0": "Von Gierke disease presents in early infancy with hepatomegaly, lactic acidosis and hyperuricaemia, and ketones are usually present.\n\n**Would be correct if** a **young infant** had hypoglycaemia after a short fast with a **large liver and lactic acidosis**.", "1": "CPT-II deficiency classically causes exercise-induced myoglobinuria in adults; acylcarnitine shows long-chain (C16, C18) species.\n\n**Would be correct if** a young adult had **myoglobinuria after prolonged exercise** with raised long-chain acylcarnitines.", "3": "HMG-CoA lyase deficiency blocks ketone synthesis but presents with a distinct organic aciduria (3-hydroxy-3-methylglutaric acid), not raised C8 acylcarnitine.\n\n**Would be correct if** urine showed **3-hydroxy-3-methylglutaric acid** with hypoketotic hypoglycaemia.", "4": "Pyruvate carboxylase deficiency causes lactic acidosis and neurological disease from early infancy.\n\n**Would be correct if** the child had **severe lactic acidosis and developmental delay from the newborn period**, with ketones present."}'),
  ('BCH-0042', 'Biochemistry', 'Lipid metabolism', 'Regulation of fat metabolism', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'After a carbohydrate-rich meal, the liver synthesises fatty acids and at the same time prevents newly made fatty acids from being oxidised. Which molecule directly inhibits the transport of long-chain fatty acids into mitochondria?', '["Citrate", "Acetyl-CoA", "Carnitine", "Malonyl-CoA", "Palmitoyl-CoA"]', 3, 3, '**Malonyl-CoA**, the first committed intermediate of fatty acid synthesis (made by **acetyl-CoA carboxylase**), inhibits **carnitine palmitoyltransferase I (CPT-I)**. This stops a futile cycle of making and burning fat at the same time.

```flow
Fed state: insulin ↑
→ acetyl-CoA carboxylase active → malonyl-CoA ↑
→ fatty acid synthesis ↑
→ malonyl-CoA inhibits CPT-I → β-oxidation ↓

Fasting: glucagon ↑ → ACC phosphorylated (off) → malonyl-CoA ↓
→ CPT-I free → β-oxidation and ketogenesis ↑
```

## Carnitine shuttle
| Step | Location | Note |
|---|---|---|
| Fatty acid → **acyl-CoA** | Cytosol (outer membrane) | Acyl-CoA synthetase |
| Acyl-CoA → acylcarnitine | Outer membrane | **CPT-I** (rate-limiting, **inhibited by malonyl-CoA**) |
| Acylcarnitine crosses | Inner membrane | Translocase |
| Acylcarnitine → acyl-CoA | Matrix | **CPT-II** |

Medium- and short-chain fatty acids enter mitochondria **without carnitine**.

> Malonyl-CoA blocks CPT-I: you cannot make fat and burn it at once.', '{"0": "Citrate activates acetyl-CoA carboxylase and carries acetyl groups out of mitochondria; it does not directly inhibit CPT-I.\n\n**Would be correct if** the question asked which molecule **allosterically activates acetyl-CoA carboxylase**.", "1": "Acetyl-CoA is the substrate of acetyl-CoA carboxylase and activates pyruvate carboxylase; it does not block CPT-I.\n\n**Would be correct if** the question asked which molecule **activates pyruvate carboxylase** in fasting.", "2": "Carnitine is required for long-chain fatty acid entry; it is the carrier, not the inhibitor.\n\n**Would be correct if** the question asked what is **deficient** in a patient with hypoketotic hypoglycaemia and muscle weakness from carnitine deficiency.", "4": "Palmitoyl-CoA is the product that feeds back to inhibit acetyl-CoA carboxylase, not CPT-I.\n\n**Would be correct if** the question asked which end product **inhibits acetyl-CoA carboxylase**."}'),
  ('BCH-0043', 'Biochemistry', 'Lipid metabolism', 'Lipoprotein disorders', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 28-year-old man has thickened Achilles tendons, xanthelasma and a corneal arcus. His father died of a myocardial infarction at 42. Fasting LDL cholesterol is 7.8 mmol/L with normal triglycerides. Which protein is most likely defective?', '["Lipoprotein lipase", "Apolipoprotein E", "Microsomal triglyceride transfer protein", "Lecithin-cholesterol acyltransferase", "LDL receptor"]', 0, 4, '**Familial hypercholesterolaemia (FH, type IIa)**: autosomal dominant defect of the **LDL receptor** (or apoB-100 or gain-of-function PCSK9). LDL cannot be cleared by the liver, so **LDL cholesterol is very high**.

## Primary hyperlipidaemias
| Type | Defect | Raised | Key signs |
|---|---|---|---|
| **I** | **LPL or apoC-II** | **Chylomicrons** (TG) | **Pancreatitis**, eruptive xanthomas, lipaemia retinalis |
| **IIa** | **LDL receptor**, apoB-100, PCSK9 | **LDL** | **Tendon xanthomas**, premature CAD |
| IIb | Polygenic (familial combined) | LDL + VLDL | Premature CAD |
| **III** | **ApoE2/E2** | Remnants (IDL, chylomicron remnants) | **Palmar** and tuberoeruptive xanthomas |
| IV | VLDL overproduction | VLDL (TG) | Pancreatitis risk |

**Homozygous FH**: LDL > 13 mmol/L, MI in childhood. Treat with **statins**, ezetimibe, **PCSK9 inhibitors**; screen relatives (cascade screening).

> Tendon xanthomas + very high LDL + early MI in family = LDL receptor defect.', '{"0": "LPL deficiency raises chylomicrons and triglycerides, causing pancreatitis and eruptive xanthomas, not tendon xanthomas with normal TG.\n\n**Would be correct if** a child had **milky plasma, eruptive xanthomas and recurrent pancreatitis**.", "1": "ApoE2 homozygosity (type III) raises remnant lipoproteins, with both cholesterol and TG high and palmar xanthomas.\n\n**Would be correct if** he had **palmar crease xanthomas** with raised cholesterol AND triglycerides.", "2": "MTP deficiency (abetalipoproteinaemia) causes **very low** LDL and chylomicrons with fat malabsorption.\n\n**Would be correct if** a child had **steatorrhoea, acanthocytes and ataxia** with almost no plasma LDL.", "3": "LCAT deficiency causes low HDL, corneal opacities and renal failure.\n\n**Would be correct if** he had **diffuse corneal clouding, low HDL and proteinuria**."}'),
  ('BCH-0044', 'Biochemistry', 'Lipid metabolism', 'Lipoprotein disorders', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 9-year-old boy is admitted with acute pancreatitis. He has crops of yellow papules on his buttocks, and fundoscopy shows creamy-white retinal vessels. A blood sample left in the fridge overnight forms a creamy layer on top over a clear infranatant. Triglycerides are 35 mmol/L. Which protein is deficient?', '["LDL receptor", "Lipoprotein lipase", "Apolipoprotein B-100", "Hepatic lipase", "Cholesteryl ester transfer protein"]', 1, 1, '**Familial chylomicronaemia (type I)**: autosomal recessive deficiency of **lipoprotein lipase (LPL)** or its activator **apoC-II**. Chylomicron triglyceride cannot be hydrolysed in capillaries, so **chylomicrons accumulate**.

## Lipoprotein lipase
| Feature | Detail |
|---|---|
| Location | Capillary endothelium of **adipose, muscle, heart** |
| Activator | **ApoC-II** |
| Substrates | Chylomicrons and VLDL triglyceride |
| Stimulated by | **Insulin** (adipose) |

## The fridge test
| Appearance after standing | Lipoprotein |
|---|---|
| **Creamy top, clear below** | **Chylomicrons** (type I) |
| Creamy top, turbid below | Chylomicrons + VLDL (type V) |
| Uniformly turbid | VLDL (type IV) |

**Risk**: TG > 10 mmol/L → **acute pancreatitis**. Treat with a very low-fat diet; medium-chain triglycerides are absorbed directly into the portal vein.

> Pancreatitis + eruptive xanthomas + lipaemia retinalis + creamy layer = LPL (or apoC-II) deficiency.', '{"0": "LDL receptor defects raise LDL, not chylomicrons, and do not cause pancreatitis.\n\n**Would be correct if** the child had **tendon xanthomas** and a very high LDL with normal triglycerides.", "2": "ApoB-100 defects (familial defective apoB) mimic FH with raised LDL.\n\n**Would be correct if** LDL were raised with **tendon xanthomas** and the LDL receptor was normal.", "3": "Hepatic lipase deficiency is rare and raises remnants and HDL triglyceride, without massive chylomicronaemia in childhood.\n\n**Would be correct if** an adult had raised **IDL and TG-rich HDL** with premature atherosclerosis.", "4": "CETP deficiency raises HDL cholesterol and is largely harmless.\n\n**Would be correct if** a healthy person had a **very high HDL** cholesterol found on screening."}'),
  ('BCH-0045', 'Biochemistry', 'Lipid metabolism', 'Lipoprotein disorders', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 2-year-old child has had fatty, foul-smelling stools since infancy and now has poor growth, an unsteady gait and loss of tendon reflexes. The blood film shows acanthocytes. Plasma cholesterol and triglycerides are extremely low, and no chylomicrons, VLDL or LDL are found after a fatty meal. What is the underlying defect?', '["Lipoprotein lipase deficiency", "LDL receptor deficiency", "Absent microsomal triglyceride transfer protein, so apoB-containing lipoproteins cannot be assembled", "Pancreatic lipase deficiency", "Bile salt deficiency from biliary atresia"]', 2, 2, '**Abetalipoproteinaemia** (autosomal recessive): **MTP** deficiency. Without MTP, **apoB-48** (gut) and **apoB-100** (liver) cannot be loaded with lipid, so **chylomicrons, VLDL and LDL are absent**.

```flow
MTP absent
→ enterocytes cannot export chylomicrons → fat trapped in gut cells → steatorrhoea
→ liver cannot export VLDL → LDL absent
→ fat-soluble vitamins (A, D, E, K) not absorbed
→ vitamin E ↓ → spinocerebellar degeneration (ataxia, areflexia), retinitis pigmentosa
→ abnormal red cell membrane lipids → acanthocytes
```

## Key features
| Feature | Cause |
|---|---|
| **Steatorrhoea**, failure to thrive | No chylomicrons |
| **Acanthocytes** | Membrane lipid imbalance |
| **Ataxia, areflexia, retinitis pigmentosa** | **Vitamin E** deficiency |
| Gut biopsy | **Lipid-filled enterocytes** |

**Treatment**: low-fat diet and high-dose **vitamin E** (plus A, D, K).

> Acanthocytes + steatorrhoea + ataxia + absent LDL = abetalipoproteinaemia (MTP).', '{"0": "LPL deficiency causes massive **chylomicronaemia**, the opposite of absent lipoproteins.\n\n**Would be correct if** the child had **milky plasma, pancreatitis and eruptive xanthomas**.", "1": "LDL receptor deficiency raises LDL and causes tendon xanthomas.\n\n**Would be correct if** plasma LDL were **very high** with early coronary disease.", "3": "Pancreatic lipase deficiency causes steatorrhoea, but lipoproteins and the blood film are normal and neurology does not follow so early.\n\n**Would be correct if** the child had isolated **fatty stools with normal lipoproteins** and no acanthocytes.", "4": "Biliary atresia causes fat malabsorption with **conjugated jaundice and pale stools** from early infancy.\n\n**Would be correct if** the infant had **persistent jaundice, pale stools and dark urine**."}'),
  ('BCH-0046', 'Biochemistry', 'Lipid metabolism', 'Ketone bodies', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 16-year-old girl with type 1 diabetes presents in diabetic ketoacidosis. Her urine dipstick (nitroprusside reaction) shows only small ketones despite a severe metabolic acidosis. After insulin and fluids, the urine ketone reading paradoxically rises. Which ketone body predominates in DKA but is NOT detected by the nitroprusside test?', '["Acetoacetate", "Acetone", "Acetyl-CoA", "β-Hydroxybutyrate", "HMG-CoA"]', 3, 3, 'In DKA the high **NADH/NAD+** ratio pushes acetoacetate to **β-hydroxybutyrate (β-OHB)**, so β-OHB:acetoacetate rises from about 1:1 to as much as **10:1**. The **nitroprusside** test detects **acetoacetate** (and weakly acetone), **not β-OHB**.

```flow
Insulin ↓, glucagon ↑ → lipolysis → fatty acids → liver
→ β-oxidation → acetyl-CoA
→ HMG-CoA synthase (mitochondrial, rate-limiting) → HMG-CoA
→ HMG-CoA lyase → acetoacetate
→ β-OHB (via NADH) or acetone (spontaneous, fruity breath)
```

## Ketone bodies
| Ketone | Nitroprusside | Notes |
|---|---|---|
| **β-Hydroxybutyrate** | **Not detected** | Predominant in DKA; **measure in blood** |
| **Acetoacetate** | **Detected** | Rises as treatment converts β-OHB back |
| Acetone | Weakly detected | Fruity breath; not used as fuel |

**Clinical point**: monitor DKA with **blood β-OHB**, not urine dipsticks.

> DKA: β-OHB dominates, and urine strips miss it.', '{"0": "Acetoacetate is the ketone the nitroprusside test does detect; its rise during treatment explains the paradox.\n\n**Would be correct if** the question asked which ketone **the urine dipstick measures**.", "1": "Acetone is detected weakly and causes the fruity breath, but it is a minor, volatile product.\n\n**Would be correct if** the question asked which ketone body gives the **fruity smell** on the breath.", "2": "Acetyl-CoA is the precursor of ketone bodies, not a ketone body itself.\n\n**Would be correct if** the question asked for the **substrate** from which the liver makes ketones.", "4": "HMG-CoA is an intermediate in ketogenesis (and cholesterol synthesis), not a circulating ketone.\n\n**Would be correct if** the question asked for the **intermediate made by the rate-limiting enzyme** of ketogenesis."}'),
  ('BCH-0047', 'Biochemistry', 'Lipid metabolism', 'Cholesterol metabolism', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 55-year-old man with hypercholesterolaemia is started on atorvastatin. His LDL falls by 45%. Which mechanism best explains this fall?', '["Inhibition of intestinal cholesterol absorption at NPC1L1", "Inhibition of HMG-CoA reductase, causing the liver to make more LDL receptors", "Binding of bile acids in the gut lumen", "Activation of lipoprotein lipase via PPAR-α", "Blocking PCSK9 so LDL receptors are recycled"]', 1, 1, '**Statins** competitively inhibit **HMG-CoA reductase**, the **rate-limiting enzyme of cholesterol synthesis** (HMG-CoA → mevalonate).

```flow
Statin → HMG-CoA reductase ↓ → hepatocyte cholesterol ↓
→ SREBP-2 activated
→ more LDL receptors made
→ more LDL cleared from blood → plasma LDL ↓
```

## Lipid-lowering drugs
| Drug | Target | Main effect |
|---|---|---|
| **Statins** | **HMG-CoA reductase** | **LDL ↓↓** |
| **Ezetimibe** | **NPC1L1** (gut) | LDL ↓ |
| **Bile acid sequestrants** (cholestyramine) | Bind bile acids | LDL ↓, TG may ↑ |
| **Fibrates** | **PPAR-α** → LPL ↑ | **TG ↓↓**, HDL ↑ |
| **PCSK9 inhibitors** (evolocumab) | PCSK9 | LDL ↓↓ |
| Niacin | Hormone-sensitive lipase ↓ | HDL ↑, TG ↓ |

Side effects of statins: **myopathy** (worse with fibrates, macrolides), raised transaminases.

> Statins: HMG-CoA reductase ↓ → LDL receptors ↑.', '{"0": "Blocking NPC1L1 is how ezetimibe reduces cholesterol absorption.\n\n**Would be correct if** the drug were **ezetimibe**.", "2": "Binding bile acids is how cholestyramine and colesevelam work.\n\n**Would be correct if** the drug were a **bile acid sequestrant**, often with bloating and raised triglycerides.", "3": "PPAR-α activation is the action of fibrates, which mainly lower triglycerides.\n\n**Would be correct if** the drug were **fenofibrate** used for very high triglycerides.", "4": "Blocking PCSK9 is how evolocumab and alirocumab work.\n\n**Would be correct if** the drug were an **injected monoclonal antibody** against PCSK9."}'),
  ('BCH-0048', 'Biochemistry', 'Lipid metabolism', 'Sphingolipidoses', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 9-month-old infant of first-cousin parents was normal until 5 months. She now has loss of milestones, an exaggerated startle to sound, hypotonia and seizures. Fundoscopy shows a cherry-red spot at the macula. There is no hepatosplenomegaly. Which enzyme is deficient?', '["Sphingomyelinase", "Glucocerebrosidase", "α-Galactosidase A", "Hexosaminidase A", "Arylsulfatase A"]', 3, 3, '**Tay-Sachs disease** (autosomal recessive): deficiency of **hexosaminidase A**, so **GM2 ganglioside** accumulates in neurons. Neurons swell with **"onion-skin" lysosomes**.

## Lysosomal storage diseases
| Disease | Enzyme | Stored | Key features |
|---|---|---|---|
| **Tay-Sachs** | **Hexosaminidase A** | GM2 ganglioside | **Cherry-red spot, NO organomegaly**, startle |
| **Niemann-Pick A** | **Sphingomyelinase** | Sphingomyelin | **Cherry-red spot + hepatosplenomegaly**, foam cells |
| **Gaucher** | **Glucocerebrosidase** | Glucocerebroside | HSM, **bone crises**, crumpled tissue paper cells |
| **Fabry** | **α-Galactosidase A** (X-linked) | Ceramide trihexoside | Painful neuropathy, angiokeratomas, renal failure |
| **Krabbe** | Galactocerebrosidase | Galactocerebroside | Optic atrophy, globoid cells |
| **Metachromatic leukodystrophy** | **Arylsulfatase A** | Sulfatides | Demyelination, ataxia |

All are autosomal recessive except **Fabry** and **Hunter** (X-linked).

> Cherry-red spot without a big liver or spleen = Tay-Sachs. With them = Niemann-Pick.', '{"0": "Sphingomyelinase deficiency (Niemann-Pick) also gives a cherry-red spot, but with marked hepatosplenomegaly and foam cells.\n\n**Would be correct if** the infant had a cherry-red spot **with a large liver and spleen**.", "1": "Glucocerebrosidase deficiency (Gaucher) causes hepatosplenomegaly, bone pain and pancytopenia; type 1 spares the brain.\n\n**Would be correct if** a child had **massive splenomegaly, bone crises and an Erlenmeyer flask femur**.", "2": "α-Galactosidase A deficiency (Fabry) is X-linked and presents later with burning limb pain and renal disease.\n\n**Would be correct if** a boy had **burning pain in his hands, angiokeratomas and proteinuria**.", "4": "Arylsulfatase A deficiency (metachromatic leukodystrophy) causes demyelination with gait disturbance after normal early development.\n\n**Would be correct if** a toddler had **progressive ataxia and peripheral neuropathy** with metachromatic granules on nerve biopsy."}'),
  ('BCH-0049', 'Biochemistry', 'Lipid metabolism', 'Sphingolipidoses', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 15-year-old boy has a massively enlarged spleen, easy bruising and episodes of severe bone pain. X-ray shows Erlenmeyer flask deformity of the distal femurs. Bone marrow shows large macrophages with fibrillary cytoplasm like crumpled tissue paper. His intelligence is normal. Which enzyme is deficient?', '["Glucocerebrosidase", "Sphingomyelinase", "Hexosaminidase A", "Galactocerebrosidase", "α-L-Iduronidase"]', 0, 0, '**Gaucher disease** is the **commonest lysosomal storage disease**. Deficiency of **glucocerebrosidase (β-glucosidase)** lets **glucocerebroside** build up in macrophages (**Gaucher cells**).

## Gaucher disease
| Feature | Explanation |
|---|---|
| **Hepatosplenomegaly** | Gaucher cells in spleen and liver |
| **Pancytopenia, bruising** | Hypersplenism, marrow infiltration |
| **Bone crises, Erlenmeyer flask femur**, avascular necrosis | Marrow infiltration |
| **Crumpled tissue paper** macrophages | PAS-positive stored lipid |
| Type 1 (adult) | **No CNS** involvement (commonest) |
| Types 2 and 3 | Neurological |

**Treatment**: **enzyme replacement** (imiglucerase) or substrate reduction (eliglustat, miglustat).

> Big spleen + bone crises + crumpled tissue paper cells = Gaucher (glucocerebrosidase).', '{"1": "Sphingomyelinase deficiency (Niemann-Pick) causes hepatosplenomegaly with foamy macrophages, and type A causes neurodegeneration with a cherry-red spot.\n\n**Would be correct if** marrow showed **foamy (lipid-laden) macrophages** and the child had a cherry-red spot.", "2": "Hexosaminidase A deficiency (Tay-Sachs) causes infantile neurodegeneration with no organomegaly.\n\n**Would be correct if** an **infant** had a **cherry-red spot, startle and regression** with no organomegaly.", "3": "Galactocerebrosidase deficiency (Krabbe) causes infantile demyelination with globoid cells.\n\n**Would be correct if** an infant had **irritability, spasticity and optic atrophy** with globoid cells in the brain.", "4": "α-L-Iduronidase deficiency is Hurler syndrome, a mucopolysaccharidosis with coarse face and corneal clouding.\n\n**Would be correct if** a child had **coarse features, corneal clouding and gibbus** with dermatan and heparan sulfate in urine."}'),
  ('BCH-0050', 'Biochemistry', 'Lipid metabolism', 'Lipolysis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'During an overnight fast and under stress, adipose tissue releases free fatty acids and glycerol into the blood. Which enzyme in adipocytes controls this release, and how is it regulated?', '["Lipoprotein lipase: activated by glucagon, inhibited by adrenaline", "Hormone-sensitive lipase: activated by glucagon and adrenaline, inhibited by insulin", "Pancreatic lipase: activated by colipase and bile salts", "Hormone-sensitive lipase: activated by insulin, inhibited by adrenaline", "Glycerol kinase: activated by cortisol"]', 1, 1, '**Hormone-sensitive lipase (HSL)** (with adipose triglyceride lipase) breaks down stored triglyceride in adipocytes. It is switched on by **phosphorylation** via cAMP and PKA.

```flow
Fasting / stress: adrenaline, noradrenaline (β3), glucagon, cortisol, GH
→ cAMP ↑ → PKA → HSL phosphorylated (active)
→ TG → free fatty acids (to liver/muscle, carried by albumin) + glycerol (to liver)

Fed: insulin → phosphodiesterase ↑ → cAMP ↓ → HSL dephosphorylated (inactive)
```

## Two lipases, opposite timing
| Feature | **Hormone-sensitive lipase** | **Lipoprotein lipase** |
|---|---|---|
| Location | **Inside adipocytes** | **Capillary endothelium** |
| Substrate | Stored TG | Chylomicron and VLDL TG |
| Active in | **Fasting** | **Fed** state (adipose) |
| Insulin | **Inhibits** | **Stimulates** |
| Purpose | **Releases** fat | **Stores** dietary fat |

Adipocytes **lack glycerol kinase**, so glycerol goes to the liver for gluconeogenesis.

> HSL: released by stress hormones, shut off by insulin.', '{"0": "Lipoprotein lipase works on circulating lipoproteins and is stimulated by insulin in the fed state, not glucagon.\n\n**Would be correct if** the question asked how **dietary chylomicron fat is taken up** into adipose tissue after a meal.", "2": "Pancreatic lipase digests dietary fat in the gut lumen and has nothing to do with adipose release.\n\n**Would be correct if** the question asked which enzyme **orlistat inhibits** to reduce fat absorption.", "3": "This reverses the regulation: insulin **inhibits** and adrenaline **activates** HSL.\n\n**Would be correct if** the regulation of **lipoprotein lipase** were being described (insulin stimulates it).", "4": "Adipocytes lack glycerol kinase; the liver uses it to turn glycerol into gluconeogenic substrate.\n\n**Would be correct if** the question asked which enzyme lets the **liver** use glycerol for glucose."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('BCH-0051', 'Biochemistry', 'Lipid metabolism', 'Fatty acid synthesis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Fatty acid synthesis takes place in the cytosol, but acetyl-CoA is made from pyruvate inside mitochondria, and the inner mitochondrial membrane is impermeable to acetyl-CoA. In which form are acetyl groups carried out to the cytosol?', '["Citrate", "Acetylcarnitine", "Malonyl-CoA", "Acetoacetate", "Malate"]', 0, 0, 'Acetyl-CoA combines with oxaloacetate to form **citrate**, which leaves via the **citrate transporter**. In the cytosol, **ATP-citrate lyase** splits it back to acetyl-CoA and oxaloacetate.

```flow
Mitochondria: pyruvate → acetyl-CoA + OAA → citrate
→ citrate transporter → cytosol
→ ATP-citrate lyase → acetyl-CoA + OAA
→ acetyl-CoA carboxylase (biotin; + citrate, insulin) → malonyl-CoA
→ fatty acid synthase (NADPH) → palmitate (C16)
OAA → malate → (malic enzyme) → pyruvate + NADPH
```

## Fatty acid synthesis vs β-oxidation
| | **Synthesis** | **β-Oxidation** |
|---|---|---|
| Location | **Cytosol** | **Mitochondria** |
| Carrier | **Citrate** shuttle | **Carnitine** shuttle |
| Rate-limiting | **Acetyl-CoA carboxylase** | **CPT-I** |
| Redox | Uses **NADPH** | Makes NADH, FADH2 |
| Hormone | **Insulin** | Glucagon, adrenaline |
| Product / substrate | Palmitate | Acetyl-CoA |

Citrate also **activates acetyl-CoA carboxylase**, linking excess glucose to fat storage.

> Acetyl-CoA leaves mitochondria as citrate.', '{"1": "Acetylcarnitine can buffer acetyl groups, but the carnitine shuttle mainly carries long-chain fatty acids **into** mitochondria for oxidation.\n\n**Would be correct if** the question asked how **long-chain fatty acids enter** mitochondria (as acylcarnitine).", "2": "Malonyl-CoA is made in the cytosol from acetyl-CoA; it is not a transport form.\n\n**Would be correct if** the question asked for the **first committed intermediate** of fatty acid synthesis.", "3": "Acetoacetate is a ketone body exported from liver mitochondria to the blood during fasting.\n\n**Would be correct if** the question asked how the **fasting liver exports acetyl units** to other tissues.", "4": "Malate carries reducing equivalents (malate-aspartate shuttle) and, in the cytosol, makes NADPH via malic enzyme.\n\n**Would be correct if** the question asked how **NADH reducing equivalents** cross the mitochondrial membrane."}'),
  ('BCH-0052', 'Biochemistry', 'Lipid metabolism', 'Fatty acid synthesis', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Fatty acid synthase needs a reduced coenzyme as its source of electrons. Which pair of cytosolic reactions supplies most of this coenzyme in the liver?', '["Glyceraldehyde-3-phosphate dehydrogenase and lactate dehydrogenase", "Isocitrate dehydrogenase and malate dehydrogenase in mitochondria", "Pyruvate dehydrogenase and α-ketoglutarate dehydrogenase", "Glucose-6-phosphate dehydrogenase (HMP shunt) and malic enzyme", "Succinate dehydrogenase and acyl-CoA dehydrogenase"]', 3, 3, 'Fatty acid synthesis (and cholesterol and steroid synthesis) uses **NADPH**, not NADH. Each round of chain lengthening needs 2 NADPH; palmitate needs **14 NADPH**.

## NADPH sources and uses
| Source | Reaction |
|---|---|
| **HMP shunt** (main) | **G6PD**, 6-phosphogluconate dehydrogenase |
| **Malic enzyme** | Malate → pyruvate + NADPH |
| Cytosolic isocitrate dehydrogenase | Minor |

| NADPH is used for | Example |
|---|---|
| **Reductive biosynthesis** | Fatty acids, cholesterol, steroids |
| **Antioxidant defence** | Glutathione reductase (RBC) |
| **Respiratory burst** | NADPH oxidase (neutrophils) |
| Drug metabolism | Cytochrome P450 |
| Nitric oxide synthesis | NOS |

Tissues with active lipogenesis or steroidogenesis (**liver, adipose, lactating breast, adrenal cortex, gonads**) have a very active HMP shunt.

> Fatty acid synthesis runs on NADPH from the HMP shunt and malic enzyme.', '{"0": "These glycolytic reactions make and use **NADH**, not NADPH.\n\n**Would be correct if** the question asked how **anaerobic glycolysis regenerates NAD+** (LDH using the NADH from G3P dehydrogenase).", "1": "These mitochondrial TCA enzymes make NADH for the electron transport chain.\n\n**Would be correct if** the question asked which TCA enzymes produce **NADH** for oxidative phosphorylation.", "2": "PDH and α-KG dehydrogenase make NADH in mitochondria.\n\n**Would be correct if** the question asked which enzymes need **thiamine pyrophosphate** and lipoic acid.", "4": "These enzymes make FADH2, which feeds complex II and the electron transfer flavoprotein.\n\n**Would be correct if** the question asked which enzymes produce **FADH2**."}'),
  ('BCH-0053', 'Biochemistry', 'Lipid metabolism', 'Peroxisomal disorders', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 7-year-old boy who was doing well at school has declining performance, behavioural change, worsening vision and a spastic gait. He is also hyperpigmented with low cortisol. MRI shows symmetrical white matter loss in the parieto-occipital regions. Plasma very-long-chain fatty acids (C26) are raised. What is the defect?', '["Defective α-oxidation of phytanic acid", "Deficiency of arylsulfatase A", "Defective mitochondrial medium-chain β-oxidation", "Deficiency of hexosaminidase A", "Defective peroxisomal transport of very-long-chain fatty acids (ABCD1 gene)"]', 0, 4, '**X-linked adrenoleukodystrophy (X-ALD)**: mutation in **ABCD1**, a peroxisomal membrane transporter. **Very-long-chain fatty acids (VLCFA, > C22)** cannot enter peroxisomes for β-oxidation, so they accumulate in **white matter, adrenal cortex and testis**.

## Where fatty acids are oxidised
| Fatty acid | Site | Disorder |
|---|---|---|
| Short, medium, long chain | **Mitochondria** (β-oxidation) | MCAD, CPT deficiencies |
| **Very long chain (> C22)** | **Peroxisomes** (β-oxidation) | **X-ALD**, Zellweger |
| **Branched (phytanic acid)** | **Peroxisomes** (**α-oxidation**) | **Refsum disease** |

## X-ALD
| Feature | Cause |
|---|---|
| Cognitive decline, vision and gait loss | Inflammatory demyelination |
| **Adrenal insufficiency** (bronze skin, low cortisol) | VLCFA in adrenal cortex |
| Inheritance | **X-linked** (boys) |
| Treatment | **Haematopoietic stem cell transplant** early; steroid replacement |

> Boy + adrenal failure + white matter loss + VLCFA ↑ = X-linked adrenoleukodystrophy.', '{"0": "Defective α-oxidation causes Refsum disease: phytanic acid builds up with retinitis pigmentosa, neuropathy and ichthyosis, not adrenal failure.\n\n**Would be correct if** an adult had **night blindness, ichthyosis and peripheral neuropathy** with raised phytanic acid.", "1": "Arylsulfatase A deficiency (metachromatic leukodystrophy) also demyelinates, but VLCFA and adrenal function are normal.\n\n**Would be correct if** a child had leukodystrophy with **peripheral neuropathy and sulfatides in the urine**.", "2": "MCAD deficiency causes fasting hypoketotic hypoglycaemia, not leukodystrophy.\n\n**Would be correct if** a toddler had **fasting hypoglycaemia without ketones** and raised C8 acylcarnitine.", "3": "Hexosaminidase A deficiency (Tay-Sachs) causes infantile regression with a cherry-red spot.\n\n**Would be correct if** an **infant** had regression, startle and a **cherry-red spot**."}'),
  ('BCH-0054', 'Biochemistry', 'Lipid metabolism', 'Peroxisomal disorders', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 30-year-old man has night blindness, dry scaly skin, a peripheral neuropathy and an unsteady gait. He also has shortened fourth toes. His symptoms improve when he avoids dairy products, beef and fish. Plasma phytanic acid is raised. Which process is defective?', '["Peroxisomal β-oxidation of very-long-chain fatty acids", "Peroxisomal α-oxidation of branched-chain fatty acids", "Mitochondrial β-oxidation of long-chain fatty acids", "ω-Oxidation of fatty acids in the endoplasmic reticulum", "Lysosomal breakdown of sphingomyelin"]', 1, 1, '**Refsum disease** (autosomal recessive): deficiency of **phytanoyl-CoA hydroxylase**. **Phytanic acid**, a branched-chain fatty acid from chlorophyll in **dairy, ruminant meat and fish**, has a methyl group at the β-carbon that blocks β-oxidation. It must first lose one carbon by **α-oxidation** in peroxisomes.

```flow
Dietary phytol (dairy, beef, fish) → phytanic acid
→ α-oxidation in peroxisome (phytanoyl-CoA hydroxylase)
→ pristanic acid → then β-oxidation
Enzyme absent → phytanic acid accumulates in nerves, retina, skin
```

## Refsum disease
| Feature | |
|---|---|
| **Retinitis pigmentosa** | Night blindness |
| **Peripheral neuropathy**, cerebellar ataxia | |
| **Ichthyosis** | |
| Cardiac arrhythmia, deafness, anosmia | |
| **Short 4th metatarsals** | |
| Treatment | **Diet low in phytanic acid**, plasmapheresis |

> Refsum: phytanic acid, peroxisomal α-oxidation, treat with diet.', '{"0": "Defective VLCFA β-oxidation in peroxisomes causes adrenoleukodystrophy and Zellweger syndrome.\n\n**Would be correct if** a boy had **adrenal insufficiency with white matter loss** and raised C26 fatty acids.", "2": "Defects of mitochondrial long-chain β-oxidation cause hypoketotic hypoglycaemia, cardiomyopathy or myoglobinuria.\n\n**Would be correct if** the patient had **exercise-induced myoglobinuria** or **cardiomyopathy with fasting hypoglycaemia**.", "3": "ω-Oxidation is a minor pathway that increases when β-oxidation fails, producing dicarboxylic acids.\n\n**Would be correct if** the question asked why **dicarboxylic acids** appear in urine in MCAD deficiency.", "4": "Lysosomal sphingomyelinase deficiency is Niemann-Pick disease, with hepatosplenomegaly and foam cells.\n\n**Would be correct if** a child had **hepatosplenomegaly, foam cells and a cherry-red spot**."}'),
  ('BCH-0055', 'Biochemistry', 'Lipid metabolism', 'Lipoproteins', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'HDL removes excess cholesterol from peripheral tissues and carries it back to the liver. Within HDL, free cholesterol is esterified so that it moves into the particle core. Which enzyme does this, and which apolipoprotein activates it?', '["Acyl-CoA:cholesterol acyltransferase, activated by apoB-100", "Lipoprotein lipase, activated by apoC-II", "Cholesteryl ester transfer protein, activated by apoE", "Hepatic lipase, activated by apoB-48", "Lecithin-cholesterol acyltransferase, activated by apoA-I"]', 0, 4, '**Reverse cholesterol transport** is HDL''s anti-atherogenic role. **LCAT** (made by the liver, circulating with HDL) transfers a fatty acid from lecithin to cholesterol, forming **cholesteryl ester**. **ApoA-I** is its activator.

```flow
Peripheral cells → ABCA1 → free cholesterol to nascent HDL (apoA-I)
→ LCAT (activated by apoA-I) → cholesteryl ester into HDL core → mature HDL
→ to liver via SR-B1 → bile
or CETP swaps cholesteryl ester to VLDL/LDL in exchange for TG
```

## Apolipoproteins
| Apo | Function |
|---|---|
| **A-I** | **Activates LCAT**, main HDL protein |
| **B-48** | Chylomicron assembly and secretion (gut) |
| **B-100** | VLDL/LDL structure; **binds LDL receptor** |
| **C-II** | **Activates lipoprotein lipase** |
| **E** | **Remnant uptake** by liver (chylomicron remnants, IDL) |

**Tangier disease** (ABCA1 defect): very low HDL, **orange tonsils**, neuropathy.

> LCAT + apoA-I make HDL''s cholesteryl ester.', '{"0": "ACAT esterifies cholesterol **inside cells** for storage; it is not on HDL and not activated by apoB-100.\n\n**Would be correct if** the question asked how cholesterol is **stored inside cells** as cholesteryl ester droplets.", "1": "LPL, activated by apoC-II, hydrolyses triglyceride in chylomicrons and VLDL.\n\n**Would be correct if** the question asked how **triglycerides in chylomicrons** are cleared.", "2": "CETP transfers cholesteryl ester from HDL to VLDL and LDL; it does not make the ester, and apoE is not its activator.\n\n**Would be correct if** the question asked how cholesteryl ester **moves from HDL to apoB lipoproteins**.", "3": "Hepatic lipase hydrolyses TG and phospholipid in IDL and HDL; apoB-48 is the chylomicron structural protein.\n\n**Would be correct if** the question asked how **IDL is converted to LDL** in the liver."}'),
  ('BCH-0056', 'Biochemistry', 'Lipid metabolism', 'Lipoprotein disorders', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 45-year-old man has yellow deposits in the creases of his palms and tuberous xanthomas on his elbows. Both cholesterol and triglycerides are raised to similar levels, and electrophoresis shows a broad β band. Genotyping shows homozygosity for one apolipoprotein variant. Which lipoprotein particles accumulate?', '["LDL, because the LDL receptor is defective", "Chylomicrons, because lipoprotein lipase is absent", "HDL, because CETP is absent", "Lp(a), because of a large apo(a) isoform", "Chylomicron remnants and IDL, because apoE2 binds poorly to hepatic receptors"]', 0, 4, '**Familial dysbetalipoproteinaemia (type III)**: homozygous **apoE2/E2**. ApoE2 binds poorly to the **LDL receptor and LDL receptor-related protein (LRP)**, so **chylomicron remnants and IDL** (β-VLDL) are not cleared. Usually needs a second hit (obesity, diabetes, hypothyroidism).

## ApoE isoforms
| Isoform | Effect |
|---|---|
| **E2** | Poor receptor binding → **type III hyperlipoproteinaemia** |
| E3 | Commonest, normal |
| **E4** | Raised LDL; **↑ risk of late-onset Alzheimer disease** |

## Type III clues
| Feature | |
|---|---|
| Cholesterol ≈ TG (both raised) | Remnants carry both |
| **Palmar crease (striate) xanthomas** | **Pathognomonic** |
| Tuberous / tuberoeruptive xanthomas | Elbows, knees |
| **Broad β band** on electrophoresis | |
| Premature coronary and peripheral vascular disease | |

Responds well to diet, statins and fibrates.

> Palmar xanthomas + cholesterol ≈ TG = apoE2/E2 (remnants accumulate).', '{"0": "LDL receptor defects raise LDL alone with tendon xanthomas; triglycerides are normal.\n\n**Would be correct if** he had **Achilles tendon xanthomas** with isolated high LDL (familial hypercholesterolaemia).", "1": "LPL deficiency causes massive chylomicronaemia and pancreatitis in childhood with eruptive xanthomas.\n\n**Would be correct if** a child had **TG > 30 mmol/L, pancreatitis and eruptive xanthomas**.", "2": "CETP deficiency raises HDL and causes no xanthomas.\n\n**Would be correct if** a healthy person had **very high HDL** on screening.", "3": "Raised Lp(a) is an independent coronary risk factor but does not cause palmar xanthomas or raise TG.\n\n**Would be correct if** a young patient had **premature coronary disease with otherwise normal lipids** and high Lp(a)."}'),
  ('BCH-0057', 'Biochemistry', 'Lipid metabolism', 'Sphingolipidoses', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'A 14-year-old boy has burning pain in his hands and feet, worse with exercise and fever, and reduced sweating. He has clusters of dark red papules around his umbilicus and groin. Urine shows protein. His maternal uncle died of kidney failure at 40. Which substance accumulates?', '["Globotriaosylceramide (ceramide trihexoside)", "GM2 ganglioside", "Glucocerebroside", "Sulfatide", "Sphingomyelin"]', 0, 0, '**Fabry disease** is **X-linked recessive** (hence the affected maternal uncle). Deficiency of **α-galactosidase A** lets **globotriaosylceramide (Gb3, ceramide trihexoside)** accumulate in vascular endothelium, nerves, kidney and heart.

## Fabry disease
| System | Feature |
|---|---|
| Nerves | **Painful small-fibre neuropathy** (acroparaesthesia), **hypohidrosis** |
| Skin | **Angiokeratomas** (bathing-trunk area) |
| Eye | **Corneal verticillata** (whorled opacities) |
| Kidney | **Proteinuria → renal failure** |
| Heart | LVH, arrhythmia, early MI |
| Brain | Early stroke |

**Treatment**: enzyme replacement (agalsidase), migalastat for amenable mutations.

## X-linked lysosomal storage diseases
Only two: **Fabry** and **Hunter** (MPS II). The rest are autosomal recessive.

> Burning limbs + angiokeratomas + proteinuria in a boy = Fabry (Gb3 accumulates).', '{"1": "GM2 ganglioside accumulates in Tay-Sachs disease, an infantile neurodegeneration.\n\n**Would be correct if** an **infant** had regression with a **cherry-red spot** and no organomegaly.", "2": "Glucocerebroside accumulates in Gaucher disease, with hepatosplenomegaly and bone crises.\n\n**Would be correct if** the boy had **massive splenomegaly and bone pain** with crumpled tissue paper cells.", "3": "Sulfatides accumulate in metachromatic leukodystrophy, a demyelinating disease.\n\n**Would be correct if** a child had **progressive ataxia and loss of motor skills** with low arylsulfatase A.", "4": "Sphingomyelin accumulates in Niemann-Pick disease with hepatosplenomegaly and foam cells.\n\n**Would be correct if** a child had **hepatosplenomegaly, foam cells and a cherry-red spot**."}'),
  ('BCH-0058', 'Biochemistry', 'Lipid metabolism', 'Eicosanoids', 'moderate', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'Glucocorticoids reduce the formation of both prostaglandins and leukotrienes in inflamed tissue, whereas aspirin reduces only prostaglandins. At which step do glucocorticoids act?', '["Conversion of arachidonic acid to prostaglandin H2 by cyclo-oxygenase", "Conversion of arachidonic acid to leukotriene A4 by 5-lipoxygenase", "Release of arachidonic acid from membrane phospholipids by phospholipase A2", "Binding of leukotriene D4 to its receptor", "Conversion of PGH2 to thromboxane A2"]', 2, 2, 'Glucocorticoids induce **annexin-1 (lipocortin)**, which inhibits **phospholipase A2**. Less arachidonic acid is freed, so **both** branches of eicosanoid synthesis fall.

```flow
Membrane phospholipid
→ phospholipase A2 (blocked by glucocorticoids via lipocortin)
→ arachidonic acid
→ COX-1/COX-2 (blocked by aspirin, NSAIDs) → PGH2 → prostaglandins, prostacyclin, thromboxane
→ 5-lipoxygenase (blocked by zileuton) → LTA4 → LTB4, LTC4/D4/E4
```

## Eicosanoid actions
| Mediator | Main actions |
|---|---|
| **PGE2** | Fever, pain, vasodilation, gastric protection |
| **PGI2** (endothelium) | Vasodilation, **inhibits** platelets |
| **TXA2** (platelets) | Vasoconstriction, **platelet aggregation** |
| **LTB4** | **Neutrophil chemotaxis** |
| **LTC4, D4, E4** | **Bronchoconstriction**, vascular permeability (asthma) |

**Aspirin-exacerbated respiratory disease**: blocking COX shunts arachidonic acid into leukotrienes, triggering asthma.

> Steroids block PLA2 (upstream: both PGs and LTs fall). NSAIDs block COX (PGs only).', '{"0": "Blocking COX lowers prostaglandins and thromboxane only; this is how aspirin and NSAIDs act.\n\n**Would be correct if** the question asked where **aspirin** acts.", "1": "Blocking 5-lipoxygenase lowers leukotrienes only; this is how zileuton acts.\n\n**Would be correct if** the question asked where **zileuton** acts in asthma.", "3": "Blocking the LTD4 receptor stops leukotriene effects without changing their synthesis.\n\n**Would be correct if** the drug were **montelukast**.", "4": "Thromboxane synthase acts downstream of COX in platelets and does not affect leukotrienes.\n\n**Would be correct if** the question asked how **low-dose aspirin** reduces platelet aggregation (thromboxane A2 ↓)."}'),
  ('BCH-0059', 'Biochemistry', 'Lipid metabolism', 'Ketone bodies', 'hard', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'During prolonged starvation the liver produces large amounts of ketone bodies, which the brain, heart and skeletal muscle oxidise. The liver itself cannot use ketone bodies as fuel. Why?', '["The liver lacks succinyl-CoA:acetoacetate CoA transferase (thiophorase)", "The liver lacks HMG-CoA synthase", "The liver lacks mitochondria capable of β-oxidation", "Ketone bodies cannot cross hepatocyte membranes", "The liver lacks β-hydroxybutyrate dehydrogenase"]', 0, 0, 'To use acetoacetate, a tissue must reactivate it to **acetoacetyl-CoA** using **succinyl-CoA:3-ketoacid CoA transferase (thiophorase)**. The liver **does not express this enzyme**, so ketone bodies made there are exported, not burned.

```flow
Liver (makes, cannot use): acetyl-CoA → HMG-CoA → acetoacetate → β-OHB
→ blood
Extrahepatic tissue (uses): β-OHB → acetoacetate
→ thiophorase (succinyl-CoA donates CoA) → acetoacetyl-CoA
→ thiolase → 2 acetyl-CoA → TCA cycle
```

## Who makes and who uses ketones
| Tissue | Makes | Uses |
|---|---|---|
| **Liver** | **Yes** (HMG-CoA synthase) | **No** (no thiophorase) |
| Brain | No | **Yes**, especially in prolonged fasting |
| Heart, kidney cortex, muscle | No | Yes |
| **Red blood cells** | No | **No** (no mitochondria) |

> Liver makes ketones but lacks thiophorase, so it cannot burn them.', '{"1": "Mitochondrial HMG-CoA synthase is the rate-limiting enzyme of ketogenesis, so the liver clearly has it.\n\n**Would be correct if** the question asked which tissue-specific enzyme lets the **liver make** ketone bodies.", "2": "Liver mitochondria actively perform β-oxidation; that is the source of acetyl-CoA for ketogenesis.\n\n**Would be correct if** the question were about **red blood cells**, which have no mitochondria at all.", "3": "Ketone bodies move freely through monocarboxylate transporters, which is how the liver exports them.\n\n**Would be correct if** the question asked why ketones need **monocarboxylate transporters** to enter the brain.", "4": "The liver has β-hydroxybutyrate dehydrogenase; it uses it to make β-OHB from acetoacetate.\n\n**Would be correct if** the question asked which enzyme converts acetoacetate to **β-OHB** when NADH is high, as in DKA."}'),
  ('BCH-0060', 'Biochemistry', 'Lipid metabolism', 'Essential fatty acids', 'easy', 'BRS Biochemistry, Molecular Biology, and Genetics; Lippincott Illustrated Reviews Biochemistry; Harper''s Illustrated Biochemistry', 'An infant on long-term fat-free parenteral nutrition develops a scaly dermatitis, hair loss, poor wound healing and thrombocytopenia. Which pair of dietary fatty acids cannot be synthesised by humans and must be supplied?', '["Palmitic acid and stearic acid", "Oleic acid and palmitoleic acid", "Linoleic acid and α-linolenic acid", "Arachidonic acid and butyric acid", "Eicosapentaenoic acid and lauric acid"]', 2, 2, 'Humans cannot add double bonds **beyond carbon 9** (we lack Δ12 and Δ15 desaturases). So the ω-6 fatty acid **linoleic acid** and the ω-3 fatty acid **α-linolenic acid** are **essential**.

```flow
Linoleic acid (ω-6, C18:2) → γ-linolenic → ARACHIDONIC ACID → prostaglandins, thromboxanes, leukotrienes
α-Linolenic acid (ω-3, C18:3) → EPA → DHA (retina, brain)
```

## Fatty acid types
| Fatty acid | Class | Essential? |
|---|---|---|
| **Linoleic** (C18:2, ω-6) | PUFA | **Yes** |
| **α-Linolenic** (C18:3, ω-3) | PUFA | **Yes** |
| Arachidonic (C20:4, ω-6) | PUFA | **Conditionally** (made from linoleic) |
| Oleic (C18:1, ω-9) | MUFA | No |
| Palmitic (C16:0), stearic (C18:0) | Saturated | No |

**Deficiency**: scaly dermatitis, alopecia, poor wound healing, thrombocytopenia, poor growth; triene:tetraene ratio > 0.4.

> Essential fatty acids: linoleic (ω-6) and α-linolenic (ω-3).', '{"0": "Palmitic and stearic acids are saturated and made by fatty acid synthase.\n\n**Would be correct if** the question asked for the **main product of fatty acid synthase** (palmitate) and its elongation product.", "1": "Oleic and palmitoleic acids are monounsaturated; humans make them with the Δ9 desaturase.\n\n**Would be correct if** the question asked which fatty acids humans make using **Δ9 desaturase**.", "3": "Arachidonic acid can be made from linoleic acid, and butyric acid is a short-chain fatty acid from colonic bacteria.\n\n**Would be correct if** linoleic acid were deficient, making **arachidonic acid** conditionally essential, or the question asked about the **colonocyte fuel** (butyrate).", "4": "EPA is made from α-linolenic acid, and lauric acid is a saturated medium-chain fat made by humans.\n\n**Would be correct if** the question asked for the **ω-3 fatty acid in fish oil** (EPA) that lowers triglycerides."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Biochemistry', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'BCH-0041' AND 'BCH-0060';

INSERT INTO question_counters (prefix, n) VALUES ('BCH', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
