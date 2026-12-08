-- PGET Paper I and FCPS Part 1: Physiology, Gastrointestinal system, 20 questions (PHS-0101 to PHS-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0101', 'Physiology', 'Gastrointestinal system', 'Gastrin', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man has multiple duodenal ulcers, diarrhoea and a very high fasting gastrin. IV secretin makes his gastrin rise further. Where is gastrin normally made, and what normally switches it off?', '["S cells of the duodenum; high duodenal pH", "I cells of the duodenum; fatty acids", "G cells of the gastric antrum; low gastric pH via somatostatin", "Parietal cells of the fundus; histamine", "K cells of the jejunum; glucose"]', 2, 2, '**Gastrin** is made by **G cells** in the **gastric antrum** (and duodenum). It is stimulated by **small peptides and amino acids**, **stomach distension** and **vagal GRP** (gastrin-releasing peptide). It is inhibited by **H+** (pH < 3) through **somatostatin** from D cells, a negative feedback loop. Gastrin stimulates parietal cells (CCK-B receptors) and ECL cells (histamine) and is **trophic** to gastric mucosa.

**Zollinger-Ellison syndrome** (gastrinoma, often in the pancreas or duodenum, MEN1): gastrin escapes feedback. **Secretin paradoxically raises gastrin** from a gastrinoma (it lowers it in normal people).

## GI hormones
| Hormone | Cell, site | Stimulus | Main actions |
|---|---|---|---|
| **Gastrin** | **G cells, antrum** | Peptides, distension, vagus (GRP) | ↑ H+ secretion, mucosal growth |
| **CCK** | **I cells**, duodenum, jejunum | **Fatty acids, amino acids** | Gallbladder contraction, pancreatic enzymes, ↓ gastric emptying |
| **Secretin** | **S cells**, duodenum | **H+ in duodenum**, fatty acids | Pancreatic and biliary **HCO3-**, ↓ gastric H+ |
| **GIP** | **K cells**, duodenum, jejunum | Glucose, fat, amino acids | ↑ Insulin (incretin), ↓ H+ |
| Motilin | M cells, duodenum | Fasting | **Migrating motor complex** |

> Gastrin: G cells in the antrum, switched off by acid (via somatostatin).', '{"0": "S cells make **secretin**, which responds to **acid** (low pH) in the duodenum.\n\n**Would be correct if** the question asked where **secretin** is made.", "1": "I cells make **CCK** in response to fats and amino acids.\n\n**Would be correct if** the question asked about the hormone that **contracts the gallbladder**.", "3": "Parietal cells make **acid and intrinsic factor**, not gastrin.\n\n**Would be correct if** the question asked which cell makes **intrinsic factor** (stimulated by histamine, ACh, gastrin).", "4": "K cells make **GIP**, the incretin released by oral glucose.\n\n**Would be correct if** the question asked which hormone explains why oral glucose releases more insulin than IV glucose."}'),
  ('PHS-0102', 'Physiology', 'Gastrointestinal system', 'Parietal cell regulation', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which drug blocks the final common step of gastric acid secretion, whatever the stimulus?', '["Ranitidine, by blocking H2 receptors", "Atropine, by blocking M3 receptors", "Octreotide, by mimicking somatostatin", "Antacids, by neutralising acid", "Omeprazole, by irreversibly inhibiting H+-K+ ATPase"]', 0, 4, 'Three stimuli drive the **parietal cell**:
- **Histamine** (from ECL cells) on **H2** receptors → **Gs → cAMP**
- **ACh** (vagus) on **M3** receptors → **Gq → Ca2+**
- **Gastrin** on **CCK-B** receptors → **Gq → Ca2+** (and mainly via ECL histamine)

All three converge on the **H+-K+ ATPase** (proton pump) in the canalicular membrane. **Proton pump inhibitors** (omeprazole) bind it irreversibly (activated in acid), blocking acid secretion **whatever the stimulus**.

```flow
Histamine (H2, cAMP)   ACh (M3, Ca2+)   Gastrin (CCK-B, Ca2+)
Potentiation between pathways
H+-K+ ATPase in canalicular membrane ← blocked by PPIs
H+ into lumen; HCO3- into blood (alkaline tide)
```

| Drug | Target |
|---|---|
| **PPIs** (omeprazole) | **H+-K+ ATPase (final step)** |
| H2 blockers (ranitidine, famotidine) | Histamine receptor |
| Atropine, pirenzepine | Muscarinic receptors |
| Octreotide | Somatostatin receptors (↓ gastrin, ↓ histamine) |

> PPIs block the final step: the proton pump.', '{"0": "H2 blockers stop only the histamine pathway; ACh and gastrin can still drive some acid.\n\n**Would be correct if** the question asked which drug blocks **histamine-stimulated** acid secretion via **cAMP**.", "1": "Atropine blocks only the vagal (ACh) pathway, with many side effects.\n\n**Would be correct if** the question asked which drug blocks the **cephalic phase** of acid secretion.", "2": "Octreotide reduces gastrin and histamine release but does not block the pump directly.\n\n**Would be correct if** the question asked about controlling a **gastrinoma** or carcinoid symptoms.", "3": "Antacids neutralise acid already made; they do not block secretion.\n\n**Would be correct if** the question asked which drug gives **fast symptom relief** by neutralising acid."}'),
  ('PHS-0103', 'Physiology', 'Gastrointestinal system', 'Secretin and pancreatic bicarbonate', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Acidic chyme enters the duodenum. Which hormone is released, and what does it make the pancreas secrete?', '["Secretin; HCO3--rich fluid from ductal cells", "CCK; enzyme-rich fluid from acinar cells", "Gastrin; HCO3--rich fluid", "Secretin; enzyme-rich fluid from acinar cells", "GIP; insulin from β cells"]', 0, 0, '**H+ in the duodenum** (pH < 4.5) releases **secretin** from **S cells**. Secretin acts on pancreatic **ductal cells** (via **cAMP**) to secrete **HCO3-** (through CFTR and a Cl--HCO3- exchanger), which **neutralises acid** so pancreatic enzymes can work. It also **inhibits gastric acid** secretion.

## Pancreatic secretion
| Component | Cell | Main stimulus |
|---|---|---|
| **HCO3- and water** | **Ductal cells** | **Secretin** (cAMP); potentiated by CCK and ACh |
| **Enzymes** | **Acinar cells** | **CCK** and ACh (Ca2+) |

At high flow rates pancreatic juice is rich in **HCO3-**; at low flow it is richer in Cl-.

> Acid in duodenum → secretin → bicarbonate from ducts.', '{"1": "CCK is released by **fats and amino acids** and makes **acinar** cells secrete enzymes.\n\n**Would be correct if** the stimulus were **fatty acids** in the duodenum.", "2": "Gastrin comes from the stomach and stimulates acid, not pancreatic HCO3-.\n\n**Would be correct if** the question asked which hormone **stimulates parietal cells**.", "3": "Secretin acts on **ductal** cells, not acinar cells.\n\n**Would be correct if** the hormone were **CCK**.", "4": "GIP is released by **glucose and fat** and stimulates insulin, not by acid.\n\n**Would be correct if** the question asked about the **incretin effect**."}'),
  ('PHS-0104', 'Physiology', 'Gastrointestinal system', 'Cholecystokinin', 'easy', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a fatty meal, a patient with gallstones develops right upper quadrant pain. Which hormone, released by fat in the duodenum, contracts the gallbladder?', '["Secretin", "Gastrin", "Motilin", "Cholecystokinin", "Somatostatin"]', 3, 3, '**Cholecystokinin (CCK)** is released by **I cells** in the duodenum and jejunum in response to **fatty acids, monoglycerides and amino acids**. It:
- **contracts the gallbladder** and **relaxes the sphincter of Oddi**
- stimulates **pancreatic enzyme** secretion
- **slows gastric emptying** (time for digestion)
- promotes **satiety**

Contracting a gallbladder that contains stones causes **biliary colic** after fatty meals.

| Hormone | Effect on gallbladder |
|---|---|
| **CCK** | **Contraction** |
| Somatostatin | Relaxation (octreotide → gallstones) |
| Secretin | ↑ Biliary HCO3- (no contraction) |

> Fat in duodenum → CCK → gallbladder squeezes.', '{"0": "Secretin increases HCO3- secretion by bile ducts and pancreas but does not contract the gallbladder.\n\n**Would be correct if** the question asked which hormone neutralises **duodenal acid**.", "1": "Gastrin acts on the stomach.\n\n**Would be correct if** the question asked about stimulating **gastric acid** after a protein meal.", "2": "Motilin drives the **migrating motor complex** between meals.\n\n**Would be correct if** the question asked about **fasting** gut motility (erythromycin mimics it).", "4": "Somatostatin **inhibits** gallbladder contraction; long-term octreotide causes gallstones.\n\n**Would be correct if** the question asked why patients on **octreotide** develop gallstones."}'),
  ('PHS-0105', 'Physiology', 'Gastrointestinal system', 'Incretin effect (GIP)', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'The same amount of glucose raises plasma insulin much more when given by mouth than when given intravenously. Which hormones explain this?', '["Secretin and CCK", "Glucagon and somatostatin", "GIP and GLP-1 released from the gut", "Gastrin and motilin", "Cortisol and growth hormone"]', 2, 2, 'The **incretin effect**: oral glucose stimulates **K cells** (duodenum, jejunum) to release **GIP (glucose-dependent insulinotropic peptide)** and **L cells** (ileum, colon) to release **GLP-1**. Both enhance **glucose-dependent insulin secretion** from β cells. IV glucose bypasses the gut and gives less insulin.

| Incretin | Cell | Drugs |
|---|---|---|
| **GIP** | **K cells** (proximal small intestine) | Tirzepatide (GIP + GLP-1 agonist) |
| **GLP-1** | **L cells** (distal ileum, colon) | **Liraglutide, semaglutide**; **DPP-4 inhibitors** (sitagliptin) slow its breakdown |

GLP-1 also slows gastric emptying, suppresses glucagon and reduces appetite.

> Oral glucose → GIP + GLP-1 → more insulin (incretin effect).', '{"0": "Secretin and CCK mainly control pancreatic exocrine secretion and gallbladder.\n\n**Would be correct if** the question asked which hormones control **pancreatic HCO3- and enzymes**.", "1": "Glucagon raises blood glucose; somatostatin inhibits insulin.\n\n**Would be correct if** the question asked which hormones **oppose** insulin secretion or action.", "3": "Gastrin and motilin act on the stomach and gut motility.\n\n**Would be correct if** the question asked about **acid secretion** and **fasting contractions**.", "4": "Cortisol and growth hormone are counter-regulatory, raising glucose.\n\n**Would be correct if** the question asked about the **dawn phenomenon** in diabetes."}'),
  ('PHS-0106', 'Physiology', 'Gastrointestinal system', 'Vitamin B12 absorption', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman who had 100 cm of terminal ileum removed for Crohn disease develops macrocytic anaemia and peripheral neuropathy two years later. Why?', '["Folate is absorbed only in the terminal ileum", "B12-intrinsic factor complex is absorbed only in the terminal ileum", "Intrinsic factor is made in the terminal ileum", "Iron is absorbed in the terminal ileum", "Bile salts are needed to absorb B12 in the jejunum"]', 1, 1, 'Dietary **B12** binds **R binder (haptocorrin)** in the stomach. Pancreatic proteases free it in the duodenum, and it binds **intrinsic factor** (from **parietal cells**). The **B12-IF complex** is absorbed only by **cubilin receptors in the terminal ileum**. Liver stores last **years**, so deficiency appears late. B12 deficiency causes **megaloblastic anaemia** and **subacute combined degeneration** (neuropathy).

```flow
B12 in food → binds R protein (stomach)
Pancreatic proteases free B12 (duodenum)
B12 binds intrinsic factor (from parietal cells)
B12-IF absorbed in terminal ileum (cubilin)
Transported by transcobalamin II; stored in liver (years)
```

## Where things are absorbed
| Site | Absorbed |
|---|---|
| **Duodenum** | **Iron**, **calcium** (vitamin D-dependent) |
| **Jejunum** | **Folate**, most sugars, amino acids, fats |
| **Terminal ileum** | **B12-IF**, **bile salts** |

Causes of B12 deficiency: **pernicious anaemia** (anti-IF, anti-parietal cell), gastrectomy, **ileal resection or Crohn**, fish tapeworm, vegan diet, metformin.

> B12 needs intrinsic factor from the stomach and the terminal ileum to absorb it.', '{"0": "Folate is absorbed in the **jejunum**, and folate deficiency does not cause neuropathy.\n\n**Would be correct if** the patient had **coeliac disease** or jejunal disease with megaloblastic anaemia and no neuropathy.", "2": "Intrinsic factor is made by **parietal cells** in the stomach.\n\n**Would be correct if** the patient had a **total gastrectomy** or **pernicious anaemia**.", "3": "Iron is absorbed in the **duodenum**, and iron deficiency causes **microcytic** anaemia.\n\n**Would be correct if** the patient had a **microcytic** anaemia after duodenal bypass.", "4": "B12 absorption needs intrinsic factor, not bile salts, and occurs in the ileum.\n\n**Would be correct if** the question asked what is needed to absorb **fat-soluble vitamins** (A, D, E, K)."}'),
  ('PHS-0107', 'Physiology', 'Gastrointestinal system', 'Bile acid enterohepatic circulation', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After a large terminal ileal resection, a patient has fatty, foul-smelling stools. Why?', '["Bile acids are not reabsorbed, the bile acid pool shrinks, and micelles cannot form", "Pancreatic lipase is no longer secreted", "The gallbladder can no longer contract", "Chylomicrons cannot enter the portal vein", "Fat is absorbed only in the terminal ileum"]', 0, 0, 'About **95%** of bile acids are reabsorbed in the **terminal ileum** (Na+-bile acid cotransporter) and return to the liver: the **enterohepatic circulation**. After ileal resection, they are lost in stool faster than the liver can make them. The **bile acid pool shrinks**, too few **micelles** form in the jejunum, and fat is poorly absorbed (**steatorrhoea**). Unabsorbed bile acids in the colon also cause **diarrhoea** (treat small resections with **cholestyramine**).

```flow
Bile acids → micelles in jejunum → fat absorbed
Bile acids reabsorbed in terminal ileum
Return to liver via portal vein → resecreted
Ileal resection → bile acids lost → small pool → fewer micelles → steatorrhoea
```

## Fat digestion and absorption
| Step | Requirement |
|---|---|
| Emulsification | Bile acids |
| Digestion | **Pancreatic lipase + colipase** |
| Micelle formation | **Bile acids** (above critical micellar concentration) |
| Absorption | Jejunal enterocytes |
| Export | **Chylomicrons → lacteals (lymph)** |

> No terminal ileum → bile acids lost → no micelles → steatorrhoea.', '{"1": "Lipase comes from the **pancreas**, which is untouched by ileal resection.\n\n**Would be correct if** the patient had **chronic pancreatitis** or cystic fibrosis.", "2": "Gallbladder contraction (CCK) is still possible; the problem is the small bile acid pool.\n\n**Would be correct if** the question asked about a patient on **long-term octreotide** with poor gallbladder emptying.", "3": "Chylomicrons enter **lymph** (lacteals), not the portal vein, in everyone.\n\n**Would be correct if** the question asked about **abetalipoproteinaemia** (no apoB-48), where chylomicrons cannot form.", "4": "Most fat is absorbed in the **jejunum**, not the ileum.\n\n**Would be correct if** the question asked where **bile acids** (not fat) are reabsorbed."}'),
  ('PHS-0108', 'Physiology', 'Gastrointestinal system', 'Carbohydrate absorption', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A young adult has bloating, flatulence and watery diarrhoea after drinking milk. Stool osmotic gap is high and stool pH is low. What is the mechanism?', '["Cholera-like secretory diarrhoea from Cl- secretion", "Failure of SGLT1 to absorb glucose and galactose", "Lactase deficiency leaves lactose in the lumen, causing osmotic diarrhoea and bacterial fermentation", "Lack of pancreatic amylase", "Bile acid malabsorption"]', 2, 2, '**Lactase** (brush border) splits lactose into **glucose + galactose**, which are then absorbed by **SGLT1**. In **lactase deficiency**, lactose stays in the lumen and draws water in (**osmotic diarrhoea**, high stool osmotic gap). Colonic bacteria ferment it to **gases** (H2, CO2) and **short-chain fatty acids** (low stool pH). Positive **hydrogen breath test**.

## Carbohydrate absorption
| Sugar | Transporter (luminal) | Mechanism |
|---|---|---|
| **Glucose, galactose** | **SGLT1** | **Secondary active** (Na+) |
| **Fructose** | **GLUT5** | **Facilitated diffusion** |
| All three (basolateral) | GLUT2 | Facilitated diffusion |

## Osmotic vs secretory diarrhoea
| | Osmotic | Secretory |
|---|---|---|
| Stool osmotic gap | **> 125 mOsm/kg** | **< 50 mOsm/kg** |
| Fasting | **Stops** | Continues |
| Example | **Lactase deficiency**, laxatives | **Cholera**, VIPoma |

Stool osmotic gap = 290 − 2 × (stool Na+ + K+).

> Milk → bloating + osmotic diarrhoea = lactase deficiency.', '{"0": "Secretory diarrhoea has a **low** osmotic gap and continues with fasting.\n\n**Would be correct if** the patient had **cholera** or a VIPoma.", "1": "SGLT1 defect (glucose-galactose malabsorption) presents in **newborns** with severe diarrhoea on any glucose or lactose; fructose is tolerated.\n\n**Would be correct if** a **newborn** had diarrhoea with glucose and galactose but not fructose.", "3": "Amylase digests starch; its lack (rare) would not cause symptoms specifically after milk.\n\n**Would be correct if** the patient had **pancreatic insufficiency** with general malabsorption.", "4": "Bile acid malabsorption affects fats and causes colonic bile diarrhoea, not milk-specific symptoms.\n\n**Would be correct if** the patient had **ileal resection** with diarrhoea relieved by cholestyramine."}'),
  ('PHS-0109', 'Physiology', 'Gastrointestinal system', 'Lower oesophageal sphincter and achalasia', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 40-year-old has difficulty swallowing both solids and liquids from the start. Barium swallow shows a dilated oesophagus with a ''bird''s beak'' narrowing. Manometry shows a high LES pressure that fails to relax. What is the basic defect?', '["Loss of interstitial cells of Cajal in the stomach", "Loss of vagal cholinergic motor fibres", "Smooth muscle fibrosis from scleroderma", "Mechanical obstruction by a tumour", "Loss of inhibitory myenteric neurons that release NO and VIP"]', 0, 4, '**Achalasia** is loss of **inhibitory neurons** in the **myenteric (Auerbach) plexus** of the distal oesophagus. These neurons release **NO and VIP**, which relax the **LES** during swallowing (**receptive relaxation**). Without them, the LES stays tight and peristalsis is lost, so food and liquid pile up above it.

## Dysphagia patterns
| Condition | Solids/liquids | LES pressure | Key feature |
|---|---|---|---|
| **Achalasia** | **Both from the start** | **High, fails to relax** | Bird''s beak; **Chagas** (T. cruzi) secondary |
| Scleroderma (CREST) | Both | **Low** (incompetent) | Reflux, aperistalsis |
| Carcinoma | Solids first, then liquids | | Weight loss, older |
| Diffuse spasm | Both, intermittent | | Corkscrew oesophagus, chest pain |

> Achalasia = no NO/VIP neurons = LES cannot relax.', '{"0": "Interstitial cells of Cajal set the **slow-wave** rhythm of gut smooth muscle; their loss in the stomach slows emptying but does not tighten the LES.\n\n**Would be correct if** the patient had **diabetic gastroparesis** with early fullness and vomiting of old food.", "1": "Loss of excitatory cholinergic fibres would **lower** LES tone, not raise it.\n\n**Would be correct if** the question asked about **low LES pressure** and reflux.", "2": "Scleroderma causes fibrosis, **low** LES pressure and reflux.\n\n**Would be correct if** the patient had **CREST** features (Raynaud, sclerodactyly) with reflux.", "3": "A tumour causes progressive dysphagia, **solids first**, with weight loss; manometry would not show failed LES relaxation as the primary problem.\n\n**Would be correct if** an older smoker had progressive dysphagia for **solids then liquids** with weight loss (pseudoachalasia possible)."}'),
  ('PHS-0110', 'Physiology', 'Gastrointestinal system', 'Hirschsprung disease', 'easy', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A newborn fails to pass meconium in the first 48 hours and develops abdominal distension. A rectal biopsy shows no ganglion cells. What is the physiological problem?', '["The aganglionic segment contracts too weakly", "The aganglionic segment cannot relax, causing functional obstruction", "Excess sympathetic tone in the colon", "Loss of smooth muscle in the colon", "Lack of colonic mucus secretion"]', 1, 1, 'In **Hirschsprung disease**, **neural crest cells** fail to migrate into the distal colon, so **ganglion cells are absent** from both submucosal (Meissner) and myenteric (Auerbach) plexuses. Without inhibitory neurons, the segment is **tonically contracted** and cannot relax, causing **functional obstruction**. The normal bowel above dilates (**megacolon**). Associated with **RET** mutations and **Down syndrome**.

```flow
Neural crest fails to migrate to distal colon
No inhibitory enteric neurons (NO, VIP)
Segment stays contracted, no relaxation
Functional obstruction → proximal megacolon
Delayed meconium, distension, explosive stool on rectal exam
```

> No ganglion cells = no relaxation = functional obstruction.', '{"0": "The segment is **tonically contracted**, not weak.\n\n**Would be correct if** the question asked about **hypothyroidism** or opioids slowing colonic transit.", "2": "The problem is absent enteric neurons, not excess sympathetic tone.\n\n**Would be correct if** the question asked about **paralytic ileus** after surgery (sympathetic inhibition).", "3": "Smooth muscle is present; the neurons are missing.\n\n**Would be correct if** the question asked about **visceral myopathy** (rare).", "4": "Mucus does not explain failure to pass meconium here.\n\n**Would be correct if** the baby had **meconium ileus** from **cystic fibrosis** (thick meconium)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0111', 'Physiology', 'Gastrointestinal system', 'Migrating motor complex', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Between meals, bursts of strong contractions sweep from the stomach to the ileum about every 90 minutes, clearing debris and bacteria. Which hormone triggers them, and which antibiotic mimics it?', '["Gastrin; metronidazole", "CCK; amoxicillin", "Secretin; ciprofloxacin", "Somatostatin; vancomycin", "Motilin; erythromycin"]', 0, 4, 'The **migrating motor complex (MMC)** is a fasting pattern of strong contractions ("housekeeper") every **~90 minutes**, clearing undigested material and limiting **small bowel bacterial overgrowth**. It is triggered by **motilin** from M cells in the duodenum. Eating stops it. **Erythromycin** is a **motilin agonist** and is used as a prokinetic in **gastroparesis**.

## Gut motility patterns
| Pattern | When | Purpose |
|---|---|---|
| **MMC** | **Fasting** | **Housekeeping** |
| Segmentation | Fed, small intestine | Mixing |
| Peristalsis | Fed | Propulsion |
| Mass movements | Few times daily, colon (gastrocolic reflex) | Move faeces to rectum |

> Fasting housekeeper wave = MMC = motilin; erythromycin mimics it.', '{"0": "Gastrin drives acid secretion, not the MMC; metronidazole is not prokinetic.\n\n**Would be correct if** the question asked about the **fed** stimulation of acid.", "1": "CCK slows gastric emptying and works after meals.\n\n**Would be correct if** the question asked which hormone **slows gastric emptying** after a fatty meal.", "2": "Secretin acts on the pancreas; ciprofloxacin is not a motilin agonist.\n\n**Would be correct if** the question asked about duodenal **acid neutralisation**.", "3": "Somatostatin generally inhibits gut function. Its analogue octreotide does stimulate MMC-like activity, but motilin is the classic trigger.\n\n**Would be correct if** the question asked which hormone **inhibits** most GI secretions."}'),
  ('PHS-0112', 'Physiology', 'Gastrointestinal system', 'Iron absorption', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Where and in which form is dietary non-haem iron mainly absorbed?', '["Terminal ileum, bound to intrinsic factor", "Jejunum, as Fe3+ through GLUT5", "Colon, as Fe2+ by bacteria", "Duodenum, as Fe2+ via DMT1 after reduction by duodenal cytochrome b", "Stomach, as Fe3+"]', 3, 3, 'Non-haem iron is mostly **Fe3+** in food. Gastric acid and **vitamin C** keep it soluble. At the **duodenal** brush border, **duodenal cytochrome b (Dcytb)** reduces it to **Fe2+**, which enters through **DMT1**. It leaves through **ferroportin** on the basolateral side (with hephaestin re-oxidising it to Fe3+) and binds **transferrin**. **Hepcidin** from the liver degrades ferroportin, limiting absorption.

```flow
Dietary Fe3+ (soluble in acid; vitamin C helps)
Dcytb reduces Fe3+ → Fe2+ (duodenum)
DMT1 carries Fe2+ into enterocyte
Stored as ferritin or exported via ferroportin
Hephaestin: Fe2+ → Fe3+ → transferrin
Hepcidin ↓ ferroportin (high in inflammation; low in haemochromatosis)
```

| Factor | Effect on iron absorption |
|---|---|
| Vitamin C, acid, haem iron | ↑ |
| Phytates, tannins (tea), PPIs, antacids | ↓ |
| **Hepcidin** (inflammation) | **↓** → anaemia of chronic disease |
| HFE mutation (low hepcidin) | ↑ → haemochromatosis |

> Iron: duodenum, Fe2+, DMT1 in; ferroportin out; hepcidin is the brake.', '{"0": "Intrinsic factor and the terminal ileum are for **vitamin B12**.\n\n**Would be correct if** the question asked about **B12** absorption.", "1": "GLUT5 carries **fructose**, not iron; iron enters as Fe2+.\n\n**Would be correct if** the question asked how **fructose** is absorbed.", "2": "The colon absorbs little iron.\n\n**Would be correct if** the question asked where **water and Na+** are finally absorbed, or where **vitamin K** is made by bacteria.", "4": "The stomach keeps iron soluble but does not absorb much.\n\n**Would be correct if** the question asked which organ provides the **acid** that aids iron absorption."}'),
  ('PHS-0113', 'Physiology', 'Gastrointestinal system', 'Bilirubin metabolism', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A healthy 20-year-old student notices mild yellow eyes after fasting during exams. Unconjugated bilirubin is mildly raised; liver enzymes and haemoglobin are normal. Which step of bilirubin handling is reduced?', '["Breakdown of haem to biliverdin", "Secretion of conjugated bilirubin into bile by MRP2", "Conversion of bilirubin to urobilinogen by gut bacteria", "Conjugation with glucuronic acid by UDP-glucuronosyltransferase", "Binding of bilirubin to albumin"]', 3, 3, 'This is **Gilbert syndrome**: mildly reduced **UDP-glucuronosyltransferase (UGT1A1)** activity. Hepatocytes conjugate bilirubin with **glucuronic acid** more slowly, so **unconjugated** bilirubin rises mildly with **fasting, stress, illness or exercise**. It is harmless.

```flow
Haem → biliverdin (haem oxygenase) → unconjugated bilirubin
Carried by albumin to liver
Conjugated with glucuronic acid (UGT1A1) ← reduced in Gilbert, absent in Crigler-Najjar I
Secreted into bile (MRP2) ← defective in Dubin-Johnson
Gut bacteria → urobilinogen → stercobilin (stool) / urobilin (urine)
```

## Inherited hyperbilirubinaemias
| Condition | Defect | Bilirubin |
|---|---|---|
| **Gilbert** | **Mildly ↓ UGT1A1** | Unconjugated, mild |
| Crigler-Najjar I | **Absent** UGT1A1 | Unconjugated, severe (kernicterus) |
| Crigler-Najjar II | Severely ↓ UGT1A1 | Unconjugated; responds to phenobarbital |
| **Dubin-Johnson** | **MRP2** (canalicular export) | Conjugated; **black liver** |
| Rotor | Storage defect (OATP1B) | Conjugated; normal liver colour |

> Mild unconjugated jaundice with fasting = Gilbert = slower glucuronidation.', '{"0": "Haem breakdown increases in **haemolysis**, which would lower Hb or raise reticulocytes.\n\n**Would be correct if** the student had **haemolytic anaemia** (raised LDH, reticulocytes).", "1": "MRP2 defects raise **conjugated** bilirubin.\n\n**Would be correct if** the patient had **Dubin-Johnson syndrome** with conjugated hyperbilirubinaemia and a dark liver.", "2": "Problems after excretion into the gut do not raise serum unconjugated bilirubin.\n\n**Would be correct if** the question asked why **antibiotics** reduce urinary urobilinogen.", "4": "Albumin binding is reduced by drugs such as **sulfonamides** in neonates, risking kernicterus.\n\n**Would be correct if** the question asked why **sulfonamides** are avoided in newborns."}'),
  ('PHS-0114', 'Physiology', 'Gastrointestinal system', 'Fat absorption and chylomicrons', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'After absorption into the enterocyte, how do long-chain fatty acids reach the systemic circulation?', '["Re-esterified into triglycerides, packaged into chylomicrons, and secreted into lacteals (lymph)", "Absorbed directly into portal blood bound to albumin", "Packaged into VLDL and sent to the liver via the portal vein", "Carried by HDL into portal capillaries", "Diffuse as free fatty acids into the portal vein"]', 0, 0, 'In the enterocyte, long-chain fatty acids and monoglycerides are **re-esterified to triglycerides** in the smooth ER. With cholesterol esters, phospholipids and **apolipoprotein B-48**, they form **chylomicrons**. These are too large for capillaries, so they enter **lacteals** (lymph), reach the **thoracic duct** and join venous blood. **Medium-chain** triglycerides are different: they enter **portal blood** directly.

```flow
Micelles deliver fatty acids + monoglycerides to enterocyte
Re-esterified to triglyceride (smooth ER)
Packaged with apoB-48 into chylomicrons (Golgi)
Exocytosed into lacteals → thoracic duct → left subclavian vein
```

| Fat type | Route |
|---|---|
| **Long-chain fatty acids** | **Chylomicrons → lymph** |
| Medium-chain (MCT oil) | Portal vein (no micelles or chylomicrons needed) |

**Abetalipoproteinaemia** (no MTP): chylomicrons cannot form → fat malabsorption, acanthocytes, vitamin E deficiency.

> Long-chain fats leave in chylomicrons via lymph.', '{"1": "Only **short and medium-chain** fatty acids go directly to portal blood.\n\n**Would be correct if** the fat were **medium-chain triglyceride** oil used in malabsorption.", "2": "VLDL is made by the **liver**, not the enterocyte.\n\n**Would be correct if** the question asked how the **liver** exports triglycerides it has made.", "3": "HDL collects cholesterol from tissues; it does not carry dietary fat out of the gut.\n\n**Would be correct if** the question asked about **reverse cholesterol transport**.", "4": "Long-chain fatty acids are re-esterified, not released free into the portal vein.\n\n**Would be correct if** the question asked about **short-chain** fatty acids made by colonic bacteria."}'),
  ('PHS-0115', 'Physiology', 'Gastrointestinal system', 'Protein digestion', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which enzyme starts the activation cascade of pancreatic proteases in the duodenum?', '["Enterokinase (enteropeptidase) from the brush border, activating trypsinogen", "Pepsin from the stomach, activating chymotrypsinogen", "Trypsin from the pancreas, activating enterokinase", "Lipase, activating procarboxypeptidase", "Amylase, activating trypsinogen"]', 0, 0, 'Pancreatic proteases are secreted as inactive **zymogens** to protect the pancreas. **Enterokinase (enteropeptidase)** on the **duodenal brush border** converts **trypsinogen → trypsin**. Trypsin then activates more trypsinogen, chymotrypsinogen, proelastase, procarboxypeptidase and prophospholipase A2.

```flow
Enterokinase (brush border) → trypsinogen → trypsin
Trypsin activates:
- more trypsinogen (autocatalysis)
- chymotrypsinogen → chymotrypsin
- procarboxypeptidase → carboxypeptidase
- proelastase → elastase
```

| Protection against autodigestion | |
|---|---|
| Zymogens | Inactive until duodenum |
| **SPINK1** (trypsin inhibitor) | Blocks early trypsin in pancreas |
| PRSS1 gain-of-function | Hereditary pancreatitis |

Products: amino acids, di- and tripeptides (absorbed by **PepT1** with H+), then broken down inside cells.

> Enterokinase lights the fuse; trypsin activates the rest.', '{"1": "Pepsin digests protein in the stomach; it does not activate pancreatic zymogens.\n\n**Would be correct if** the question asked which enzyme **starts protein digestion in the stomach** (pepsinogen activated by acid).", "2": "Trypsin activates other zymogens, but enterokinase is the first step; trypsin does not activate enterokinase.\n\n**Would be correct if** the question asked which enzyme activates **chymotrypsinogen**.", "3": "Lipase digests fat and does not activate proteases.\n\n**Would be correct if** the question asked which enzyme needs **colipase** to work.", "4": "Amylase digests starch.\n\n**Would be correct if** the question asked which enzyme is raised in **acute pancreatitis** along with lipase."}'),
  ('PHS-0116', 'Physiology', 'Gastrointestinal system', 'Saliva', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Compared with plasma, what is the composition of saliva at low flow rates, and why?', '["Isotonic, same as plasma, because ducts are permeable to water", "Hypertonic, because ducts remove water", "Isotonic, high Cl- and low HCO3-", "Acidic, because acinar cells secrete H+", "Hypotonic, low Na+ and Cl-, high K+ and HCO3-, because ducts reabsorb NaCl and secrete K+ with little water"]', 0, 4, '**Acinar cells** make an **isotonic** plasma-like fluid. The **ducts** are relatively **water-impermeable**; they **reabsorb Na+ and Cl-** and **secrete K+ and HCO3-**. Saliva becomes **hypotonic**. At **low flow**, ducts have more time, so saliva is most hypotonic; at **high flow** it gets closer to plasma (but still hypotonic). **Aldosterone** increases ductal Na+ reabsorption and K+ secretion.

## Saliva vs plasma
| Ion | Saliva |
|---|---|
| Na+ | ↓ |
| Cl- | ↓ |
| **K+** | **↑** |
| **HCO3-** | **↑** |
| Osmolarity | **Hypotonic** |

Control: **parasympathetic** (CN VII and IX) increases secretion strongly; **sympathetic** also stimulates (small volume, protein-rich). **Atropine** gives dry mouth.

> Saliva: hypotonic, high K+ and HCO3-; ducts take NaCl back without water.', '{"0": "Salivary ducts are relatively water-impermeable, so saliva is **hypotonic**.\n\n**Would be correct if** the question asked about the **primary acinar fluid** before ductal changes.", "1": "Salivary ducts take back salt, not water, so saliva becomes dilute, not concentrated.\n\n**Would be correct if** the question asked about **urine** in the collecting duct with high ADH, where water is removed and urine becomes hypertonic.", "2": "Saliva is hypotonic and rich in HCO3-.\n\n**Would be correct if** the question asked about **pancreatic juice at low flow rates**, which is isotonic with more Cl- and less HCO3-.", "3": "Saliva is alkaline-leaning and **rich** in HCO3-, which protects teeth and buffers acid.\n\n**Would be correct if** the question asked about **gastric juice**, made acidic by parietal cell H+ secretion."}'),
  ('PHS-0117', 'Physiology', 'Gastrointestinal system', 'Gastric emptying', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which meal leaves the stomach most slowly?', '["Isotonic saline", "A high-fat meal", "A carbohydrate-rich liquid meal", "Plain water", "A protein-rich liquid meal"]', 1, 1, '**Fat** in the duodenum releases **CCK** and triggers the **enterogastric reflex**, slowing gastric emptying the most. This allows time for emulsification and digestion. **Acid** (via secretin and neural reflexes) and **hypertonic** contents also slow emptying.

## Speed of gastric emptying
| Contents | Emptying |
|---|---|
| Isotonic liquids, water | **Fastest** |
| Carbohydrate | Fast |
| Protein | Slower |
| **Fat** | **Slowest** |

| Factor that slows emptying | Mechanism |
|---|---|
| **Fat** | **CCK**, GIP |
| Acid in duodenum | Secretin, enterogastric reflex |
| Hypertonic chyme | Osmoreceptors |
| Vagotomy, diabetes | Neural damage (**gastroparesis**) |

> Fat empties slowest, through CCK.', '{"0": "Isotonic saline empties very quickly.\n\n**Would be correct if** the question asked which empties **fastest**.", "2": "Carbohydrate liquids empty fairly fast.\n\n**Would be correct if** the question asked which nutrient empties **faster than protein or fat**.", "3": "Water empties fastest of all.\n\n**Would be correct if** the question asked which drink is emptied **almost immediately**.", "4": "Protein empties more slowly than carbohydrate but faster than fat.\n\n**Would be correct if** the options did not include fat."}'),
  ('PHS-0118', 'Physiology', 'Gastrointestinal system', 'Somatostatin', 'easy', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A patient with a VIPoma has profuse watery diarrhoea. Octreotide controls it. Which hormone does octreotide mimic, and what is that hormone''s general action in the gut?', '["Secretin; stimulates pancreatic HCO3-", "Motilin; stimulates migrating motor complexes", "Somatostatin; inhibits almost all GI secretions and hormones", "CCK; stimulates gallbladder contraction", "VIP; stimulates intestinal secretion"]', 2, 2, '**Somatostatin** (from **D cells** in the stomach, duodenum and pancreatic islets) is the gut''s **universal inhibitor**: it reduces gastrin, secretin, CCK, VIP, insulin, glucagon, growth hormone, acid and pancreatic secretion, gallbladder contraction and splanchnic blood flow. **Octreotide** is a long-acting analogue used for **VIPoma, carcinoid syndrome, acromegaly** and **variceal bleeding**.

| Octreotide use | Reason |
|---|---|
| **VIPoma** (watery diarrhoea, hypokalaemia, achlorhydria) | ↓ VIP |
| Carcinoid syndrome | ↓ serotonin release |
| Acromegaly | ↓ growth hormone |
| Variceal bleeding | ↓ splanchnic flow |
| Side effect | **Gallstones** (↓ CCK) |

> Somatostatin turns the gut down; octreotide copies it.', '{"0": "Secretin stimulates pancreatic HCO3- and would not stop the diarrhoea.\n\n**Would be correct if** the question asked which hormone **neutralises duodenal acid**.", "1": "Motilin increases fasting motility; it would not reduce secretion.\n\n**Would be correct if** the drug were **erythromycin** used for gastroparesis.", "3": "CCK stimulates gallbladder and pancreatic enzymes.\n\n**Would be correct if** the question asked about **biliary colic** after fatty meals.", "4": "VIP causes the diarrhoea; octreotide reduces it.\n\n**Would be correct if** the question asked which hormone the **tumour** secretes."}'),
  ('PHS-0119', 'Physiology', 'Gastrointestinal system', 'Calcium absorption', 'moderate', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman with chronic kidney disease has low plasma Ca2+ and high phosphate. Her intestinal Ca2+ absorption is reduced. Which step explains this?', '["Reduced 25-hydroxylation of vitamin D in the liver", "Reduced 1α-hydroxylation of vitamin D in the kidney, so less calbindin is made in the duodenum", "Excess PTH blocking Ca2+ absorption", "Loss of intrinsic factor", "Excess calcitonin from the thyroid"]', 1, 1, 'Active **Ca2+ absorption** occurs mainly in the **duodenum** and depends on **calcitriol (1,25-(OH)2 D3)**, which induces **TRPV6** channels and **calbindin-D9k**. Calcitriol is made in the **kidney** by **1α-hydroxylase** (proximal tubule), stimulated by PTH and low phosphate. In **CKD**, loss of renal mass and high phosphate (FGF23) reduce 1α-hydroxylase, so calcitriol falls, Ca2+ absorption falls and **secondary hyperparathyroidism** develops.

```flow
Skin (UVB) or diet → vitamin D3
Liver: 25-hydroxylase → 25-(OH) D (storage form, measured)
Kidney: 1α-hydroxylase → 1,25-(OH)2 D (active) ← ↑ PTH, ↓ phosphate; ↓ FGF23, CKD
Duodenum: TRPV6, calbindin → ↑ Ca2+ (and phosphate) absorption
```

> CKD → no 1α-hydroxylase → low calcitriol → poor Ca2+ absorption.', '{"0": "Liver 25-hydroxylation is usually preserved in CKD.\n\n**Would be correct if** the patient had **severe liver failure** or took enzyme-inducing drugs.", "2": "PTH **increases** Ca2+ absorption indirectly by raising calcitriol.\n\n**Would be correct if** the question asked which hormone **stimulates 1α-hydroxylase**.", "3": "Intrinsic factor is for **B12**, not calcium.\n\n**Would be correct if** the patient had **pernicious anaemia**.", "4": "Calcitonin lowers bone resorption and has little effect on gut Ca2+ in humans.\n\n**Would be correct if** the question asked about a hormone that **inhibits osteoclasts** and is a marker of **medullary thyroid cancer**."}'),
  ('PHS-0120', 'Physiology', 'Gastrointestinal system', 'Gastrocolic reflex and defecation', 'easy', 'BRS Physiology Ch. 6; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A toddler often needs to pass stool shortly after breakfast. Which reflex explains this?', '["Enterogastric reflex: duodenal distension slows gastric emptying", "Vagovagal reflex: receptive relaxation of the stomach", "Ileogastric reflex: ileal distension slows the stomach", "Gastrocolic reflex: stomach distension triggers colonic mass movements", "Rectosphincteric reflex alone, without colonic activity"]', 3, 3, 'The **gastrocolic reflex**: food entering the stomach increases **colonic motility** and **mass movements**, pushing faeces into the rectum. Rectal distension then triggers the **rectosphincteric reflex** (internal anal sphincter relaxes), and defecation occurs if the **external sphincter** (voluntary, pudendal nerve) is relaxed. It is strong in infants and is mediated by neural pathways and gastrin and CCK.

## GI reflexes
| Reflex | Trigger | Effect |
|---|---|---|
| **Gastrocolic** | **Stomach filling** | **↑ Colonic mass movements** |
| Enterogastric | Duodenal acid, fat, distension | ↓ Gastric emptying and acid |
| Receptive relaxation (vagovagal) | Swallowing | Fundus relaxes (NO, VIP) |
| Ileogastric | Ileal distension | ↓ Gastric motility |
| Rectosphincteric | Rectal distension | Internal anal sphincter relaxes |

> Eat → gastrocolic reflex → urge to defecate.', '{"0": "The enterogastric reflex **slows** the stomach; it does not cause the urge to defecate.\n\n**Would be correct if** the question asked why a **fatty or acidic** meal empties slowly from the stomach.", "1": "Receptive relaxation lets the stomach accept food without a rise in pressure.\n\n**Would be correct if** the question asked why gastric pressure stays low as the stomach **fills**.", "2": "The ileogastric reflex slows gastric motility when the ileum is distended.\n\n**Would be correct if** the question asked about **ileal** distension effects on the stomach.", "4": "The rectosphincteric reflex follows the mass movement; it does not start colonic activity after a meal.\n\n**Would be correct if** the question asked what happens when **stool enters the rectum**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Gastrointestinal system'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0101' AND 'PHS-0120';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
