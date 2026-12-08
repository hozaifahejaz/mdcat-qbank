-- PGET Paper I and FCPS Part 1: Pathology, Systemic pathology, 20 questions (PAT-0141 to PAT-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0141', 'Pathology', 'Systemic pathology', 'Barrett oesophagus', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man with long-standing heartburn has salmon-coloured mucosa extending up from the gastro-oesophageal junction. Biopsy shows columnar epithelium with goblet cells. Which cancer is he at risk of?', '["Squamous cell carcinoma of the upper oesophagus", "Adenocarcinoma of the lower oesophagus", "Gastrointestinal stromal tumour", "Gastric MALT lymphoma", "Leiomyoma"]', 1, 1, '**Barrett oesophagus**: chronic **acid reflux** causes **metaplasia** of the lower oesophageal **squamous** epithelium to **intestinal-type columnar** epithelium with **goblet cells**. It can progress through **dysplasia** to **adenocarcinoma** (risk ~0.5% per year), so patients have surveillance endoscopy.

## Oesophageal cancers
| | **Adenocarcinoma** | **Squamous cell carcinoma** |
|---|---|---|
| Site | **Lower third** | **Upper and middle** thirds |
| Risk factors | **GERD, Barrett**, obesity, smoking | **Smoking, alcohol**, hot drinks, **nitrosamines**, achalasia, Plummer-Vinson, caustic injury, HPV |
| Where common | Western countries | **Worldwide**, Asia, Iran, China |

> Barrett (metaplasia with goblet cells) → adenocarcinoma of lower oesophagus.', '{"0": "SCC affects the upper and middle oesophagus, linked to smoking and alcohol.\n\n**Would be correct if** a smoker-drinker had dysphagia from a **mid-oesophageal** keratinising tumour.", "2": "GIST arises from interstitial cells of Cajal, usually in the stomach.\n\n**Would be correct if** a **CD117 (KIT)**-positive spindle cell tumour were found in the stomach wall.", "3": "MALT lymphoma is linked to *H. pylori* in the stomach.\n\n**Would be correct if** the patient had ***H. pylori*** gastritis with a lymphoid gastric mass.", "4": "Leiomyoma is a benign smooth muscle tumour unrelated to Barrett.\n\n**Would be correct if** endoscopy showed a **smooth submucosal** bulge with normal overlying mucosa."}'),
  ('PAT-0142', 'Pathology', 'Systemic pathology', 'Gastritis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Which feature distinguishes autoimmune gastritis from Helicobacter pylori gastritis?', '["Autoimmune gastritis affects the antrum and causes duodenal ulcers", "Autoimmune gastritis raises acid secretion", "Autoimmune gastritis affects the body and fundus, with anti-parietal cell antibodies and B12 deficiency", "H. pylori gastritis causes pernicious anaemia", "H. pylori gastritis spares the antrum"]', 2, 2, '## Chronic gastritis
| | **Autoimmune (type A)** | ***H. pylori* (type B)** |
|---|---|---|
| Site | **Body and fundus** (parietal cells) | **Antrum** (most common), can spread |
| Mechanism | T cells and **antibodies vs parietal cells and intrinsic factor** | Bacterial urease, inflammation |
| Acid | **↓ (achlorhydria)**, **gastrin ↑** (G cell hyperplasia) | Usually ↑ in antral disease |
| Results | **Pernicious anaemia**, gastric adenocarcinoma, **carcinoid** (ECL hyperplasia) | **Peptic ulcer** (duodenal 90%), **adenocarcinoma**, **MALT lymphoma** |

*H. pylori* is the **most common** cause of chronic gastritis.

Mnemonic: **A** for **A**utoimmune, **A**ntibodies, **A**naemia (pernicious); **B** for **B**acteria (*H. pylori*).

> Body + autoantibodies + B12 deficiency = autoimmune gastritis.', '{"0": "Antral disease with duodenal ulcers is ***H. pylori*** gastritis.\n\n**Would be correct if** the statement were about ***H. pylori***, not autoimmune gastritis.", "1": "Autoimmune gastritis **lowers** acid (parietal cells destroyed).\n\n**Would be correct if** the statement were about ***H. pylori*** antral gastritis or Zollinger-Ellison syndrome.", "3": "*H. pylori* does not cause pernicious anaemia; autoimmune gastritis does.\n\n**Would be correct if** the statement were about **autoimmune** gastritis.", "4": "*H. pylori* typically involves the antrum first.\n\n**Would be correct if** the statement described **autoimmune** gastritis, which spares the antrum."}'),
  ('PAT-0143', 'Pathology', 'Systemic pathology', 'Gastric carcinoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 50-year-old woman has a thick, rigid stomach wall like a leather bottle. Biopsy shows scattered cells with mucin pushing the nucleus to one side, infiltrating diffusely. She also has bilateral ovarian masses. What is the gastric tumour type?', '["Intestinal-type adenocarcinoma", "MALT lymphoma", "Gastrointestinal stromal tumour", "Carcinoid tumour", "Diffuse-type adenocarcinoma with signet ring cells (linitis plastica)"]', 0, 4, '## Gastric adenocarcinoma (Lauren classification)
| | **Intestinal** | **Diffuse** |
|---|---|---|
| Look | Glands, often a mass or ulcer, **lesser curvature** antrum | **Signet ring cells**, single infiltrating cells |
| Risk | ***H. pylori***, **nitrosamines** (smoked, salted foods), atrophic gastritis, intestinal metaplasia, blood group A | Not linked to *H. pylori*; **E-cadherin (CDH1)** loss |
| Gross | Polypoid or ulcer | **Linitis plastica** (leather bottle stomach) |

## Spread signs
| Sign | Meaning |
|---|---|
| **Virchow node** | Left supraclavicular node |
| **Sister Mary Joseph nodule** | Periumbilical |
| **Krukenberg tumour** | Bilateral **ovarian** metastases with signet ring cells |
| Blumer shelf | Pouch of Douglas deposits |
| Acanthosis nigricans | Paraneoplastic |

> Leather bottle + signet ring cells + ovarian deposits = diffuse gastric carcinoma.', '{"0": "Intestinal-type tumours form glands and masses.\n\n**Would be correct if** biopsy showed an **ulcerated gland-forming** tumour on the lesser curvature in *H. pylori* gastritis.", "1": "MALT lymphoma is a lymphoid tumour without signet ring cells.\n\n**Would be correct if** the biopsy showed **lymphoepithelial lesions** in *H. pylori* gastritis.", "2": "GIST is a spindle cell tumour, not signet ring carcinoma.\n\n**Would be correct if** a **KIT-positive** submucosal spindle cell tumour were found.", "3": "Carcinoid is a neuroendocrine tumour with nests of uniform cells.\n\n**Would be correct if** a **chromogranin-positive** gastric polyp arose with autoimmune gastritis."}'),
  ('PAT-0144', 'Pathology', 'Systemic pathology', 'Coeliac disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A young woman has diarrhoea, iron deficiency anaemia and an itchy blistering rash on her elbows. Duodenal biopsy shows villous atrophy, crypt hyperplasia and many intraepithelial lymphocytes. Which mechanism causes the damage?', '["Lack of lactase enzyme", "Infection by Tropheryma whipplei", "Gliadin modified by tissue transglutaminase is presented by HLA-DQ2/DQ8 to T cells", "IgE-mediated allergy to wheat", "Bacterial overgrowth"]', 2, 2, '**Coeliac disease**: immune reaction to **gluten** (gliadin) in genetically susceptible people (**HLA-DQ2, DQ8**). **Tissue transglutaminase (tTG)** deamidates gliadin, which binds DQ2/DQ8 strongly → **CD4 T cells** release IFN-γ; intraepithelial **CD8** lymphocytes kill enterocytes.

Damage is mainly in the **distal duodenum and proximal jejunum** → **iron, folate, calcium** malabsorption.

## Features
| Finding | |
|---|---|
| Biopsy | **Villous atrophy**, **crypt hyperplasia**, ↑ **intraepithelial lymphocytes** |
| Antibodies | **IgA anti-tTG**, anti-endomysial; check total **IgA** (IgA deficiency is more common in coeliacs) |
| Skin | **Dermatitis herpetiformis** (IgA in dermal papillae) |
| Risk | **Enteropathy-associated T cell lymphoma**, small bowel adenocarcinoma |
| Associations | Type 1 diabetes, thyroiditis, Down syndrome |

> Gluten + DQ2/DQ8 + tTG → T cells → villous atrophy.', '{"0": "Lactase deficiency causes bloating after milk with normal villi.\n\n**Would be correct if** symptoms followed **dairy** and biopsy was normal.", "1": "Whipple disease shows **PAS-positive macrophages** in the lamina propria.\n\n**Would be correct if** a middle-aged man had arthritis, diarrhoea and **foamy PAS-positive macrophages**.", "3": "Wheat allergy is IgE-mediated and causes immediate reactions, not villous atrophy.\n\n**Would be correct if** the patient had **urticaria and wheeze** minutes after eating wheat.", "4": "Bacterial overgrowth can blunt villi but is not linked to dermatitis herpetiformis.\n\n**Would be correct if** the patient had **blind loop** surgery and a positive hydrogen breath test."}'),
  ('PAT-0145', 'Pathology', 'Systemic pathology', 'Inflammatory bowel disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'Which finding favours Crohn disease over ulcerative colitis?', '["Continuous inflammation starting at the rectum", "Transmural inflammation with non-caseating granulomas, skip lesions and fistulas", "Crypt abscesses limited to the mucosa", "Pseudopolyps with lead-pipe colon", "Strong association with primary sclerosing cholangitis"]', 1, 1, '## Crohn disease versus ulcerative colitis
| | **Crohn** | **Ulcerative colitis** |
|---|---|---|
| Site | **Mouth to anus**, mostly **terminal ileum** | **Rectum**, extends **continuously** proximally |
| Distribution | **Skip lesions** | Continuous |
| Depth | **Transmural** | **Mucosa and submucosa** |
| **Granulomas** | **Yes** (non-caseating) | No |
| Gross | **Cobblestone**, **creeping fat**, **string sign** (stricture) | **Pseudopolyps**, **lead-pipe** colon (loss of haustra) |
| Complications | **Fistulas**, strictures, abscess, **B12 and bile acid** malabsorption, gallstones, oxalate stones | **Toxic megacolon**, **colorectal cancer** (higher), PSC |
| Smoking | **Worsens** | **Protective** |
| Antibody | ASCA | **p-ANCA** |
| Immune | Th1, Th17 | Th2 |

> Granulomas, transmural, skip lesions, fistulas = Crohn.', '{"0": "Continuous inflammation from the rectum is typical of **UC**.\n\n**Would be correct if** the question asked which finding favours **ulcerative colitis**.", "2": "Crypt abscesses confined to the mucosa are typical of **UC**.\n\n**Would be correct if** the question asked about the classic **UC** histology.", "3": "Pseudopolyps and lead-pipe colon are UC features.\n\n**Would be correct if** the barium enema showed **loss of haustra** in a patient with bloody diarrhoea.", "4": "PSC is much more strongly linked to **UC**.\n\n**Would be correct if** the question asked which IBD is associated with **p-ANCA and PSC**."}'),
  ('PAT-0146', 'Pathology', 'Systemic pathology', 'Viral hepatitis serology', 'hard', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A patient''s hepatitis B results are: HBsAg negative, anti-HBs negative, anti-HBc IgM positive. How is this interpreted?', '["Immunity after vaccination", "Chronic carrier with low infectivity", "Past infection with natural immunity", "Acute infection in the window period", "Never exposed"]', 3, 3, 'In the **window period**, HBsAg has disappeared but anti-HBs has not yet appeared. **IgM anti-HBc** is the only marker of **recent infection**.

## HBV serology
| Marker | Meaning |
|---|---|
| **HBsAg** | Current infection (acute or chronic); > 6 months = chronic |
| **Anti-HBs** | **Immunity** (vaccine or recovery) |
| **HBeAg** | **High infectivity**, active replication |
| **Anti-HBe** | Lower infectivity |
| **IgM anti-HBc** | **Acute** infection (including window) |
| **IgG anti-HBc** | Past or chronic infection |

## Patterns
| Pattern | HBsAg | Anti-HBs | Anti-HBc |
|---|---|---|---|
| **Vaccinated** | − | **+** | **−** |
| **Recovered** | − | + | + (IgG) |
| **Acute** | + | − | **IgM** |
| **Window** | **−** | **−** | **IgM +** |
| **Chronic** | **+** | − | IgG |

Anti-HBc appears only after infection because the **vaccine contains only HBsAg**.

> Only IgM anti-HBc positive = window period of acute HBV.', '{"0": "Vaccination gives **anti-HBs alone**, with no anti-HBc.\n\n**Would be correct if** results were **anti-HBs positive, anti-HBc negative**.", "1": "A chronic carrier is **HBsAg positive** for more than 6 months.\n\n**Would be correct if** **HBsAg** were positive with IgG anti-HBc and anti-HBe.", "2": "Past infection gives **anti-HBs plus IgG anti-HBc**.\n\n**Would be correct if** **anti-HBs** and IgG anti-HBc were both positive.", "4": "Any anti-HBc means exposure to the virus.\n\n**Would be correct if** **all** markers were negative."}'),
  ('PAT-0147', 'Pathology', 'Systemic pathology', 'Alcoholic liver disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A heavy drinker has fever, tender hepatomegaly and jaundice. AST is twice ALT. Liver biopsy shows swollen hepatocytes with eosinophilic tangled cytoplasmic inclusions and neutrophils around them. What are the inclusions?', '["Councilman bodies of apoptotic hepatocytes", "Ground-glass hepatocytes with HBsAg", "Mallory-Denk bodies made of damaged keratin intermediate filaments", "PAS-positive α1-antitrypsin globules", "Copper granules"]', 2, 2, '**Alcoholic hepatitis**: hepatocyte **ballooning**, **Mallory-Denk bodies** (aggregates of **keratin 8 and 18** with ubiquitin), **neutrophilic** infiltrate, and **pericellular (chicken wire) fibrosis** around central veins. AST:ALT **> 2:1** (alcohol damages mitochondria, where AST lives, and causes B6 deficiency lowering ALT).

## Spectrum of alcoholic liver disease
```flow
Steatosis (reversible, days of drinking) → alcoholic hepatitis (Mallory-Denk, neutrophils) → cirrhosis (micronodular, < 3 mm)
```

Mallory-Denk bodies also occur in **NASH**, Wilson disease, PBC, HCC.

## Inclusions in liver
| Inclusion | Disease |
|---|---|
| **Mallory-Denk** | Alcohol, NASH |
| **Councilman (acidophil) bodies** | **Viral hepatitis** (apoptosis) |
| **Ground glass** | **Hepatitis B** (HBsAg) |
| **PAS+ globules** | **α1-antitrypsin** |

> Alcoholic hepatitis: Mallory-Denk bodies + neutrophils + AST:ALT > 2.', '{"0": "Councilman bodies are apoptotic hepatocytes in **viral hepatitis**.\n\n**Would be correct if** the patient had **acute viral hepatitis** with ALT higher than AST.", "1": "Ground-glass hepatocytes contain HBsAg in **chronic hepatitis B**.\n\n**Would be correct if** the patient were **HBsAg positive** with chronic infection.", "3": "PAS-positive globules are retained α1-antitrypsin.\n\n**Would be correct if** a young patient had **emphysema and cirrhosis**.", "4": "Copper granules are seen in **Wilson disease** and chronic cholestasis.\n\n**Would be correct if** a young patient had **Kayser-Fleischer rings** and low ceruloplasmin."}'),
  ('PAT-0148', 'Pathology', 'Systemic pathology', 'Hereditary haemochromatosis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 50-year-old man has diabetes, bronze skin, joint pain in the 2nd and 3rd MCP joints, hepatomegaly and erectile dysfunction. Transferrin saturation is 85%. Which mutation is most likely, and why does iron build up?', '["ATP7B; copper cannot be excreted in bile", "SERPINA1; abnormal protein retained in hepatocytes", "Transferrin receptor gain of function in the brain", "HFE C282Y; low hepcidin allows unchecked intestinal iron absorption", "Excess dietary iron only"]', 3, 3, '**Hereditary haemochromatosis** (autosomal recessive, common in **Northern Europeans**): **HFE C282Y** homozygosity. HFE normally helps the liver sense iron and make **hepcidin**. Low hepcidin → **ferroportin** stays active → **too much iron absorbed** (and released from macrophages). Iron deposits in parenchymal cells and causes oxidative damage.

## Features
| Organ | Result |
|---|---|
| **Liver** | Hepatomegaly, **cirrhosis**, **HCC** (risk ↑ 200×) |
| **Pancreas** | **Diabetes** ("bronze diabetes") |
| **Skin** | **Bronze** (melanin + iron) |
| **Heart** | Restrictive or dilated cardiomyopathy, arrhythmias |
| **Pituitary** | **Hypogonadism** |
| **Joints** | Arthropathy, **2nd/3rd MCP**, chondrocalcinosis |

Presents later in **women** (menstrual iron loss). **Treatment**: **venesection**; chelation in secondary iron overload. Infections with **Vibrio vulnificus**, **Yersinia**, **Listeria**.

> HFE → hepcidin ↓ → iron absorption ↑ → bronze diabetes.', '{"0": "ATP7B mutation causes Wilson disease (copper overload).\n\n**Would be correct if** a young patient had **Kayser-Fleischer rings**, low ceruloplasmin and movement disorder.", "1": "SERPINA1 encodes α1-antitrypsin; its Z variant is retained in hepatocytes.\n\n**Would be correct if** the patient had **emphysema** with PAS-positive liver globules.", "2": "Brain transferrin receptor changes are not the cause.\n\n**Would be correct if** the question asked about **restless legs** and brain iron deficiency.", "4": "Dietary iron alone rarely overloads a normal person because hepcidin limits absorption.\n\n**Would be correct if** the question asked about **Bantu siderosis** from iron pots plus a genetic tendency."}'),
  ('PAT-0149', 'Pathology', 'Systemic pathology', 'Primary biliary cholangitis', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 50-year-old woman has itching, fatigue and a raised alkaline phosphatase. Anti-mitochondrial antibodies are positive. Liver biopsy shows granulomatous destruction of small intrahepatic bile ducts. What is the diagnosis?', '["Primary sclerosing cholangitis", "Primary biliary cholangitis", "Autoimmune hepatitis", "Choledocholithiasis", "Wilson disease"]', 1, 1, '**Primary biliary cholangitis (PBC)**: autoimmune destruction of **small intrahepatic bile ducts** with lymphocytes and **granulomas** (florid duct lesion). **Middle-aged women**. **Anti-mitochondrial antibody (AMA)** against the **PDC-E2** (pyruvate dehydrogenase) is positive in > 90%.

Cholestasis → **itching** (first symptom), raised **ALP and GGT**, **hypercholesterolaemia** (xanthelasma), fat-soluble vitamin malabsorption, **osteoporosis**, then cirrhosis. Associated with **Sjögren**, thyroid disease, scleroderma. Treatment: **ursodeoxycholic acid**.

## PBC versus PSC
| | **PBC** | **PSC** |
|---|---|---|
| Who | Middle-aged **women** | Young/middle-aged **men** |
| Ducts | **Small intrahepatic** | **Large** intra- and extrahepatic |
| Lesion | Granulomatous duct destruction | **Onion-skin** periductal fibrosis; **beading** on MRCP |
| Antibody | **AMA** | **p-ANCA** |
| Association | Sjögren, autoimmune | **Ulcerative colitis** |
| Cancer | HCC (with cirrhosis) | **Cholangiocarcinoma** |

> Woman + itching + ALP ↑ + AMA = PBC.', '{"0": "PSC affects large ducts in young men with UC, with p-ANCA.\n\n**Would be correct if** a man with **ulcerative colitis** had beaded bile ducts on MRCP.", "2": "Autoimmune hepatitis gives raised transaminases and anti-smooth muscle antibodies.\n\n**Would be correct if** a young woman had very high **ALT**, high IgG and **anti-smooth muscle** antibodies.", "3": "Common bile duct stones cause obstructive jaundice with dilated ducts and pain.\n\n**Would be correct if** the patient had **colicky pain**, jaundice and a dilated CBD on ultrasound.", "4": "Wilson disease is copper overload in younger patients.\n\n**Would be correct if** a teenager had **liver disease plus tremor** and Kayser-Fleischer rings."}'),
  ('PAT-0150', 'Pathology', 'Systemic pathology', 'Pancreatitis and pancreatic cancer', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 65-year-old has painless progressive jaundice, weight loss and a palpable non-tender gallbladder. Which is the most likely cause?', '["Gallstone in the common bile duct", "Acute pancreatitis", "Hepatitis A", "Gilbert syndrome", "Adenocarcinoma of the head of the pancreas"]', 0, 4, '**Courvoisier law**: a **palpable, non-tender gallbladder with painless jaundice** is unlikely to be due to stones (stones cause a scarred, shrunken gallbladder). It suggests **malignant obstruction**, most often **carcinoma of the head of the pancreas**.

## Pancreatic adenocarcinoma
| Topic | Facts |
|---|---|
| Risk | **Smoking** (strongest), chronic pancreatitis, diabetes, obesity, age, BRCA2 |
| Genes | **KRAS** (> 90%), CDKN2A (p16), TP53, SMAD4 |
| Site | **Head** (60%) → obstructive jaundice |
| Signs | **Trousseau syndrome** (migratory thrombophlebitis), new diabetes, back pain |
| Marker | **CA 19-9** |
| Prognosis | Very poor (5-year survival < 10%); Whipple operation if resectable |

## Acute pancreatitis
Causes: **gallstones** and **alcohol** (most), hypertriglyceridaemia, hypercalcaemia, drugs, ERCP, mumps, scorpion sting. **Enzymatic fat necrosis**, **raised lipase/amylase**, hypocalcaemia (saponification), Grey Turner and Cullen signs.

> Painless jaundice + palpable gallbladder = pancreatic head cancer.', '{"0": "Gallstones usually cause **painful** jaundice with a shrunken, fibrotic gallbladder.\n\n**Would be correct if** the patient had **biliary colic**, fever and fluctuating jaundice.", "1": "Acute pancreatitis causes severe epigastric pain radiating to the back.\n\n**Would be correct if** the patient had **severe pain** after an alcohol binge with high lipase.", "2": "Hepatitis A causes acute jaundice with fever, not a palpable gallbladder.\n\n**Would be correct if** a young patient had **jaundice after eating street food** with very high ALT.", "3": "Gilbert syndrome causes mild unconjugated jaundice with fasting or stress.\n\n**Would be correct if** a healthy young man had **mild jaundice after fasting** with normal liver enzymes."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PAT-0151', 'Pathology', 'Systemic pathology', 'Achalasia', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 35-year-old has difficulty swallowing both solids and liquids from the start, with regurgitation of undigested food. Barium swallow shows a dilated oesophagus tapering to a ''bird''s beak''. What is the cause?', '["Mechanical stricture from acid reflux", "Squamous cell carcinoma", "Loss of inhibitory neurons (NO, VIP) in the myenteric plexus, so the lower oesophageal sphincter fails to relax", "Fibrosis of smooth muscle in systemic sclerosis", "A web in the upper oesophagus"]', 2, 2, '**Achalasia**: loss of **inhibitory ganglion cells** in the **myenteric (Auerbach) plexus** that release **NO and VIP**. The **LES does not relax** and stays tight; peristalsis is lost. Both **solids and liquids** are difficult **from the start** (motility disorder), unlike a mechanical obstruction (solids first, then liquids).

**Causes**: idiopathic (autoimmune?), **Chagas disease** (*Trypanosoma cruzi*), pseudo-achalasia from tumour at the cardia. Risk of **squamous cell carcinoma**.

## Dysphagia
| Cause | Pattern |
|---|---|
| **Achalasia** | Solids + liquids, bird''s beak, **high LES pressure** |
| **Systemic sclerosis** | Fibrosis → **low LES pressure**, reflux |
| Stricture, cancer | Solids then liquids, progressive |
| **Plummer-Vinson** | Upper web + iron deficiency + glossitis; risk of SCC |
| **Zenker diverticulum** | Elderly, halitosis, regurgitation; false diverticulum above cricopharyngeus |

> Achalasia: myenteric neurons lost → LES won''t relax → bird''s beak.', '{"0": "A peptic stricture causes progressive dysphagia to solids first, with reflux history.\n\n**Would be correct if** a patient with long-standing **heartburn** had progressive solid dysphagia and a smooth lower stricture.", "1": "Cancer causes progressive dysphagia, weight loss, solids first.\n\n**Would be correct if** an **older smoker** had rapidly worsening dysphagia with an irregular stricture.", "3": "Systemic sclerosis **lowers** LES pressure (it cannot close), causing reflux.\n\n**Would be correct if** a patient with **Raynaud** and sclerodactyly had heartburn and weak oesophageal peristalsis.", "4": "An upper web is part of Plummer-Vinson syndrome.\n\n**Would be correct if** a woman had **iron deficiency**, glossitis and a postcricoid web."}'),
  ('PAT-0152', 'Pathology', 'Systemic pathology', 'Oesophageal tears', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'After a night of heavy drinking and repeated vomiting, a man vomits bright red blood. He is stable, and endoscopy shows a longitudinal mucosal tear at the gastro-oesophageal junction. What is the diagnosis?', '["Boerhaave syndrome", "Oesophageal varices", "Barrett oesophagus", "Mallory-Weiss tear", "Peptic ulcer perforation"]', 3, 3, '## Mallory-Weiss versus Boerhaave
| | **Mallory-Weiss** | **Boerhaave** |
|---|---|---|
| Depth | **Mucosal** (partial) tear | **Full-thickness rupture** |
| Site | GOJ, lesser curvature side | Lower oesophagus, **left posterolateral** |
| Presentation | **Haematemesis** after vomiting | **Severe chest pain**, shock, **subcutaneous emphysema**, Hamman crunch |
| X-ray | Normal | Pneumomediastinum, effusion |
| Outcome | Usually stops by itself | **Emergency**, mediastinitis, high mortality |

Setting: **alcohol binges**, **bulimia**, hyperemesis.

## Oesophageal varices
**Portal hypertension** (cirrhosis) → dilated submucosal veins (left gastric → oesophageal) → **massive painless** haematemesis, high mortality.

> Vomiting then bleeding + mucosal tear = Mallory-Weiss.', '{"0": "Boerhaave is a full-thickness rupture with chest pain and mediastinal air.\n\n**Would be correct if** the man developed **severe chest pain**, shock and crepitus in the neck.", "1": "Varices bleed massively in portal hypertension, without a tear.\n\n**Would be correct if** endoscopy showed **dilated tortuous veins** in a cirrhotic patient.", "2": "Barrett is metaplasia, not a cause of acute bleeding after vomiting.\n\n**Would be correct if** biopsy showed **columnar epithelium with goblet cells**.", "4": "A perforated ulcer causes peritonitis and free air, not haematemesis after vomiting.\n\n**Would be correct if** the patient had **sudden severe epigastric pain** and air under the diaphragm."}'),
  ('PAT-0153', 'Pathology', 'Systemic pathology', 'Peptic ulcer disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A patient with a duodenal ulcer on the posterior wall of the first part of the duodenum develops massive bleeding. Which artery is most likely eroded?', '["Gastroduodenal artery", "Left gastric artery", "Splenic artery", "Superior mesenteric artery", "Right gastroepiploic artery"]', 0, 0, '**Posterior duodenal ulcers** erode the **gastroduodenal artery**, which runs behind the first part of the duodenum → massive haemorrhage. **Anterior** duodenal ulcers tend to **perforate** (free air under the diaphragm).

**Lesser curvature gastric ulcers** may erode the **left gastric artery**.

## Duodenal versus gastric ulcer
| | Duodenal | Gastric |
|---|---|---|
| Cause | ***H. pylori*** (~90%), NSAIDs, **Zollinger-Ellison** | ***H. pylori*** (~70%), **NSAIDs** |
| Acid | ↑ | Normal or ↓ |
| Pain | **Better with food**, worse at night | **Worse with food** (weight loss) |
| Cancer | Not premalignant | **Biopsy** to exclude carcinoma |

## Ulcer complications
| Complication | Site |
|---|---|
| **Bleeding** (most common) | Posterior duodenal → gastroduodenal artery |
| **Perforation** | Anterior duodenal |
| Penetration | Into pancreas → pain to back |
| Obstruction | Pyloric channel |

> Posterior duodenal ulcer bleeds from the gastroduodenal artery.', '{"1": "The left gastric artery is eroded by **lesser curvature gastric** ulcers.\n\n**Would be correct if** the ulcer were on the **lesser curvature** of the stomach.", "2": "The splenic artery runs along the upper pancreas, behind the stomach.\n\n**Would be correct if** a **posterior gastric** ulcer penetrated into the pancreas near the splenic artery.", "3": "The SMA lies behind the third part of the duodenum.\n\n**Would be correct if** the question asked about compression of the **third part** of the duodenum (SMA syndrome).", "4": "The right gastroepiploic artery runs along the greater curvature.\n\n**Would be correct if** the ulcer were on the **greater curvature** of the stomach."}'),
  ('PAT-0154', 'Pathology', 'Systemic pathology', 'Carcinoid syndrome', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A patient with a small bowel neuroendocrine tumour has episodes of flushing, watery diarrhoea and wheeze, and a murmur of tricuspid regurgitation. Why does carcinoid syndrome usually appear only after liver metastases?', '["Liver metastases make more serotonin than the primary", "Serotonin is only made in the liver", "Liver failure causes the flushing", "The primary tumour secretes nothing", "The liver normally inactivates serotonin from gut tumours; liver metastases release it directly into the systemic circulation"]', 0, 4, '**Carcinoid (well-differentiated neuroendocrine) tumours** of the midgut release **serotonin**. From the gut, it drains via the **portal vein** to the liver, where **monoamine oxidase** breaks it down. Once tumour is in the **liver** (or outside the portal system, e.g. bronchus, ovary), serotonin reaches the **systemic circulation** → **carcinoid syndrome**.

## Features
| Feature | Cause |
|---|---|
| **Flushing** | Kinins, serotonin |
| **Diarrhoea** | Serotonin |
| **Wheeze** | Bronchospasm |
| **Right-sided valve disease** (tricuspid regurgitation, pulmonary stenosis) | Fibrous plaques; **left heart spared** because the **lung** inactivates serotonin |
| **Pellagra** | Tryptophan used up → niacin deficiency |

**Diagnosis**: urine **5-HIAA**, chromogranin A, octreotide or Ga-DOTATATE scan. **Treatment**: octreotide.

Most common site of GI carcinoid: **small intestine (ileum)**, then appendix.

> Carcinoid syndrome needs liver metastases (bypass liver MAO); right heart valves.', '{"0": "Metastases do not make more serotonin per cell; the point is where it drains.\n\n**Would be correct if** the question asked why **tumour bulk** correlates with 5-HIAA levels.", "1": "Serotonin is made by enterochromaffin cells in the gut and by tumours.\n\n**Would be correct if** the question asked where **most body serotonin** is made (gut enterochromaffin cells).", "2": "Liver failure does not cause carcinoid flushing.\n\n**Would be correct if** the question asked about **palmar erythema** and spider naevi in cirrhosis.", "3": "The primary does secrete serotonin, but the liver clears it.\n\n**Would be correct if** the question asked why **bronchial** carcinoids can cause the syndrome without liver metastases (they bypass the liver)."}'),
  ('PAT-0155', 'Pathology', 'Systemic pathology', 'Hamartomatous polyps', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A teenager has dark freckles on the lips and buccal mucosa and recurrent intussusception from multiple small bowel polyps. Polyps show branching smooth muscle with normal-looking mucosa. Which gene is mutated?', '["APC, familial adenomatous polyposis", "MLH1, Lynch syndrome", "SMAD4, juvenile polyposis", "STK11 (LKB1), Peutz-Jeghers syndrome", "PTEN, Cowden syndrome"]', 3, 3, '**Peutz-Jeghers syndrome** (autosomal dominant, **STK11/LKB1**): **mucocutaneous pigmentation** (lips, buccal mucosa, hands) and **hamartomatous polyps**, mostly in the **small bowel** (with arborising smooth muscle). Polyps cause **intussusception** and bleeding. Increased risk of cancers of **colon, breast, pancreas, stomach, ovary (sex cord tumour with annular tubules), testis (Sertoli)**.

## Polyposis syndromes
| Syndrome | Gene | Polyps | Clues |
|---|---|---|---|
| **FAP** | **APC** | **Hundreds–thousands of adenomas** | 100% colon cancer; **Gardner** (osteomas, desmoids, epidermoid cysts); **Turcot** (brain tumours) |
| **Lynch (HNPCC)** | **MLH1, MSH2** | Few adenomas | Right colon, endometrium, ovary |
| **Peutz-Jeghers** | **STK11** | Hamartomas, small bowel | **Lip freckles** |
| **Juvenile polyposis** | SMAD4, BMPR1A | Juvenile polyps | Bleeding in children |
| **Cowden** | PTEN | Hamartomas | Breast, thyroid, endometrial cancer, trichilemmomas |

> Lip freckles + small bowel hamartomas = Peutz-Jeghers (STK11).', '{"0": "FAP gives hundreds of colonic **adenomas**, not lip pigmentation.\n\n**Would be correct if** colonoscopy showed **carpeting adenomas** in a teenager.", "1": "Lynch syndrome has few polyps but high cancer risk.\n\n**Would be correct if** the family had **young right-sided colon cancers** and endometrial cancer.", "2": "Juvenile polyposis has hamartomas without mucocutaneous pigmentation.\n\n**Would be correct if** a child had **rectal bleeding** from multiple juvenile polyps without freckles.", "4": "Cowden syndrome has hamartomas with breast and thyroid cancer risk.\n\n**Would be correct if** the patient had **facial trichilemmomas** and macrocephaly."}'),
  ('PAT-0156', 'Pathology', 'Systemic pathology', 'Meckel diverticulum', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 2-year-old boy has painless bright red rectal bleeding. A technetium-99m pertechnetate scan shows a focus of uptake in the right lower abdomen. Why does the lesion bleed?', '["Angiodysplasia of the caecum", "Juvenile polyp in the rectum", "Intussusception with venous congestion", "Haemorrhoids", "Ectopic gastric mucosa in a Meckel diverticulum secretes acid that ulcerates nearby ileum"]', 0, 4, '**Meckel diverticulum** is a **true diverticulum** (all layers): a persistent remnant of the **vitelline (omphalomesenteric) duct**. It is the **most common congenital GI anomaly**.

**Rule of 2s**: 2% of people, **2 feet** from the ileocaecal valve, **2 inches** long, **2 types** of ectopic tissue (**gastric**, pancreatic), presents before age **2**, **2:1** male.

**Ectopic gastric mucosa** secretes **acid** → ulcer in adjacent ileum → **painless bleeding**. The **pertechnetate scan** detects gastric mucosa.

Other complications: **intussusception** (lead point), volvulus, diverticulitis mimicking appendicitis.

> Toddler + painless rectal bleeding + pertechnetate uptake = Meckel (gastric mucosa).', '{"0": "Angiodysplasia bleeds in the **elderly**.\n\n**Would be correct if** an **elderly** patient with aortic stenosis had painless bleeding (Heyde syndrome).", "1": "Juvenile polyps bleed but do not take up pertechnetate.\n\n**Would be correct if** a child had a **prolapsing rectal polyp** with bleeding.", "2": "Intussusception causes colicky pain and currant jelly stool.\n\n**Would be correct if** the child had **episodic screaming** with drawn-up legs and a sausage-shaped mass.", "3": "Haemorrhoids are rare in toddlers and do not take up pertechnetate.\n\n**Would be correct if** an **adult** with constipation had bright red blood on the toilet paper."}'),
  ('PAT-0157', 'Pathology', 'Systemic pathology', 'Gallstones', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A young patient with hereditary spherocytosis develops gallstones. What type of stone is most likely?', '["Black pigment stones made of calcium bilirubinate", "Cholesterol stones", "Brown pigment stones from infection", "Calcium oxalate stones", "Struvite stones"]', 0, 0, 'Chronic **haemolysis** raises **unconjugated bilirubin** in bile, which precipitates with calcium → **black pigment stones** (sterile, gallbladder).

## Gallstone types
| Type | Frequency | Risk factors |
|---|---|---|
| **Cholesterol** (yellow) | **Most common** (~80% in West) | **Female, fat, fertile, forty**, obesity, rapid weight loss, **oestrogen**/OCP, pregnancy, Crohn (bile salt loss), clofibrate |
| **Black pigment** | | **Chronic haemolysis** (sickle cell, spherocytosis, thalassaemia), **cirrhosis** |
| **Brown pigment** | | **Bile duct infection** (*E. coli*, *Ascaris*, *Clonorchis*); common in Asia |

Cholesterol stones form when bile is **supersaturated** with cholesterol (relative to bile salts and lecithin), with gallbladder **stasis**.

Mixed and pigment stones are more often **radio-opaque** (calcium).

> Haemolysis → black pigment stones.', '{"1": "Cholesterol stones are most common overall but not the type from haemolysis.\n\n**Would be correct if** a **40-year-old obese woman** on oestrogen had gallstones.", "2": "Brown stones form in infected ducts.\n\n**Would be correct if** an Asian patient with ***Clonorchis*** infection had stones in the bile ducts.", "3": "Calcium oxalate stones are kidney stones.\n\n**Would be correct if** a patient with **Crohn disease** had recurrent kidney stones.", "4": "Struvite stones form in urine infected with urease-producing bacteria.\n\n**Would be correct if** a patient had ***Proteus*** UTI and staghorn kidney stones."}'),
  ('PAT-0158', 'Pathology', 'Systemic pathology', 'Wilson disease', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 16-year-old has liver disease, tremor, slurred speech and a golden-brown ring at the edge of the cornea. Serum ceruloplasmin is low. What is the defect?', '["ATP7B mutation impairs copper excretion into bile and loading onto ceruloplasmin", "Excess copper absorption from the gut via HFE", "Deficiency of ceruloplasmin gene expression only", "Menkes ATP7A mutation", "Zinc deficiency"]', 0, 0, '**Wilson disease** (autosomal recessive, chromosome 13): **ATP7B**, a copper-transporting ATPase in hepatocytes, fails. Copper is **not excreted into bile** and **not incorporated into ceruloplasmin** (so ceruloplasmin is low). Copper accumulates in the **liver**, then spills into the **brain** (basal ganglia, especially **putamen**: hepatolenticular degeneration), **cornea** and kidneys.

## Features
| Organ | Finding |
|---|---|
| Liver | Hepatitis, fatty change, **cirrhosis**, acute liver failure |
| Brain | **Tremor** (wing-beating), dysarthria, dystonia, **parkinsonism**, **psychiatric** change |
| Eye | **Kayser-Fleischer rings** (copper in Descemet membrane) |
| Blood | **Coombs-negative haemolysis** |
| Kidney | Fanconi syndrome |

**Labs**: **ceruloplasmin ↓**, **urinary copper ↑**, liver copper ↑. **Treatment**: **penicillamine**, trientine, **zinc** (blocks absorption), liver transplant.

**Menkes** (ATP7A): copper **deficiency**, kinky hair, infants.

> Young + liver + movement disorder + KF rings + low ceruloplasmin = Wilson (ATP7B).', '{"1": "HFE controls iron, not copper.\n\n**Would be correct if** the patient had **iron overload** with bronze diabetes.", "2": "Aceruloplasminaemia is a different disease with iron accumulation.\n\n**Would be correct if** the patient had **iron** deposition in brain and liver with diabetes and retinal degeneration.", "3": "Menkes disease (ATP7A) causes copper **deficiency** in infants.\n\n**Would be correct if** an **infant boy** had kinky steely hair and seizures.", "4": "Zinc deficiency causes dermatitis and poor healing.\n\n**Would be correct if** the patient had **acrodermatitis enteropathica** around the mouth and anus."}'),
  ('PAT-0159', 'Pathology', 'Systemic pathology', 'Hepatocellular carcinoma', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A man with chronic hepatitis B and cirrhosis develops weight loss and right upper quadrant pain. Serum AFP is 2,500 ng/mL. CT shows a liver mass with arterial enhancement and venous washout. Which statement about this tumour is correct?', '["It tends to invade the portal and hepatic veins and spread by the blood", "It arises from bile duct epithelium", "It is usually benign", "It is linked mainly to oral contraceptives", "It mostly spreads first to axillary nodes"]', 0, 0, '**Hepatocellular carcinoma** arises in **cirrhosis** in most cases: **HBV** (can cause HCC even **without** cirrhosis, by integrating into DNA), **HCV**, alcohol, haemochromatosis, NASH, **aflatoxin**, α1-antitrypsin deficiency, Wilson.

It invades **veins** (**portal vein**, hepatic vein → **Budd-Chiari**) and spreads **haematogenously** (lungs). **AFP** is raised. Imaging: arterial hyperenhancement with washout is diagnostic in cirrhosis.

## Liver tumours
| Tumour | Notes |
|---|---|
| **Metastases** | **Most common** liver malignancy (colon, breast, lung) |
| **HCC** | Most common primary malignant; cirrhosis, HBV, AFP |
| **Cholangiocarcinoma** | Bile duct; PSC, liver flukes (*Clonorchis*), thorium |
| **Hepatic adenoma** | Young women on **OCP**; may bleed |
| **Haemangioma** | **Most common benign** tumour; do not biopsy |
| **Angiosarcoma** | Vinyl chloride, arsenic, thorotrast |
| **Fibrolamellar HCC** | Young adults, no cirrhosis, normal AFP, better prognosis |

> HCC: cirrhosis/HBV, AFP, venous invasion.', '{"1": "Bile duct epithelium gives **cholangiocarcinoma**.\n\n**Would be correct if** the patient had **PSC** or liver fluke infection with a hilar mass and CA 19-9.", "2": "HCC is malignant.\n\n**Would be correct if** the question asked about a **haemangioma**, the most common benign liver tumour.", "3": "Oral contraceptives are linked to **hepatic adenoma**.\n\n**Would be correct if** a young woman on **OCP** had a liver mass that bled.", "4": "HCC does not drain first to axillary nodes.\n\n**Would be correct if** the question asked about lymphatic spread of **breast** cancer."}'),
  ('PAT-0160', 'Pathology', 'Systemic pathology', 'Reye syndrome', 'moderate', 'BRS Pathology Ch. 9-23; Robbins Basic Pathology (systemic pathology)', 'A 7-year-old given aspirin for chickenpox develops vomiting, confusion and seizures. Blood ammonia is high and liver enzymes are raised; liver biopsy shows microvesicular fatty change. What is the mechanism?', '["Direct viral invasion of hepatocytes", "Aspirin metabolites impair mitochondrial β-oxidation, causing microvesicular steatosis and encephalopathy", "Immune complex deposition in the liver", "Copper accumulation", "Alcohol-induced macrovesicular steatosis"]', 1, 1, '**Reye syndrome**: rare but often fatal **acute encephalopathy with liver failure** in **children** given **aspirin** during a viral illness (**influenza B, varicella**). Salicylate metabolites injure **mitochondria** and block **β-oxidation** of fatty acids → **microvesicular fatty change** (many tiny droplets, nucleus central), **hypoglycaemia**, **hyperammonaemia** → **cerebral oedema**.

**Avoid aspirin** in children under 16 (except Kawasaki disease).

## Micro- versus macrovesicular steatosis
| Microvesicular | Macrovesicular |
|---|---|
| **Reye syndrome**, **acute fatty liver of pregnancy**, valproate, tetracycline | **Alcohol**, obesity, diabetes (NAFLD) |
| Mitochondrial injury, severe | Usually reversible |

> Child + aspirin + virus → mitochondrial injury → microvesicular fat + encephalopathy.', '{"0": "Varicella rarely invades the liver directly in healthy children.\n\n**Would be correct if** the child were **immunosuppressed** with disseminated varicella hepatitis.", "2": "Immune complexes in the liver are not the mechanism.\n\n**Would be correct if** the question asked about **serum sickness** from a drug.", "3": "Copper accumulation is Wilson disease, a chronic process.\n\n**Would be correct if** a teenager had **Kayser-Fleischer rings** and low ceruloplasmin.", "4": "Alcohol causes **macro**vesicular steatosis, in adults.\n\n**Would be correct if** an **adult drinker** had a large fatty liver with big fat droplets."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pathology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PAT-0141' AND 'PAT-0160';

INSERT INTO question_counters (prefix, n) VALUES ('PAT', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);
