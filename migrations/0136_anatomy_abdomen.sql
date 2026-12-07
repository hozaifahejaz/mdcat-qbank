-- PGET Paper I and FCPS Part 1: Anatomy, Abdomen, 20 questions (ANA-0061 to ANA-0080).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0061', 'Anatomy', 'Abdomen', 'Appendicitis and referred pain', 'easy', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A 19-year-old man has had pain for 12 hours. It began as a dull ache around the umbilicus and has now moved to the right iliac fossa, where it is sharp and worse on coughing. Why did the pain start around the umbilicus?', '["The appendix lies directly behind the umbilicus in most people", "The ilioinguinal nerve carries pain from the appendix to the umbilicus", "The pain comes from the parietal peritoneum, which is supplied by the vagus", "The umbilical vein drains the appendix and carries the pain", "Visceral pain from the inflamed appendix (a midgut organ) enters the T10 cord segment, which supplies the skin around the umbilicus"]', 0, 4, 'Appendicitis pain has **two stages**, because two different kinds of nerve are involved.

## Two stages of appendix pain
```flow
Early: appendix wall stretched and inflamed
Visceral pain fibres run with sympathetic nerves (lesser splanchnic) to T10
Felt as a dull, poorly localised ache around the umbilicus (T10 dermatome)
Later: inflammation reaches the parietal peritoneum in the right iliac fossa
Parietal peritoneum is supplied by somatic nerves (T11, T12, L1)
Felt as sharp, well localised pain at McBurney''s point, worse on moving and coughing
```

## Where gut pain is felt
| Gut region | Examples | Segments | Visceral pain felt at |
|---|---|---|---|
| Foregut | Stomach, duodenum, gallbladder | T5 to T9 | Epigastrium |
| **Midgut** | **Small bowel, appendix**, right colon | **T10, T11** | **Umbilicus** |
| Hindgut | Left colon, rectum (upper) | T12, L1 | Suprapubic area |

## McBurney''s point
Junction of the **lateral third and medial two-thirds** of a line from the **anterior superior iliac spine to the umbilicus**: the usual surface marking of the base of the appendix.

> Visceral pain is felt in the midline by gut origin; parietal pain is felt where the organ actually lies.', '{"0": "The appendix usually lies in the **right iliac fossa**, most often behind the caecum (retrocaecal). It is not behind the umbilicus.\n\n**Would be correct if** the question asked about a **Meckel''s diverticulum** or a loop of small bowel lying near the umbilicus.", "1": "The ilioinguinal nerve (L1) supplies the skin of the groin and upper scrotum or labium majus. It carries no visceral pain.\n\n**Would be correct if** the question asked which nerve may be cut in an appendix **incision too low and medial**, leaving numbness of the groin and a weak inguinal canal.", "2": "The parietal peritoneum of the abdominal wall is supplied by **somatic** nerves (lower intercostal, subcostal and L1), not the vagus. It gives **sharp, localised** pain, which is the second stage.\n\n**Would be correct if** the question asked why the pain later becomes **sharp and localised to the right iliac fossa**.", "3": "The umbilical vein closes after birth to become the ligamentum teres. Veins do not carry pain.\n\n**Would be correct if** the question asked which fetal vessel becomes the **round ligament of the liver**."}'),
  ('ANA-0062', 'Anatomy', 'Abdomen', 'Inguinal hernia', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'At operation for a right inguinal hernia in a 25-year-old man, the sac is found to enter the inguinal canal lateral to the inferior epigastric vessels and runs down into the scrotum. What type of hernia is this, and what is its usual cause?', '["Direct inguinal hernia, from a weak posterior wall of the canal", "Indirect inguinal hernia, from a patent processus vaginalis", "Femoral hernia, through the femoral ring", "Direct inguinal hernia, from a patent processus vaginalis", "Indirect inguinal hernia, from a weak conjoint tendon"]', 1, 1, 'A sac **lateral to the inferior epigastric vessels** has come through the **deep inguinal ring**: an **indirect** inguinal hernia.

## Telling the hernias apart
| Feature | **Indirect inguinal** | Direct inguinal | Femoral |
|---|---|---|---|
| Way in | **Deep ring**, then along the canal | Through the **posterior wall** (Hesselbach''s triangle) | Femoral ring, into femoral canal |
| Relation to inferior epigastric vessels | **Lateral** | Medial | Below the inguinal ligament |
| Neck relation to pubic tubercle | Above and medial | Above and medial | **Below and lateral** |
| Cause | **Patent processus vaginalis** (congenital) | Weak abdominal wall (acquired) | Wide femoral ring |
| Into the scrotum | **Often** | Rarely | No |
| Typical patient | **Young** men, children | Older men | Women |

## Hesselbach''s (inguinal) triangle
- **Lateral**: inferior epigastric vessels
- **Medial**: lateral edge of rectus abdominis
- **Below**: inguinal ligament

```flow
? Where does the neck of the sac lie? | Lateral to inferior epigastric vessels: indirect | Medial, inside Hesselbach''s triangle: direct | Below the inguinal ligament, lateral to the pubic tubercle: femoral
```

> **MD''s don''t LIe**: Medial = Direct, Lateral = Indirect.', '{"0": "A direct hernia pushes through Hesselbach''s triangle, **medial** to the inferior epigastric vessels, and rarely reaches the scrotum.\n\n**Would be correct if** the sac bulged forward **medial** to the inferior epigastric vessels in an **older man** with chronic cough or straining.", "2": "A femoral hernia passes **below** the inguinal ligament, through the femoral ring medial to the femoral vein. It does not enter the inguinal canal or scrotum.\n\n**Would be correct if** the lump lay **below and lateral to the pubic tubercle**, as in an older woman with a small, often strangulated lump.", "3": "This mixes the two types: a direct hernia is **acquired**, through a weak wall, and is not caused by a patent processus vaginalis.\n\n**Would be correct if** the question asked what causes a **congenital hydrocele** in a baby (also a patent processus vaginalis), or if the sac were indirect.", "4": "The type is right but the cause is wrong. Weakness of the conjoint tendon and posterior wall leads to a **direct** hernia.\n\n**Would be correct if** the question asked why a **direct** hernia develops in an older man."}'),
  ('ANA-0063', 'Anatomy', 'Abdomen', 'Epiploic foramen and Pringle manoeuvre', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'During liver surgery there is heavy bleeding from the cut surface of the liver. The surgeon puts a finger into the epiploic (omental) foramen and squeezes the free edge of the lesser omentum between finger and thumb. Which structures are being compressed?', '["Inferior vena cava, aorta and right renal artery", "Hepatic artery proper, portal vein and common bile duct", "Splenic artery, splenic vein and tail of pancreas", "Hepatic veins and the inferior vena cava", "Left gastric artery, left gastric vein and vagal trunks"]', 1, 1, 'Squeezing the free edge of the lesser omentum is the **Pringle manoeuvre**. It controls inflow to the liver.

## Free edge of the lesser omentum (hepatoduodenal ligament)
| Position in the ligament | Structure |
|---|---|
| Front, on the right | **Common bile duct** |
| Front, on the left | **Hepatic artery proper** |
| Behind both | **Portal vein** |

Mnemonic **DAVe**: Duct, Artery, Vein, from right to left and front to back.

## Boundaries of the epiploic foramen (entrance to the lesser sac)
| Boundary | Structure |
|---|---|
| Front | Free edge of the lesser omentum (with the portal triad) |
| Back | **Inferior vena cava** |
| Above | Caudate lobe of the liver |
| Below | First part of the duodenum |

## Using the manoeuvre
```flow
Clamp the hepatoduodenal ligament
? Bleeding stops? | Yes: bleeding comes from the hepatic artery or portal vein, which can be repaired | No: bleeding comes from the hepatic veins or IVC (behind the clamp), which need other control
```

> Finger in the epiploic foramen: portal triad in front, IVC behind.', '{"0": "The IVC lies **behind** the epiploic foramen, so the finger is in front of it and does not compress it. The aorta and renal artery are further away.\n\n**Would be correct if** the question asked which large vein forms the **posterior wall** of the epiploic foramen.", "2": "The splenic vessels and the tail of the pancreas lie in the **splenorenal ligament**, on the far left.\n\n**Would be correct if** the question asked which ligament is clamped or divided during a **splenectomy**.", "3": "The hepatic veins drain the liver into the IVC **above and behind** the liver, outside the lesser omentum. This is why bleeding that continues after a Pringle manoeuvre suggests hepatic vein or IVC injury.\n\n**Would be correct if** the question asked which vessels are **not** controlled by the Pringle manoeuvre.", "4": "The left gastric vessels run along the lesser curvature in the **lesser omentum**, but near the stomach, not at the free edge.\n\n**Would be correct if** the question asked which vessels lie between the layers of the lesser omentum along the **lesser curvature** of the stomach."}'),
  ('ANA-0064', 'Anatomy', 'Abdomen', 'Posterior duodenal ulcer', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A man with a long history of peptic ulcer vomits a large amount of fresh blood. Endoscopy shows a deep ulcer in the posterior wall of the first part of the duodenum. Which artery has the ulcer most likely eroded?', '["Splenic artery", "Left gastric artery", "Gastroduodenal artery", "Superior mesenteric artery", "Right gastric artery"]', 2, 2, 'The **gastroduodenal artery** runs down **behind the first part of the duodenum**, so a deep **posterior** duodenal ulcer can eat into it and bleed heavily.

## Arteries behind ulcers, by site
| Ulcer site | Artery at risk |
|---|---|
| **Posterior wall, 1st part of duodenum** | **Gastroduodenal artery** |
| Posterior wall of stomach, into lesser sac | **Splenic artery** (along upper border of pancreas) |
| Lesser curvature of stomach | **Left gastric artery** |
| Anterior wall of duodenum | Usually **perforates** (free air, peritonitis) rather than bleeds |

## Where the gastroduodenal artery comes from
```flow
Coeliac trunk
Common hepatic artery
Gastroduodenal artery (behind the 1st part of the duodenum)
? Divides into | Right gastro-omental artery | Superior pancreaticoduodenal arteries
```

> Posterior ulcers bleed (gastroduodenal artery); anterior ulcers perforate.', '{"0": "The splenic artery runs along the **upper border of the pancreas**, behind the stomach.\n\n**Would be correct if** the ulcer were on the **posterior wall of the stomach** and had perforated into the lesser sac.", "1": "The left gastric artery runs along the **upper part of the lesser curvature** of the stomach.\n\n**Would be correct if** the bleeding ulcer were high on the **lesser curvature** of the stomach.", "3": "The SMA leaves the aorta behind the neck of the pancreas and crosses **in front of the third part** of the duodenum, far from the first part.\n\n**Would be correct if** the question asked which artery can **compress the third part of the duodenum** after rapid weight loss.", "4": "The right gastric artery runs along the **lower lesser curvature** near the pylorus and is small. It does not lie behind the duodenum.\n\n**Would be correct if** the ulcer were on the **lesser curvature close to the pylorus**."}'),
  ('ANA-0065', 'Anatomy', 'Abdomen', 'Calot''s triangle and the cystic artery', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'During laparoscopic removal of the gallbladder, the surgeon must find and clip the cystic artery before dividing it. In which triangle is the cystic artery normally found, and from which artery does it usually arise?', '["Hesselbach''s triangle; usually from the inferior epigastric artery", "Cystohepatic triangle (Calot''s); usually from the gastroduodenal artery", "Triangle of Petit; usually from the left hepatic artery", "Cystohepatic triangle (Calot''s); usually from the superior mesenteric artery", "Cystohepatic triangle (Calot''s); usually from the right hepatic artery"]', 0, 4, 'The **cystic artery** is usually a branch of the **right hepatic artery** and runs through **Calot''s (cystohepatic) triangle** to reach the gallbladder.

## Calot''s (cystohepatic) triangle
| Side | Structure |
|---|---|
| Medial | **Common hepatic duct** |
| Below | **Cystic duct** |
| Above | **Inferior (visceral) surface of the liver** |

**Contents**: the **cystic artery**, often the **right hepatic artery**, and the cystic lymph node (of Lund).

## Safe steps before cutting
```flow
Open the peritoneum over Calot''s triangle
Clear fat until only two structures enter the gallbladder
Confirm: cystic duct and cystic artery (the critical view of safety)
Clip and divide
```

## Pitfalls
- The **right hepatic artery** may loop close to the gallbladder and be mistaken for the cystic artery.
- The cystic artery can arise from the left hepatic, common hepatic or gastroduodenal artery.

> Calot''s triangle: common hepatic duct, cystic duct, liver. The artery inside is usually from the right hepatic.', '{"0": "Hesselbach''s triangle lies on the inside of the lower anterior abdominal wall and is where **direct inguinal hernias** pass.\n\n**Would be correct if** the question asked about the area bounded by the inferior epigastric vessels, rectus abdominis and inguinal ligament.", "1": "The triangle is right, but the cystic artery only uncommonly comes from the gastroduodenal artery.\n\n**Would be correct if** the question asked about a known **variant** in which the cystic artery runs up from below, in front of the common bile duct.", "2": "The lumbar triangle of Petit lies on the back, between latissimus dorsi, the external oblique and the iliac crest. It is a rare site of hernia.\n\n**Would be correct if** the question asked where a **lumbar hernia** may occur.", "3": "The triangle is right, but the SMA supplies the midgut and is not a usual source of the cystic artery.\n\n**Would be correct if** the question asked about an **aberrant right hepatic artery**, which arises from the SMA in about 15% of people and runs behind the portal vein."}'),
  ('ANA-0066', 'Anatomy', 'Abdomen', 'Portal hypertension and portosystemic anastomoses', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A man with liver cirrhosis vomits a large amount of blood from varices at the lower end of the oesophagus. Which veins join at this site to link the portal and systemic circulations?', '["Superior rectal vein (portal) and middle rectal vein (systemic)", "Paraumbilical veins (portal) and superficial epigastric veins (systemic)", "Splenic vein (portal) and left renal vein (systemic)", "Left gastric vein (portal) and oesophageal tributaries of the azygos vein (systemic)", "Right gastric vein (portal) and right internal thoracic vein (systemic)"]', 3, 3, 'In **portal hypertension** blood cannot pass easily through the liver, so it takes **detours** where portal and systemic veins meet. These channels swell into **varices**.

## Portosystemic anastomoses
| Site | Portal side | Systemic side | Result |
|---|---|---|---|
| **Lower oesophagus** | **Left gastric vein** | **Oesophageal veins → azygos** | **Oesophageal varices** (can bleed massively) |
| Anal canal | Superior rectal vein | Middle and inferior rectal veins | Anorectal varices |
| Umbilicus | **Paraumbilical veins** (along ligamentum teres) | Superficial epigastric veins | **Caput medusae** |
| Retroperitoneum | Colic veins | Lumbar and renal veins | Retroperitoneal varices |

## How varices form
```flow
Cirrhosis scars the liver
Resistance to portal flow rises (portal pressure above about 10 mmHg)
Blood is diverted through portosystemic connections
Thin-walled submucosal veins of the lower oesophagus swell
Varices rupture: heavy haematemesis
```

## Treatment ideas from anatomy
- **TIPS**: a stent from a hepatic vein to a branch of the portal vein inside the liver.
- **Surgical shunts**: portacaval, or **splenorenal** (splenic vein to left renal vein).

> Oesophageal varices = left gastric vein meets the azygos system.', '{"0": "The superior and middle rectal veins meet in the **anal canal and rectum**, giving anorectal varices, not oesophageal bleeding.\n\n**Would be correct if** the patient had **bleeding from the rectum** due to anorectal varices in portal hypertension.", "1": "Paraumbilical and superficial epigastric veins meet at the **umbilicus**, forming caput medusae. They rarely bleed.\n\n**Would be correct if** the question asked about **dilated veins radiating from the umbilicus**.", "2": "This is not a natural anastomosis. It is the **splenorenal (Warren) shunt**, made by a surgeon to lower portal pressure.\n\n**Would be correct if** the question asked which veins are joined in a **surgical splenorenal shunt**.", "4": "The right gastric vein drains directly into the portal vein near the pylorus, and the internal thoracic vein lies on the inside of the front chest wall. They do not meet at the oesophagus.\n\n**Would be correct if** the question asked which vein drains the **pyloric part of the lesser curvature**."}'),
  ('ANA-0067', 'Anatomy', 'Abdomen', 'Left varicocele and the testicular veins', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A 58-year-old man notices a new ''bag of worms'' swelling in the left side of his scrotum that does not empty when he lies down. He also has blood in his urine. What is the anatomical link between these two findings?', '["The left testicular vein drains directly into the inferior vena cava", "The left testicular artery arises from the left renal artery", "Lymph from the left testis drains to the superficial inguinal nodes", "The left ureter compresses the left testicular vein at the pelvic brim", "The left testicular vein drains into the left renal vein, which a left kidney tumour can block"]', 0, 4, 'The **left testicular vein** ends in the **left renal vein**, at a right angle. A **left renal tumour** growing into the renal vein blocks this outflow, so the pampiniform plexus swells.

## Why varicoceles are commoner on the left
| Feature | Left testicular vein | Right testicular vein |
|---|---|---|
| Ends in | **Left renal vein** | **Inferior vena cava** |
| Angle of entry | **Right angle** (more resistance) | Oblique |
| Length | Longer | Shorter |
| Other | Left renal vein can be squeezed between the **SMA and aorta** | No such compression |

## Red flags in a varicocele
```flow
? Does the varicocele empty on lying down? | Yes: usually a simple (primary) varicocele | No, or sudden onset in an older man: look for a renal tumour blocking the renal vein (ultrasound or CT of the kidney)
```

## The pampiniform plexus
- A network of veins around the testicular artery in the spermatic cord.
- Cools arterial blood going to the testis (important for sperm production).

> New left varicocele in an older man with haematuria: think left renal cell carcinoma.', '{"0": "That is the **right** testicular vein. A left varicocele from IVC obstruction is unusual.\n\n**Would be correct if** the question asked where the **right** testicular vein drains, and why right varicoceles are less common.", "1": "The testicular arteries arise directly from the **abdominal aorta** just below the renal arteries. An artery would not explain a venous swelling.\n\n**Would be correct if** the question asked where the testicular arteries arise: the **aorta at about L2**.", "2": "Lymph from the testis drains to the **para-aortic (lumbar) nodes** at about L1 to L2, following the testicular vessels. The **scrotal skin** drains to the superficial inguinal nodes.\n\n**Would be correct if** the question asked about lymph from the **scrotal skin**, for example in scrotal skin cancer.", "3": "The ureter is crossed by the testicular vessels higher up, on psoas, but it does not compress them.\n\n**Would be correct if** the question asked which vessels **cross in front of the ureter** in the abdomen: the gonadal vessels."}'),
  ('ANA-0068', 'Anatomy', 'Abdomen', 'Splenic injury', 'easy', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A motorcyclist hits the handlebars with the left side of his lower chest. He has fractures of the left 9th to 11th ribs, a fast pulse, low blood pressure, and pain at the tip of his left shoulder. Which organ is most likely injured?', '["Left kidney", "Pancreas", "Stomach", "Spleen", "Left lobe of the liver"]', 3, 3, 'The **spleen** lies in the left upper quadrant under the **9th, 10th and 11th ribs**, so fractures of these ribs often tear it. It is very vascular, so it bleeds heavily.

## Surface anatomy of the spleen: odd numbers
| Feature | Value |
|---|---|
| Size | About **1 × 3 × 5 inches** |
| Weight | About **7 oz** (around 150 g) |
| Lies under | Ribs **9 to 11** |
| Long axis | Along the **10th rib** |

## Why the shoulder hurts (Kehr''s sign)
```flow
Blood from the spleen collects under the left dome of the diaphragm
Irritates the diaphragmatic peritoneum
Pain fibres travel in the phrenic nerve (C3 to C5)
Felt at the tip of the left shoulder
```

## Signs of splenic injury
- Left upper quadrant pain and tenderness
- Left shoulder tip pain (**Kehr''s sign**)
- Shock from internal bleeding

> Left lower ribs + shock + left shoulder tip pain = ruptured spleen.', '{"0": "The left kidney lies behind, at the level of the **11th and 12th ribs**. Injury usually causes **flank pain and blood in the urine**.\n\n**Would be correct if** the patient had a blow to the **left loin** with **haematuria**.", "1": "The pancreas lies deep, across L1 to L2. It is injured by a **direct blow to the upper abdomen** crushing it against the spine, as with a handlebar in the epigastrium.\n\n**Would be correct if** a child hit the handlebars with the **midline of the upper abdomen** and later had raised amylase and back pain.", "2": "The stomach is mobile and less often torn by rib fractures. A tear would leak gas and gastric contents, giving peritonitis.\n\n**Would be correct if** the X-ray showed **free gas under the diaphragm** after injury.", "4": "The liver lies mainly on the **right**, under the right lower ribs.\n\n**Would be correct if** the **right** lower ribs were broken and the pain spread to the **right** shoulder."}'),
  ('ANA-0069', 'Anatomy', 'Abdomen', 'Ureteric stones', 'easy', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A man has sudden severe colicky pain going from his right loin to his groin. Imaging shows a stone stuck in the ureter. At which of these points is a stone most likely to lodge?', '["Where the ureter passes behind the duodenum", "Halfway down the ureter on the psoas muscle", "Inside the renal calyces of the upper pole", "Where the ureter crosses the pelvic brim over the iliac vessels", "In the prostatic urethra"]', 3, 3, 'The ureter has **three narrow points** where stones commonly stick.

## Narrowings of the ureter
| Site | Why narrow |
|---|---|
| **Pelviureteric junction** | Renal pelvis tapers into the ureter |
| **Pelvic brim** | Ureter bends over the **common iliac artery** at its bifurcation |
| **Vesicoureteric junction** | Ureter runs obliquely through the **bladder wall** (narrowest) |

## Pain follows the stone (loin to groin)
```flow
Stone at the pelviureteric junction: loin pain (T11, T12)
Stone in the middle ureter: pain spreads to the iliac fossa and groin (L1)
Stone at the vesicoureteric junction: pain in the testis or labium, urgency and frequency
```

## Relations worth knowing
- On **psoas**, crossed in front by the **gonadal vessels**.
- In the pelvis, in women, the **uterine artery crosses above it** ("water under the bridge"), a risk in hysterectomy.

> PUJ, pelvic brim, VUJ: three places stones stick.', '{"0": "The ureter does not run behind the duodenum in a way that narrows it. The second part of the duodenum lies in front of the **right renal hilum**.\n\n**Would be correct if** the question asked which part of the gut lies in front of the **right kidney''s hilum**.", "1": "The middle part of the ureter on psoas is wide enough for most stones to pass.\n\n**Would be correct if** the question asked which structures **cross in front** of the ureter on psoas: the gonadal vessels.", "2": "Stones form in the calyces, but a stone sitting there usually gives little colic. Colic comes from a stone moving down and stretching the ureter.\n\n**Would be correct if** the question asked where **staghorn calculi** form, filling the pelvis and calyces.", "4": "The prostatic urethra is below the bladder. A stone there is rare and causes difficulty passing urine rather than loin-to-groin pain.\n\n**Would be correct if** the question asked where a stone that has passed the bladder might stop: the **external urethral meatus** or membranous urethra."}'),
  ('ANA-0070', 'Anatomy', 'Abdomen', 'Meckel''s diverticulum', 'easy', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A 2-year-old boy passes a large amount of dark red blood from the rectum. He has no pain. A technetium scan shows a small spot of gastric tissue in the lower right abdomen. Where is this lesion found, and what is it a remnant of?', '["On the jejunum near the duodenojejunal flexure; remnant of the urachus", "On the caecum; remnant of the processus vaginalis", "On the ileum about 2 feet from the ileocaecal junction; remnant of the vitelline (yolk) duct", "On the ileum, on its mesenteric border; remnant of the umbilical vein", "On the sigmoid colon; remnant of the allantois"]', 2, 2, 'This is a bleeding **Meckel''s diverticulum**: a pouch of ileum left behind when the **vitelline (yolk) duct** fails to close. **Acid from ectopic gastric lining** ulcerates the nearby ileum, which bleeds.

## Rule of 2s
| Fact | Value |
|---|---|
| Found in | About **2%** of people |
| Distance | About **2 feet** from the ileocaecal junction |
| Length | About **2 inches** |
| Ectopic tissue | **2 types**: gastric and pancreatic |
| Age at presentation | Often before **2 years** |
| Sex | About **2 times** more common in boys |

## Position
- On the **antimesenteric** border of the ileum (opposite the mesentery).
- May be joined to the umbilicus by a fibrous band or fistula.

## How it can present
```flow
? Presentation | Painless rectal bleeding in a toddler: ulcer from gastric tissue | Pain in the right iliac fossa: diverticulitis, mimics appendicitis | Obstruction: volvulus round a band, or intussusception
```

> Technetium scan lights up the gastric lining in a Meckel''s diverticulum.', '{"0": "The urachus joins the **bladder** to the umbilicus. A patent urachus leaks **urine** from the umbilicus.\n\n**Would be correct if** a baby had **urine leaking from the umbilicus**.", "1": "A patent processus vaginalis causes an **indirect inguinal hernia** or hydrocele, not a gut pouch.\n\n**Would be correct if** the question asked about a **congenital inguinal hernia** or hydrocele in a boy.", "3": "The site is ileum, but a Meckel''s diverticulum lies on the **antimesenteric** border, and the umbilical vein becomes the ligamentum teres.\n\n**Would be correct if** the question asked what the **left umbilical vein** becomes after birth: the round ligament of the liver.", "4": "The allantois becomes the urachus, connected to the bladder. The sigmoid colon is a site of acquired diverticula in older adults.\n\n**Would be correct if** an older adult had **left-sided diverticular disease** of the sigmoid colon."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0071', 'Anatomy', 'Abdomen', 'Superior mesenteric artery syndrome', 'hard', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A young woman who has lost a lot of weight quickly after a major illness has bloating and bile-stained vomiting after meals. A barium study shows the duodenum widely dilated up to a sharp cut-off where it crosses the midline. What is compressing the duodenum?', '["Superior mesenteric artery pressing the third part of the duodenum against the aorta", "Coeliac trunk pressing the first part of the duodenum", "Inferior mesenteric artery pressing the fourth part of the duodenum", "Head of the pancreas pressing the second part of the duodenum", "Gastroduodenal artery pressing the first part of the duodenum"]', 0, 0, 'The **third (horizontal) part of the duodenum** crosses the midline at **L3**, lying in the angle between the **superior mesenteric artery in front** and the **aorta behind**. If the fat cushion in this angle is lost (rapid weight loss), the angle narrows and squeezes the duodenum: **SMA syndrome**.

## The vascular ''nutcracker'' in the midline
| Squeezed between SMA and aorta | Result |
|---|---|
| **Third part of the duodenum** | **SMA syndrome**: obstruction, bile-stained vomiting |
| **Left renal vein** | **Nutcracker syndrome**: haematuria, left flank pain, left varicocele |

## Parts of the duodenum
| Part | Level | Key relation |
|---|---|---|
| 1st (superior) | L1 | Gastroduodenal artery behind |
| 2nd (descending) | L1 to L3 | Major duodenal papilla (bile and pancreatic ducts) |
| **3rd (horizontal)** | **L3** | **SMA and SMV in front, aorta and IVC behind** |
| 4th (ascending) | L2 to L3 | Duodenojejunal flexure, held by the suspensory ligament (of Treitz) |

```flow
Rapid weight loss (illness, burns, eating disorder, spinal surgery)
Loss of fat around the SMA
Angle between SMA and aorta narrows (normally 25 to 60 degrees)
Third part of the duodenum compressed
Dilated stomach and proximal duodenum, bilious vomiting
```

> SMA in front, aorta behind: third part of the duodenum and left renal vein sit in between.', '{"1": "The coeliac trunk arises at **T12** above the pancreas and does not lie across the duodenum.\n\n**Would be correct if** the question asked about **median arcuate ligament syndrome**, where the diaphragm''s arcuate ligament compresses the coeliac trunk, causing pain after meals.", "2": "The IMA arises at **L3** but passes down and to the left, away from the duodenum.\n\n**Would be correct if** the question asked which artery supplies the **hindgut** (distal third of transverse colon to upper anal canal).", "3": "The head of the pancreas sits in the C-shaped curve of the duodenum. A mass there (tumour or **annular pancreas**) can obstruct the **second** part.\n\n**Would be correct if** a newborn had bilious vomiting from a **ring of pancreas around the second part** of the duodenum (annular pancreas).", "4": "The gastroduodenal artery lies behind the first part. It is a bleeding risk in posterior ulcers, not a cause of obstruction.\n\n**Would be correct if** the question asked which artery bleeds from a **posterior duodenal ulcer**."}'),
  ('ANA-0072', 'Anatomy', 'Abdomen', 'Retrocaecal appendix and the psoas sign', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A woman with suspected appendicitis has little tenderness at McBurney''s point, but she feels pain in the right lower abdomen when she lies on her left side and her right hip is extended. What does this suggest about the position of her appendix?', '["Pelvic, lying on the obturator internus", "Retrocaecal, lying on the right psoas muscle", "Pre-ileal, in front of the terminal ileum", "Subhepatic, below the liver", "Left-sided, because of malrotation of the gut"]', 1, 1, 'Extending the hip **stretches the psoas**. If an inflamed appendix lies **behind the caecum** on the psoas, stretching the muscle causes pain: the **psoas sign**.

## Positions of the appendix and their clues
| Position | How common | Clue |
|---|---|---|
| **Retrocaecal** | **Most common** (about 65%) | **Psoas sign**; tenderness in the flank; less guarding in front |
| Pelvic | Second most common | **Obturator sign** (pain on internal rotation of the flexed hip); tender on rectal exam; urinary or bowel symptoms |
| Pre- or post-ileal | Uncommon | Diarrhoea, central pain |
| Subhepatic | Rare (e.g. in pregnancy or malrotation) | Right upper quadrant pain |

## The two muscle signs
```flow
? Which test hurts? | Hip extension (psoas stretch): appendix on psoas (retrocaecal) | Internal rotation of the flexed hip (obturator stretch): appendix in the pelvis on obturator internus
```

## Finding the appendix at surgery
Follow the **taeniae coli** of the caecum: all three meet at the **base of the appendix**.

> Psoas sign = retrocaecal; obturator sign = pelvic.', '{"0": "A pelvic appendix gives the **obturator** sign, pain when the flexed hip is rotated inwards, and tenderness on rectal examination.\n\n**Would be correct if** the pain were provoked by **internal rotation of the flexed right hip**.", "2": "A pre-ileal appendix lies in front of the ileum and does not touch psoas, so the psoas sign is not typical.\n\n**Would be correct if** the question asked about an appendix lying **in front of the terminal ileum**, which may give diarrhoea from irritating the bowel.", "3": "A subhepatic appendix gives pain in the right upper quadrant and can mimic gallbladder disease.\n\n**Would be correct if** the patient were in **late pregnancy**, when the enlarged uterus pushes the appendix upwards.", "4": "Left-sided appendicitis occurs in **situs inversus** or malrotation and gives left iliac fossa pain.\n\n**Would be correct if** imaging showed the **caecum on the left** side of the abdomen."}'),
  ('ANA-0073', 'Anatomy', 'Abdomen', 'Rectus sheath and the arcuate line', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'An elderly woman on blood thinners coughs violently and develops a painful tender lump in the lower right abdominal wall below the umbilicus. Ultrasound shows a haematoma that has spread freely behind the rectus abdominis below the umbilicus. Why can blood spread behind the muscle at this level?', '["Below the arcuate line, the anterior wall of the rectus sheath is missing", "The linea alba is absent below the umbilicus", "Below the arcuate line, the posterior wall of the rectus sheath is missing and only transversalis fascia lies behind the muscle", "The tendinous intersections are only found below the umbilicus", "The superior epigastric artery runs behind the rectus only below the umbilicus"]', 2, 2, 'Bleeding from the **inferior epigastric artery** (often in people on anticoagulants who cough hard) causes a **rectus sheath haematoma**. Below the **arcuate line**, there is no posterior sheath, so blood can spread freely behind the muscle.

## Layers of the rectus sheath
| Level | Anterior wall | Posterior wall |
|---|---|---|
| **Above the arcuate line** | External oblique + front half of internal oblique aponeurosis | Back half of internal oblique + transversus abdominis aponeurosis |
| **Below the arcuate line** | **All three aponeuroses** (external oblique, internal oblique, transversus) | **None**: rectus lies on **transversalis fascia** |

The **arcuate line** lies about **midway between the umbilicus and the pubic symphysis**.

## Contents of the rectus sheath
- Rectus abdominis (and pyramidalis)
- **Superior** and **inferior epigastric** vessels
- Ventral rami of **T7 to T12**

## Why the haematoma behaves differently
```flow
? Where does the epigastric artery bleed? | Above the arcuate line: the tendinous intersections and posterior sheath keep the haematoma small and confined | Below the arcuate line: blood spreads behind the muscle and can track into the pelvis
```

> Below the arcuate line everything goes in front; behind lies only transversalis fascia.', '{"0": "It is the **posterior** wall that is missing below the arcuate line. The anterior wall is complete, with all three aponeuroses.\n\n**Would be correct if** the question asked which layer of the rectus sheath **thickens** below the arcuate line: the anterior layer, which receives all three aponeuroses.", "1": "The linea alba runs all the way from the xiphoid process to the pubic symphysis.\n\n**Would be correct if** the question asked about the **narrowing** of the linea alba below the umbilicus, where it becomes very thin.", "3": "The tendinous intersections (usually three) are **above or at** the umbilicus, and they are attached to the **anterior** sheath only.\n\n**Would be correct if** the question asked why a haematoma **above the umbilicus** stays confined to one segment.", "4": "The superior epigastric artery runs behind the rectus in the **upper** part and anastomoses with the inferior epigastric near the umbilicus.\n\n**Would be correct if** the question asked which vessel from the **internal thoracic artery** runs inside the upper rectus sheath."}'),
  ('ANA-0074', 'Anatomy', 'Abdomen', 'Hepatorenal pouch (Morison''s pouch)', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A man is stabbed in the upper abdomen and lies on his back. A FAST ultrasound scan is done. In which space does free intraperitoneal fluid in the upper abdomen collect first when the patient is lying flat?', '["Rectovesical pouch", "Left subphrenic space", "Lesser sac (omental bursa)", "Hepatorenal pouch (Morison''s pouch), between the liver and the right kidney", "Left paracolic gutter"]', 3, 3, 'When a patient lies **flat on the back**, the **hepatorenal pouch** is the **lowest part of the upper abdominal cavity**, so fluid collects there.

## Where fluid collects
| Position | Lowest space |
|---|---|
| **Lying flat (supine)** | **Hepatorenal pouch** (upper abdomen); rectovesical or rectouterine pouch (whole cavity) |
| Upright | **Rectovesical pouch** (men), **rectouterine pouch of Douglas** (women) |

## Boundaries of the hepatorenal pouch
- **Front**: visceral surface of the right lobe of the liver and gallbladder
- **Back**: right kidney and right suprarenal gland
- Connects with the **lesser sac** (through the epiploic foramen), and the **right paracolic gutter** down to the pelvis

## FAST scan views
```flow
Right upper quadrant: hepatorenal pouch
Left upper quadrant: splenorenal space
Pelvis: rectovesical or rectouterine pouch
Subxiphoid: pericardium
```

> Lying flat, upper abdominal fluid runs to Morison''s pouch.', '{"0": "The rectovesical pouch is the lowest point of the peritoneal cavity in an **upright** man.\n\n**Would be correct if** the question asked where fluid collects in a **standing or sitting** male patient.", "1": "The left subphrenic space lies above the spleen and stomach. It is higher than the hepatorenal pouch when supine.\n\n**Would be correct if** the question asked where a **subphrenic abscess** after splenectomy is likely to form.", "2": "The lesser sac lies behind the stomach. Fluid collects there from a **posterior gastric ulcer** or **pancreatitis** (pseudocyst).\n\n**Would be correct if** the question asked where fluid collects in **acute pancreatitis** or a perforated ulcer on the back wall of the stomach.", "4": "The left paracolic gutter is partly blocked above by the **phrenicocolic ligament**, so fluid does not easily pass up it.\n\n**Would be correct if** the question asked which gutter is **cut off** from the left subphrenic space by the phrenicocolic ligament."}'),
  ('ANA-0075', 'Anatomy', 'Abdomen', 'Transpyloric plane', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'On a CT scan, a radiologist uses the transpyloric plane, a horizontal line halfway between the jugular notch and the pubic symphysis. At what vertebral level does this plane lie, and which of these is found at that level?', '["T10; the oesophageal opening of the diaphragm", "L3; the umbilicus", "L4; the bifurcation of the aorta", "T12; the aortic opening of the diaphragm", "L1; the hila of the kidneys and the neck of the pancreas"]', 0, 4, 'The **transpyloric plane** lies at **L1**, halfway between the jugular notch and the upper border of the pubic symphysis, about a hand''s breadth below the xiphisternal joint.

## What lies on the transpyloric plane (L1)
- **Pylorus** of the stomach (in the supine body)
- **Neck of the pancreas**
- **Hila of the kidneys** (left a little higher)
- First part of the duodenum, duodenojejunal flexure
- Origin of the **superior mesenteric artery**
- Fundus of the gallbladder (at the 9th costal cartilage)
- End of the spinal cord (conus medullaris, L1 to L2)

## Other vertebral levels in the abdomen
| Level | Landmark |
|---|---|
| T8 | IVC opening of the diaphragm |
| T10 | Oesophageal opening |
| T12 | Aortic opening; coeliac trunk |
| **L1** | **Transpyloric plane** |
| L3 | Subcostal plane; IMA origin; umbilicus is about L3 to L4 |
| **L4** | **Aortic bifurcation**; highest point of the iliac crests (supracristal plane) |

> L1 transpyloric: pylorus, pancreas neck, kidney hila, SMA origin, end of the cord.', '{"0": "T10 is the level of the **oesophageal opening** of the diaphragm, above the transpyloric plane.\n\n**Would be correct if** the question asked where the **oesophagus and vagal trunks** pass through the diaphragm.", "1": "The umbilicus usually lies at **L3 to L4**, well below the transpyloric plane.\n\n**Would be correct if** the question asked for the **subcostal plane** (lowest point of the 10th costal cartilages), which lies at **L3**, or the usual level of the umbilicus in a slim adult.", "2": "The aorta divides at **L4**, about the level of the iliac crests (supracristal plane).\n\n**Would be correct if** the question asked which plane is used to find the **L4 spinous process** for a lumbar puncture.", "3": "The aorta passes behind the median arcuate ligament at **T12**, a level above the transpyloric plane.\n\n**Would be correct if** the question asked where the **aorta, thoracic duct and azygos vein** pass through the diaphragm."}'),
  ('ANA-0076', 'Anatomy', 'Abdomen', 'Colonic watershed areas', 'hard', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A 75-year-old man with heart failure becomes hypotensive after surgery. The next day he has left-sided abdominal pain and bloody diarrhoea. Colonoscopy shows ischaemic colitis. Which part of the colon is most at risk, and why?', '["Splenic flexure, the watershed between the superior and inferior mesenteric artery territories", "Caecum, because it is supplied only by the appendicular artery", "Ascending colon, because it is retroperitoneal", "Sigmoid colon, because it has the longest mesentery", "Hepatic flexure, the watershed between the coeliac trunk and superior mesenteric artery"]', 0, 0, 'When blood pressure falls, the parts of the colon at the **edges of two arterial territories** (watershed areas) suffer first, because each artery only just reaches them.

## Arterial supply of the colon
| Segment | Artery | Gut region |
|---|---|---|
| Caecum to proximal 2/3 of transverse colon | **Superior mesenteric** (ileocolic, right colic, middle colic) | Midgut |
| Distal 1/3 of transverse colon to upper rectum | **Inferior mesenteric** (left colic, sigmoid, superior rectal) | Hindgut |

## Watershed areas
| Site | Between |
|---|---|
| **Splenic flexure (Griffiths'' point)** | Middle colic (SMA) and left colic (IMA); marginal artery may be weak or absent |
| Rectosigmoid (Sudeck''s point) | Last sigmoid artery and superior rectal artery |

## How low-flow ischaemia develops
```flow
Low blood pressure (shock, heart failure, surgery)
Poor flow at the far ends of the SMA and IMA
Mucosa at the splenic flexure becomes ischaemic
Left-sided pain and bloody diarrhoea
```

## Marginal artery
A continuous arterial arcade along the inner border of the colon, joining all colic branches. Where it is thin, as at the splenic flexure, collateral flow is poor.

> Splenic flexure: midgut meets hindgut, SMA meets IMA.', '{"1": "The caecum is supplied by the **ileocolic** artery (anterior and posterior caecal branches), not only the appendicular artery. Right-sided ischaemia does occur but is less typical.\n\n**Would be correct if** the question asked which artery is **blocked in appendicitis with gangrene**: the appendicular artery, an end artery.", "2": "Being retroperitoneal does not reduce blood supply. The ascending colon is supplied well by the right colic and ileocolic arteries.\n\n**Would be correct if** the question asked which part of the colon can be **mobilised by cutting along the paracolic gutter** (line of Toldt) because it is fixed to the back wall.", "3": "The sigmoid''s long mesentery makes it prone to **twisting** (volvulus), not to watershed ischaemia.\n\n**Would be correct if** the patient had sudden distension with a **''coffee bean''** sign on X-ray: sigmoid volvulus.", "4": "The hepatic flexure is entirely within the **SMA** territory, not a junction with the coeliac trunk.\n\n**Would be correct if** the question asked where the **foregut meets the midgut**: in the second part of the duodenum, just below the major papilla."}'),
  ('ANA-0077', 'Anatomy', 'Abdomen', 'Abdominal aortic aneurysm', 'easy', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A 70-year-old smoker has a pulsatile, expansile mass felt in the epigastrium, above the umbilicus. At what vertebral level does the abdominal aorta divide into the common iliac arteries, and where does this lie on the surface?', '["L1, at the transpyloric plane", "L4, about at the level of the umbilicus and the highest points of the iliac crests", "T12, at the xiphoid process", "S2, at the posterior superior iliac spines", "L2, at the tips of the ninth costal cartilages"]', 1, 1, 'The **abdominal aorta** enters at **T12** and divides at **L4**, which is roughly at the level of the **umbilicus** and the **supracristal plane** (top of the iliac crests).

## Main branches of the abdominal aorta
| Level | Branch |
|---|---|
| T12 | **Coeliac trunk** |
| L1 | **Superior mesenteric artery**; renal arteries (L1 to L2) |
| L2 | Gonadal arteries |
| L3 | **Inferior mesenteric artery** |
| **L4** | **Bifurcation** into common iliac arteries |

## Feeling an aneurysm
```flow
Most aneurysms start below the renal arteries (infrarenal)
They lie above the bifurcation, so between L2 and L4
A pulsatile, expansile mass is felt above and slightly left of the umbilicus
? Size | Under 5.5 cm with no symptoms: ultrasound surveillance | 5.5 cm or more, fast growth or pain: repair
```

> Aorta divides at L4, around the umbilicus: an aneurysm is felt above it.', '{"0": "L1 is the transpyloric plane, where the **SMA** and the renal arteries arise.\n\n**Would be correct if** the question asked where the **superior mesenteric artery** leaves the aorta.", "2": "T12 is where the aorta **enters** the abdomen through the aortic opening and gives off the coeliac trunk.\n\n**Would be correct if** the question asked where the **coeliac trunk** arises.", "3": "S2 is the level of the **posterior superior iliac spines** and the end of the dural sac, below the bifurcation.\n\n**Would be correct if** the question asked where the **dural sac (subarachnoid space)** ends.", "4": "L2 is where the **gonadal** arteries usually arise.\n\n**Would be correct if** the question asked the level of origin of the **testicular or ovarian arteries**."}'),
  ('ANA-0078', 'Anatomy', 'Abdomen', 'Kidney relations and nephrectomy', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'During an open operation on the left kidney through the loin, the surgeon removes part of the 12th rib for access. Afterwards the patient has a pneumothorax. Why?', '["The lower lobe of the lung lies behind the kidney", "The diaphragm is absent behind the left kidney", "The costodiaphragmatic recess of the pleura extends below the medial part of the 12th rib", "The left kidney lies in the thoracic cavity", "The 12th rib is joined to the lung by the pulmonary ligament"]', 2, 2, 'Behind the upper part of the kidney, the **pleura (costodiaphragmatic recess)** reaches down to, and medially below, the **12th rib**. Removing or cutting near the 12th rib can open the pleura and cause a **pneumothorax**.

## Posterior relations of the kidneys
| Relation | Notes |
|---|---|
| **Diaphragm** | Upper part; separates the kidney from the **pleura** |
| **12th rib** | Crosses the left kidney (11th and 12th ribs on the left) |
| Psoas major, quadratus lumborum, transversus abdominis | Muscle bed |
| **Subcostal (T12), iliohypogastric and ilioinguinal (L1) nerves** | Run behind the lower pole |

## Anterior relations
| Left kidney | Right kidney |
|---|---|
| Stomach, spleen, pancreas (tail), splenic vessels, jejunum, descending colon | Liver, **2nd part of duodenum**, hepatic flexure, small intestine |

## Why loin surgery risks the pleura
```flow
Pleura reaches the 12th rib in the paravertebral line
Diaphragm is thin there (and may have a gap, the lumbocostal triangle)
Removing the 12th rib or cutting high in the loin opens the pleural recess
Air enters: pneumothorax
```

> The pleura dips below the 12th rib near the spine: watch it in loin incisions.', '{"0": "The **lung** does not reach so low behind the kidney; only the **pleural recess** does. That is why a pneumothorax can happen without lung injury.\n\n**Would be correct if** the operation were higher, through the **10th or 11th intercostal space** in the paravertebral region.", "1": "The diaphragm lies behind the upper part of both kidneys. A defect (lumbocostal triangle) may exist, but it is not absent.\n\n**Would be correct if** the question asked about a **Bochdalek hernia**, a congenital posterolateral defect in the diaphragm, more common on the left.", "3": "Both kidneys are **retroperitoneal** in the abdomen. They are only partly covered by the lower ribs.\n\n**Would be correct if** the question asked about a rare **intrathoracic kidney** pushed up through a diaphragmatic defect.", "4": "The pulmonary ligament is a fold of pleura below the lung root, inside the chest. It does not attach to the 12th rib.\n\n**Would be correct if** the question asked which fold of pleura lies **below the hilum of the lung**."}'),
  ('ANA-0079', 'Anatomy', 'Abdomen', 'Vagal supply of the stomach', 'moderate', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'Many years ago, a man had both vagal trunks cut at the lower end of the oesophagus to treat a peptic ulcer, without any drainage procedure. Afterwards he had fullness and vomiting after meals. Why?', '["The vagus also supplies the motor fibres to the stomach and pylorus, so the stomach empties poorly", "The vagus carries sympathetic fibres that close the pylorus", "Cutting the vagus increases acid secretion", "The vagus supplies the lower oesophageal sphincter only, which now stays closed", "The vagus carries pain from the stomach, so ulcers go unnoticed"]', 0, 0, 'The vagus does more than drive acid secretion. It also supplies the **motor fibres to the stomach wall** and helps the **pylorus relax**. Cutting both trunks (**truncal vagotomy**) lowers acid but leaves a stomach that **empties poorly**, so a **drainage procedure** (pyloroplasty or gastrojejunostomy) was added.

## The vagal trunks at the oesophageal opening (T10)
| Trunk | Formed mainly by | Main branches |
|---|---|---|
| **Anterior** | **Left vagus** | Hepatic branch, **nerves of Latarjet** to the stomach, branch to the pylorus |
| **Posterior** | **Right vagus** | Coeliac branch, gastric branches |

Memory aid: **LARP** (Left Anterior, Right Posterior), because the gut rotates during development.

## Types of vagotomy
| Operation | Cuts | Gastric emptying | Needs drainage? |
|---|---|---|---|
| Truncal | Both trunks | Poor | **Yes** |
| Selective | Gastric branches only | Poor | Yes |
| Highly selective (proximal) | Branches to the body and fundus only; spares the **''crow''s foot''** to the antrum and pylorus | Normal | No |

> Cut the vagus and acid falls, but the stomach stops emptying.', '{"1": "The vagus is **parasympathetic**. Sympathetic fibres reach the stomach with the arteries from the coeliac plexus and tend to tighten the pylorus.\n\n**Would be correct if** the question asked which nerves carry **vasoconstrictor** and **pain** fibres to the stomach: sympathetic fibres from T6 to T9 via the greater splanchnic nerve.", "2": "Cutting the vagus **reduces** acid secretion, which was the purpose of the operation.\n\n**Would be correct if** the question asked about the effect of **stimulating** the vagus (or gastrin), which increases acid output.", "3": "The vagus supplies the whole stomach and gut to the midgut, not only the sphincter. After vagotomy the lower oesophageal sphincter is not the cause of poor emptying.\n\n**Would be correct if** the question asked about **achalasia**, where the lower oesophageal sphincter fails to relax due to loss of the myenteric plexus.", "4": "Stomach pain travels with **sympathetic** fibres to T6 to T9, not the vagus. Ulcers do not become painless after vagotomy.\n\n**Would be correct if** the question asked which nerves carry **reflex** afferents such as nausea and stretch from the stomach."}'),
  ('ANA-0080', 'Anatomy', 'Abdomen', 'Gallbladder surface marking and Murphy''s sign', 'easy', 'BRS Gross Anatomy Ch. 5; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (abdomen)', 'A doctor examines a woman with acute cholecystitis. She presses below the right costal margin at the point where the gallbladder lies, and the patient stops breathing in sharply because of pain. Where is this point?', '["Where the lateral border of the right rectus abdominis meets the costal margin, at the 9th costal cartilage", "At the right midclavicular line in the 5th intercostal space", "Two-thirds of the way along a line from the umbilicus to the right ASIS", "Just below the xiphoid process in the midline", "In the right loin at the angle between the 12th rib and the spine"]', 0, 0, 'The **fundus of the gallbladder** lies where the **lateral border of the right rectus abdominis** (the linea semilunaris) meets the **right costal margin**, at the tip of the **9th costal cartilage**.

## Murphy''s sign
```flow
Fingers placed at the gallbladder point below the right costal margin
Patient breathes in deeply
Diaphragm pushes the liver and inflamed gallbladder down onto the fingers
Pain makes the patient stop breathing in (positive Murphy''s sign)
? Check the left side | Same test on the left is painless: the sign is positive | Pain on both sides: the sign is not specific
```

## Gallbladder pain
| Stage | Felt in | Nerves |
|---|---|---|
| Biliary colic (visceral) | Epigastrium, right upper quadrant | Sympathetic, T6 to T9 |
| Inflamed fundus touching the abdominal wall | Right upper quadrant, sharply | Somatic (lower intercostals) |
| Irritation of the diaphragm | **Right shoulder tip** or below the scapula | Phrenic (C3 to C5) |

> Gallbladder fundus: tip of the right 9th costal cartilage, where rectus meets the rib margin.', '{"1": "This is the area of the **apex beat** on the left, and on the right it overlies the lung and liver above the gallbladder.\n\n**Would be correct if** the question asked where the **mitral valve** is best heard (on the left).", "2": "This describes **McBurney''s point**, the surface marking of the base of the appendix.\n\n**Would be correct if** the patient had **appendicitis** with tenderness in the right iliac fossa.", "3": "The area below the xiphoid is the epigastrium, where foregut pain such as **peptic ulcer** or early biliary colic is felt.\n\n**Would be correct if** the question asked where **visceral pain** from the stomach or duodenum is felt.", "4": "The renal angle is tender in **kidney infection** (pyelonephritis), not gallbladder disease.\n\n**Would be correct if** the patient had **fever and loin pain** from an infected right kidney."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Abdomen'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0061' AND 'ANA-0080';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 80) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 80);
