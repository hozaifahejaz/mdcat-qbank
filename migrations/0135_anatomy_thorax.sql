-- PGET Paper I and FCPS Part 1: Anatomy, Thorax, 20 questions (ANA-0041 to ANA-0060).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0041', 'Anatomy', 'Thorax', 'Intercostal space and chest drain', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A doctor is inserting a needle into the chest to drain a pleural effusion. She is taught to pass the needle just above the upper border of the rib below, rather than just below the rib above. Why?', '["The pleura is thinnest just above each rib", "The internal thoracic artery runs along the upper border of each rib", "The intercostal vein, artery and nerve run along the lower border of each rib", "The intercostal muscles are absent just above each rib", "The lung does not reach the lower part of each space"]', 2, 2, 'The **main intercostal vessels and nerve** run in the **costal groove** on the **lower border** of each rib, between the internal and innermost intercostal muscles.

## Order in the costal groove, top to bottom: **VAN**
| | Structure |
|---|---|
| **V** | Posterior intercostal **V**ein (highest) |
| **A** | Posterior intercostal **A**rtery |
| **N** | Intercostal **N**erve (lowest, least protected) |

So a needle passed **just above the rib below** keeps away from the main bundle. Small collateral branches run along the upper border of the rib below, but they are much smaller.

## Safe triangle for a chest drain
- Front: lateral edge of **pectoralis major**
- Back: anterior edge of **latissimus dorsi**
- Below: a line at the level of the **nipple** (5th intercostal space)
- Apex: just below the axilla

> Go **over the top of the rib**: the vein, artery and nerve hide under the rib above.', '{"0": "The parietal pleura has much the same thickness across the space. Needle position is chosen to avoid the **vessels and nerve**, not because of the pleura.\n\n**Would be correct if** the question asked which layer gives **sharp, well-localised pain** when the needle passes through (the parietal pleura, supplied by intercostal nerves).", "1": "The internal thoracic artery runs **vertically** about 1 cm lateral to the edge of the sternum, behind the costal cartilages. It does not run along the ribs.\n\n**Would be correct if** the question asked which artery is at risk with a needle placed **close to the sternum**, as in a pericardial tap through a parasternal approach.", "3": "All three intercostal muscle layers fill the whole space. The needle passes through them wherever it goes in.\n\n**Would be correct if** the question asked which muscle layer is **missing in front**, where the external intercostal is replaced by the external intercostal membrane.", "4": "The lung fills the whole space at the level of the drain, moving with breathing.\n\n**Would be correct if** the question asked about the **costodiaphragmatic recess**, the low part of the pleural cavity that the lung does not fill in quiet breathing, where fluid collects."}'),
  ('ANA-0042', 'Anatomy', 'Thorax', 'Inhaled foreign body', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 3-year-old boy suddenly coughs and chokes while eating peanuts. Two days later he has a fever, and the breath sounds are reduced over the lower part of one lung. In which bronchus is the peanut most likely to lodge?', '["Left main bronchus", "Left upper lobe bronchus", "Trachea, just above the carina", "Right main bronchus", "Lingular bronchus"]', 3, 3, 'An inhaled object usually enters the **right main bronchus**, and often goes on into the **right lower lobe** bronchus.

## Why the right side
| Feature | Right main bronchus | Left main bronchus |
|---|---|---|
| Width | **Wider** | Narrower |
| Length | **Shorter** (about 2.5 cm) | Longer (about 5 cm) |
| Angle | **More vertical**, nearly in line with the trachea | More horizontal, pushed aside by the aortic arch and heart |

The ridge at the bifurcation (**carina**) lies slightly to the **left** of the midline, which also tilts objects to the right.

## Which segment, by position
| Position when inhaled | Most likely site |
|---|---|
| Upright | Right **lower lobe** (posterior basal segment) |
| Lying on the back | **Superior segment of the right lower lobe**, or **posterior segment of the right upper lobe** |

> Wider, shorter, straighter: things fall into the right main bronchus.', '{"0": "The left main bronchus is narrower, longer and more horizontal, so objects enter it less often.\n\n**Would be correct if** the question asked which main bronchus passes **under the arch of the aorta** and in front of the oesophagus.", "1": "The left upper lobe bronchus is a branch off the more horizontal left main bronchus, an unlikely path.\n\n**Would be correct if** the question asked which bronchus gives off the **lingular** branch.", "2": "Small objects such as peanuts pass through the trachea into a bronchus. An object stuck in the trachea causes acute stridor and distress throughout both lungs.\n\n**Would be correct if** a **large** object completely blocked the airway and the child could not speak, breathe or cough (needing back blows and abdominal thrusts).", "4": "The lingula is part of the **left** upper lobe, reached through the narrower left bronchial tree.\n\n**Would be correct if** the question asked which part of the left lung is the counterpart of the **right middle lobe**."}'),
  ('ANA-0043', 'Anatomy', 'Thorax', 'Tension pneumothorax', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A young man is stabbed in the right chest. He is breathless, the trachea is pushed to the left, the right side is hyper-resonant with no breath sounds, and his blood pressure is falling. Before a chest drain can be set up, where should a needle be inserted to decompress the right chest?', '["Second intercostal space next to the edge of the sternum", "Seventh intercostal space in the scapular line", "Just below the xiphoid process, aiming at the left shoulder", "Tenth intercostal space in the mid-axillary line", "Second intercostal space in the midclavicular line, or fifth space just in front of the mid-axillary line"]', 0, 4, 'This is a **tension pneumothorax**: air enters the pleural space with each breath but cannot leave. Pressure builds, pushes the mediastinum to the **opposite side** and kinks the great veins, so blood pressure falls. Treatment must not wait for an X-ray.

## Needle decompression sites
| Site | Why |
|---|---|
| **2nd intercostal space, midclavicular line** | Classic site; away from the heart and internal thoracic artery |
| **4th or 5th intercostal space, just in front of the mid-axillary line** | Now preferred in adults (ATLS): the chest wall is thinner, so the needle reaches the pleura more often |

The needle passes **just above the rib below**, then a chest drain is placed in the safe triangle.

```flow
Chest injury, distress, trachea pushed away, falling blood pressure
Clinical diagnosis: tension pneumothorax
Immediate needle (or finger) decompression
Chest drain in the safe triangle
```

> Tension pneumothorax is a clinical diagnosis. Decompress first, X-ray later.', '{"0": "Next to the sternal edge, the needle can hit the **internal thoracic artery**, which runs about 1 cm lateral to the sternum.\n\n**Would be correct if** the question asked where the **internal thoracic artery** can be injured, or where it is harvested for coronary bypass.", "1": "Low and far back, the needle risks hitting the **liver or spleen** under a domed diaphragm, and it is hard to reach in a lying patient.\n\n**Would be correct if** the question asked about tapping a **pleural effusion** from behind with the patient sitting up, below the tip of the scapula.", "2": "This is the **subxiphoid approach to the pericardium**, not the pleura.\n\n**Would be correct if** he had **cardiac tamponade**: low blood pressure, raised neck veins and muffled heart sounds, with a **central** trachea.", "3": "The tenth space in the mid-axillary line lies over the **costodiaphragmatic recess**, and the needle could pass through the diaphragm into the **liver** (right) or **spleen** (left).\n\n**Would be correct if** the question asked about the **lowest level of the pleura** in the mid-axillary line (10th rib)."}'),
  ('ANA-0044', 'Anatomy', 'Thorax', 'Coronary arteries: right coronary artery', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 58-year-old man has an inferior myocardial infarction. His ECG shows ST elevation in leads II, III and aVF, and his heart rate falls to 38 per minute with complete heart block. Which artery is most likely blocked?', '["Left anterior descending artery", "Right coronary artery", "Left circumflex artery", "Left main coronary artery", "Diagonal branch of the left anterior descending artery"]', 1, 1, 'The **right coronary artery** supplies the **inferior (diaphragmatic) wall** of the heart in most people (right-dominant circulation), and also gives the arteries to the conducting system.

## Who supplies what
| Artery | Area | ECG leads |
|---|---|---|
| **Right coronary** | **Inferior wall**, right ventricle, **SA node** (about 60%), **AV node** (about 80 to 90%) | **II, III, aVF** |
| Left anterior descending | Anterior wall, front two thirds of the septum, apex | V1 to V4 |
| Left circumflex | Lateral wall | I, aVL, V5, V6 |

So an inferior infarct often comes with **bradycardia and heart block**: the AV nodal artery usually arises from the right coronary artery, at the crux of the heart.

> Inferior MI + heart block = right coronary artery (AV nodal branch).', '{"0": "The left anterior descending artery supplies the **anterior wall** and most of the septum. Blockage causes ST elevation in **V1 to V4**.\n\n**Would be correct if** the ECG showed ST elevation in the **chest leads V1 to V4** (the \"widow-maker\").", "2": "The circumflex supplies the **lateral wall**. In a left-dominant heart (about 10%), it can supply the inferior wall too, but the usual answer for inferior MI with heart block is the right coronary artery.\n\n**Would be correct if** the ST elevation were in **I, aVL, V5 and V6** (lateral MI).", "3": "A blocked left main artery causes a huge infarct of the anterior and lateral walls and often sudden death or cardiogenic shock.\n\n**Would be correct if** the ECG showed ST elevation in **aVR** with widespread ST depression and severe shock.", "4": "Diagonal branches supply part of the **anterolateral** wall.\n\n**Would be correct if** the ST elevation were limited to **I, aVL and V2** in a small anterolateral infarct."}'),
  ('ANA-0045', 'Anatomy', 'Thorax', 'Sternal angle', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A medical student is counting ribs to find the second intercostal space on a patient''s chest. She feels for a horizontal ridge on the sternum where the second costal cartilage joins it. Which other structure lies at the level of this ridge?', '["Opening for the oesophagus in the diaphragm", "Upper border of the heart''s apex", "Bifurcation of the trachea", "Origin of the coeliac trunk", "Thyroid isthmus"]', 2, 2, 'The ridge is the **sternal angle** (angle of Louis), the joint between the manubrium and the body of the sternum. It lies at the level of the **disc between T4 and T5** and marks the **2nd costal cartilage**, so it is the starting point for counting ribs.

## The plane of the sternal angle (T4/T5)
| Structure | At this level |
|---|---|
| **Trachea** | **Divides** into the two main bronchi (carina) |
| Aorta | **Arch begins and ends** |
| Azygos vein | Arches over the right lung root into the **superior vena cava** |
| Thoracic duct | **Crosses** from right to left |
| Pulmonary trunk | Divides (just below) |
| Mediastinum | Border between **superior** and **inferior** mediastinum |

> Sternal angle = 2nd rib, T4/T5, tracheal bifurcation, start and end of the aortic arch.', '{"0": "The oesophageal opening in the diaphragm lies at **T10**, much lower.\n\n**Would be correct if** the question asked about the level where the **oesophagus and the vagal trunks** pass through the diaphragm.", "1": "The apex beat is felt in the **5th intercostal space** in the midclavicular line.\n\n**Would be correct if** the question asked where to listen for the **mitral valve** or feel the apex beat.", "3": "The coeliac trunk arises from the aorta at **T12**, in the abdomen.\n\n**Would be correct if** the question asked about the level of the **aortic opening** in the diaphragm (T12) and the coeliac trunk just below it.", "4": "The thyroid isthmus lies over the **2nd to 4th tracheal rings**, in the neck.\n\n**Would be correct if** the question asked which structure lies in front of the trachea and may be divided during a **tracheostomy**."}'),
  ('ANA-0046', 'Anatomy', 'Thorax', 'Openings in the diaphragm', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'On a CT scan of the lower chest, a radiologist follows a large vessel as it passes through an opening in the central tendon of the diaphragm at the level of the eighth thoracic vertebra. Which structure passes through this opening with it?', '["Vagal trunks", "Thoracic duct", "Azygos vein", "Right phrenic nerve", "Left gastric vessels"]', 3, 3, 'The opening in the **central tendon at T8** is the **caval opening**, for the **inferior vena cava** and branches of the **right phrenic nerve**.

## The three main openings ("I 8 10 Eggs At 12")
| Level | Opening | Passes through |
|---|---|---|
| **T8** | **Caval** (central tendon) | **IVC**, **right phrenic nerve** |
| T10 | Oesophageal (right crus) | Oesophagus, **vagal trunks**, oesophageal branches of the **left gastric** vessels |
| T12 | Aortic (behind the median arcuate ligament) | Aorta, **thoracic duct**, often the **azygos vein** |

Because it is in the central tendon, the caval opening is **stretched open** when the diaphragm contracts, helping venous return during inspiration. The oesophageal opening, in muscle, is **squeezed shut**, helping prevent reflux.

> I (IVC) 8, (o)Esophagus 10, Aorta 12.', '{"0": "The vagal trunks pass with the oesophagus through the **T10** opening.\n\n**Would be correct if** the question asked which nerves pass through the diaphragm with the **oesophagus**.", "1": "The thoracic duct passes through the **aortic opening at T12**, behind the diaphragm.\n\n**Would be correct if** the question asked what accompanies the **aorta** through the diaphragm.", "2": "The azygos vein usually passes through the **aortic opening** (T12) or the right crus.\n\n**Would be correct if** the question asked which vein enters the thorax with the **aorta and thoracic duct**.", "4": "The oesophageal branches of the left gastric vessels pass with the oesophagus at **T10**. They form a portosystemic anastomosis there (oesophageal varices).\n\n**Would be correct if** the question asked which vessels at the **oesophageal opening** link the portal and systemic veins."}'),
  ('ANA-0047', 'Anatomy', 'Thorax', 'Recurrent laryngeal nerve', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 65-year-old smoker has had a hoarse voice for 2 months. Chest X-ray shows a mass in the angle between the arch of the aorta and the left pulmonary artery (the aortopulmonary window). Laryngoscopy shows the left vocal cord does not move. Why is only the left side affected?', '["The left vagus nerve ends at the level of the aortic arch", "The left recurrent laryngeal nerve hooks under the arch of the aorta, beside the ligamentum arteriosum", "The left recurrent laryngeal nerve hooks under the left subclavian artery", "The left phrenic nerve supplies the left vocal cord", "The superior laryngeal nerve runs through the aortopulmonary window"]', 1, 1, 'The two recurrent laryngeal nerves loop round different arteries:

| Nerve | Hooks round | So it can be damaged by |
|---|---|---|
| **Left** | **Arch of the aorta**, beside the ligamentum arteriosum | **Lung cancer or nodes in the aortopulmonary window**, aortic arch aneurysm, an enlarged left atrium (Ortner''s syndrome) |
| Right | **Right subclavian artery**, higher in the neck | Apical lung tumours, neck surgery |

Both then climb in the groove between the trachea and oesophagus to supply all the muscles of the larynx **except cricothyroid**. Loss of one nerve paralyses the vocal cord on that side and makes the voice **hoarse**.

> Left nerve under the aorta, right nerve under the subclavian. A mediastinal mass in the aortopulmonary window → **left** cord palsy.', '{"0": "The vagus does not end in the chest: it continues down beside the oesophagus into the abdomen. Only its **recurrent laryngeal branch** turns back at the arch.\n\n**Would be correct if** the question asked where the left vagus gives off its **recurrent laryngeal branch** (at the arch of the aorta).", "2": "It is the **right** recurrent laryngeal nerve that hooks round the subclavian artery.\n\n**Would be correct if** the question asked about the **right** recurrent laryngeal nerve, damaged by a tumour at the apex of the right lung.", "3": "The phrenic nerve supplies the **diaphragm**, not the larynx. A mass here can paralyse it too, causing a raised hemidiaphragm.\n\n**Would be correct if** the X-ray showed a **raised left hemidiaphragm** that moved paradoxically on sniffing.", "4": "The superior laryngeal nerve leaves the vagus **high in the neck**, near the hyoid bone. It supplies cricothyroid and sensation above the vocal cords.\n\n**Would be correct if** the question asked which nerve is at risk when tying the **superior thyroid artery** in thyroid surgery (weak, tired voice, unable to reach high notes)."}'),
  ('ANA-0048', 'Anatomy', 'Thorax', 'Coarctation of the aorta', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 17-year-old has high blood pressure in his arms and weak, delayed femoral pulses. Chest X-ray shows notching of the lower borders of several ribs. Which vessels have enlarged to cause the rib notching?', '["Internal thoracic veins", "Subcostal arteries", "Superior epigastric arteries", "Posterior intercostal arteries", "Bronchial arteries"]', 3, 3, 'In **coarctation of the aorta** (usually just beyond the left subclavian artery, near the ligamentum arteriosum), blood bypasses the narrowing through **collateral arteries**:

```flow
Subclavian artery (above the narrowing)
Internal thoracic artery
Anterior intercostal arteries
Posterior intercostal arteries, flowing backwards (enlarged, tortuous)
Descending aorta (below the narrowing)
```

The **posterior intercostal arteries** become big and winding. They lie in the **costal grooves** on the lower borders of the ribs, and erode them: **rib notching** (usually ribs 3 to 8). Ribs 1 and 2 are spared because their intercostal arteries come from the costocervical trunk, above the narrowing.

## Signs of coarctation
| Sign | Cause |
|---|---|
| High blood pressure in the arms | Before the narrowing |
| **Radio-femoral delay**, weak leg pulses | After the narrowing |
| Rib notching, "3" sign on X-ray | Enlarged intercostal collaterals |

> Rib notching = enlarged **posterior intercostal arteries** carrying collateral flow.', '{"0": "The internal thoracic **arteries** enlarge as part of the collateral circuit, but they lie behind the costal cartilages next to the sternum and do not notch the ribs. Veins are not involved.\n\n**Would be correct if** the question asked which artery carries blood from the **subclavian artery** into the collateral circuit.", "1": "The subcostal arteries run below the **12th rib**, which has no rib below it to notch, and they carry little collateral flow.\n\n**Would be correct if** the question asked which artery runs along the **lower border of the 12th rib**.", "2": "The superior epigastric arteries (continuation of the internal thoracic) link with the inferior epigastric arteries in the rectus sheath. They form **another** collateral route, to the legs, but do not notch the ribs.\n\n**Would be correct if** the question asked which collateral route carries blood into the **external iliac** system in coarctation.", "4": "The bronchial arteries supply the **lungs**. They enlarge in chronic lung disease, causing haemoptysis, not rib notching.\n\n**Would be correct if** the question asked which arteries are **embolised** to stop massive haemoptysis in bronchiectasis."}'),
  ('ANA-0049', 'Anatomy', 'Thorax', 'Left atrium and oesophagus', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 35-year-old woman with rheumatic mitral stenosis develops difficulty swallowing solid food. A barium swallow shows an indentation on the front of the middle part of the oesophagus. Which chamber of the heart is pressing on it?', '["Left atrium", "Right atrium", "Left ventricle", "Right ventricle", "Left auricle (appendage)"]', 0, 0, 'The **left atrium** forms most of the **back (base)** of the heart. It lies **directly in front of the oesophagus**, separated only by the pericardium (oblique sinus).

In **mitral stenosis**, blood dams back into the left atrium and it enlarges. It then presses on the oesophagus, causing difficulty swallowing (**dysphagia megalatriensis**). It can also press on the **left recurrent laryngeal nerve** (hoarseness: Ortner''s syndrome) and lift the left main bronchus.

## Surfaces of the heart
| Surface | Formed mainly by |
|---|---|
| Base (back) | **Left atrium** |
| Front (sternocostal) | **Right ventricle** |
| Bottom (diaphragmatic) | Left and right ventricles |
| Right border | Right atrium |
| Left border | Left ventricle (and left auricle) |

This is also why **transoesophageal echo** gives such clear views of the left atrium and mitral valve.

> The left atrium sits right in front of the oesophagus.', '{"1": "The right atrium forms the **right border** of the heart, away from the oesophagus.\n\n**Would be correct if** the question asked which chamber forms the **right border** of the heart shadow on a chest X-ray.", "2": "The left ventricle forms the **left border** and apex. It lies in front of and to the left of the oesophagus, not pressing on it in mitral stenosis (it is often small in this condition).\n\n**Would be correct if** the question asked which chamber forms the **apex** and enlarges in aortic stenosis or regurgitation.", "3": "The right ventricle forms most of the **front** of the heart, behind the sternum.\n\n**Would be correct if** the question asked which chamber is most likely injured in a **stab wound** just left of the sternum.", "4": "The left auricle is a small pouch on the **left border**, by the pulmonary trunk. It can enlarge in mitral stenosis (straightening the left heart border on X-ray) and hold clots, but it does not press on the oesophagus.\n\n**Would be correct if** the question asked where clots form in **atrial fibrillation** (the left atrial appendage)."}'),
  ('ANA-0050', 'Anatomy', 'Thorax', 'Breast: suspensory ligaments', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 52-year-old woman notices that the skin over the upper outer part of her left breast is pulled inwards, forming a dimple, especially when she raises her arms. A hard lump is felt beneath it. Which structures are being pulled by the tumour to cause the dimpling?', '["Lactiferous ducts", "Suspensory ligaments (of Cooper)", "Subcutaneous lymphatic vessels", "Pectoralis major fascia", "Areolar (Montgomery) glands"]', 1, 1, 'The **suspensory ligaments of Cooper** are bands of fibrous tissue that run from the deep fascia, through the breast, to the **skin**. When a cancer infiltrates and shortens them, they **pull the skin inwards**, causing **dimpling**.

## Skin and nipple signs of breast cancer
| Sign | Structure involved |
|---|---|
| **Skin dimpling** | **Suspensory ligaments** shortened |
| **Peau d''orange** (orange-peel skin) | **Lymphatics** blocked, so the skin swells around the hair follicles |
| **Nipple retraction** | **Lactiferous ducts** shortened by the tumour |
| Fixed lump that moves less when the arm is pushed down on the hip | Invasion of **pectoral fascia or muscle** |

> Dimpling = Cooper''s ligaments; peau d''orange = lymphatics; pulled-in nipple = ducts.', '{"0": "Shortened lactiferous ducts pull the **nipple** inwards (retraction), not the skin elsewhere.\n\n**Would be correct if** her **nipple** had recently become pulled in.", "2": "Blocked subcutaneous lymphatics cause **peau d''orange**: thick, swollen skin with pitted pores, like orange peel.\n\n**Would be correct if** the skin looked **swollen and pitted** like orange peel.", "3": "Invasion of the pectoral fascia makes the lump **fixed** to the chest wall, so it moves less when the pectoral muscle is tensed. It does not dimple the overlying skin.\n\n**Would be correct if** the lump became **fixed** when she pressed her hands on her hips.", "4": "The areolar glands are sebaceous glands on the **areola** (Montgomery''s tubercles). They enlarge in pregnancy.\n\n**Would be correct if** the question asked about **small bumps on the areola** that enlarge in pregnancy."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0051', 'Anatomy', 'Thorax', 'Pancoast tumour', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 60-year-old smoker has severe pain in the right shoulder running down the inner side of the arm, wasting of the small muscles of the right hand, and a drooping right eyelid with a small right pupil. A chest X-ray shows a mass at the apex of the right lung. Which structure, injured by the tumour, explains the eye signs?', '["Cervical sympathetic chain (stellate ganglion) beside the neck of the first rib", "Right phrenic nerve on scalenus anterior", "Right vagus nerve in front of the subclavian artery", "Oculomotor nerve in the cavernous sinus", "Upper trunk of the brachial plexus (C5 and C6)"]', 0, 0, 'This is **Pancoast syndrome**: a tumour in the **superior pulmonary sulcus** (lung apex) invades the structures lying on the **neck of the first rib**.

## What sits at the lung apex, and the signs it gives
| Structure invaded | Result |
|---|---|
| **Cervical sympathetic chain / stellate ganglion** | **Horner''s syndrome**: ptosis, miosis, anhidrosis, enophthalmos, flushing of that side of the face |
| **Lower trunk of brachial plexus (C8, T1)** | Pain down the **medial arm and forearm**; wasting of the **small muscles of the hand** |
| Subclavian vessels | Swelling or poor pulse in the arm (less common) |

## Tracing the sympathetic pathway
```flow
Hypothalamus
Down the brainstem and cervical cord
Lateral horn of T1 (first neuron leaves the cord)
Up the sympathetic chain, past the lung apex and stellate ganglion  ← Pancoast tumour cuts it here
Superior cervical ganglion
Along the carotid arteries to the eye (dilator pupillae, superior tarsal muscle) and face sweat glands
```

> Apical lung mass + Horner''s + hand wasting with medial arm pain = Pancoast tumour.', '{"1": "The phrenic nerve (C3 to C5) supplies the diaphragm. Damage paralyses one half of the diaphragm (raised hemidiaphragm on X-ray), with no effect on the eye.\n\n**Would be correct if** the X-ray showed a **raised right hemidiaphragm** that moves paradoxically on sniffing, from a tumour at the hilum or in the neck.", "2": "The vagus carries parasympathetic fibres to the heart, lungs and gut. It has no part in the pupil or eyelid in this way.\n\n**Would be correct if** the question asked which nerve gives the **right recurrent laryngeal nerve** as it hooks around the subclavian artery, causing a hoarse voice when injured.", "3": "The oculomotor nerve also causes ptosis, but the pupil is **large** (fixed, dilated) and the eye is turned **down and out**. Here the pupil is small.\n\n**Would be correct if** the patient had a drooping eyelid with a **dilated pupil** and the eye turned down and out, for example from a posterior communicating artery aneurysm.", "4": "C5 and C6 damage weakens shoulder abduction and elbow flexion (Erb''s palsy), with numbness on the **lateral** arm. The hand muscles (T1) are spared.\n\n**Would be correct if** the patient held the arm in the **waiter''s tip** position after a fall that forced the head away from the shoulder."}'),
  ('ANA-0052', 'Anatomy', 'Thorax', 'Thoracic duct and chylothorax', 'hard', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'During surgery on the lower thoracic oesophagus, the thoracic duct is torn at the level of T8. A few days later, milky fluid rich in fat collects in one pleural cavity. Which side is it most likely to be, and why?', '["Left, because the duct lies to the left of the aorta throughout the thorax", "Right, because the right lymphatic duct drains the lower thorax", "Left, because the duct passes through the oesophageal opening with the oesophagus", "Right, because the duct lies to the right of the midline below T5 before crossing to the left", "Both sides equally, because the duct lies exactly in the midline"]', 3, 3, 'The **thoracic duct** changes sides in the chest, so the side of a **chylothorax** depends on the level of injury.

## Course of the thoracic duct
```flow
Cisterna chyli (in front of L1 and L2, right of the aorta)
Through the aortic opening of the diaphragm (T12)
Up the posterior mediastinum on the RIGHT, between the aorta and the azygos vein
Crosses to the LEFT at about T5 (behind the oesophagus)
Up the left side of the oesophagus into the neck
Arches over the apex of the left pleura
Ends at the junction of the left internal jugular and left subclavian veins
```

## Side of chylothorax by level
| Level of injury | Side of chylothorax |
|---|---|
| **Below T5** | **Right** |
| **Above T5** | **Left** |

## What the duct drains
- **Everything** below the diaphragm, plus the left thorax, left upper limb and left half of the head and neck.
- The **right lymphatic duct** drains only the right upper quarter of the body.

> Below T5 the duct is on the right; above T5 it is on the left.', '{"0": "The duct lies to the **right** of the aorta in the lower chest. It only reaches the left side above about T5.\n\n**Would be correct if** the duct were injured **above T5**, for example during surgery on the upper oesophagus or aortic arch, giving a **left** chylothorax.", "1": "The right lymphatic duct is a short vessel in the **root of the neck**. It drains the right upper limb and the right half of the head, neck and thorax, not the lower thorax.\n\n**Would be correct if** the question asked which vessel drains the **right upper limb and right side of the head and neck**.", "2": "The thoracic duct enters the chest through the **aortic opening** (T12) with the aorta and azygos vein, not the oesophageal opening.\n\n**Would be correct if** the question asked which structures pass with the oesophagus through the **oesophageal opening at T10**: the vagal trunks and the oesophageal branches of the left gastric vessels.", "4": "The duct lies just to one side of the midline at each level, so it leaks into one pleural cavity. Bilateral chylothorax is rare.\n\n**Would be correct if** the leak came from the duct where it **crosses** at about T5 and both pleural sacs were torn, which is unusual."}'),
  ('ANA-0053', 'Anatomy', 'Thorax', 'Pericardiocentesis and the cardiac notch', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A man with a large pericardial effusion has faint heart sounds, distended neck veins and low blood pressure. A needle is passed through the left fifth intercostal space close to the sternum into the pericardial sac. Why does this route not puncture the left lung?', '["The left lung ends at the fourth rib in front", "The needle passes through the costodiaphragmatic recess, which holds no lung", "The left lung has no anterior border below the third costal cartilage", "The internal thoracic artery pushes the lung away from the sternum", "The cardiac notch of the left lung leaves the pericardium uncovered by lung here"]', 0, 4, 'Fluid in the pericardium that squeezes the heart is **cardiac tamponade**. It is relieved by **pericardiocentesis**.

## Why the left fifth space near the sternum is safe
- The **anterior border of the left lung** curves away from the sternum below the 4th costal cartilage, forming the **cardiac notch**.
- In this area the **pericardium lies against the chest wall** with no lung in front of it (the area of superficial cardiac dullness).
- So a needle here enters the pericardium **without passing through lung**.

## Tamponade: how it causes shock
```flow
Fluid or blood fills the pericardial sac
Pressure rises around the heart
The ventricles cannot fill in diastole
Stroke volume and cardiac output fall
? Signs | Heart: faint sounds, fast pulse | Veins: raised JVP, big liver | Blood pressure: low, drops further on inspiration (pulsus paradoxus)
```

## Beck''s triad
| Sign | Reason |
|---|---|
| Low blood pressure | Poor filling, low output |
| Raised JVP | Blood backs up into the veins |
| Muffled heart sounds | Fluid between heart and stethoscope |

> The cardiac notch leaves a window where the heart meets the chest wall with no lung in the way.', '{"0": "In front, the left lung runs down beside the sternum to the **4th** costal cartilage, then curves out (the cardiac notch) and continues down to the **6th** rib. It does not stop at the 4th rib.\n\n**Would be correct if** the question asked at which costal cartilage the left lung''s anterior border **turns away** from the sternum to form the cardiac notch.", "1": "The costodiaphragmatic recess lies low and lateral, between the diaphragm and the lower ribs, far from the sternum.\n\n**Would be correct if** the needle were passed in the **9th intercostal space in the mid-axillary line**, which enters pleura without lung.", "2": "The left lung does have an anterior border below the 3rd cartilage. It is notched, not absent.\n\n**Would be correct if** the question asked about the **lingula**, the tongue of left upper lobe below the cardiac notch.", "3": "The internal thoracic artery runs down about 1 cm from the sternal edge. It does not move the lung and is itself a structure to avoid.\n\n**Would be correct if** the question asked which vessel may be **damaged** by a parasternal needle passed too far from the midline."}'),
  ('ANA-0054', 'Anatomy', 'Thorax', 'Phrenic nerve and referred shoulder pain', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A woman with acute pericarditis complains of sharp chest pain that is also felt at the tip of her left shoulder. Through which nerve and spinal segments is this shoulder pain referred?', '["Vagus nerve, from the brainstem", "Phrenic nerve, C3 to C5", "Intercostal nerves, T1 to T4", "Greater splanchnic nerve, T5 to T9", "Long thoracic nerve, C5 to C7"]', 1, 1, 'The **fibrous and parietal pericardium**, and the **central diaphragmatic pleura and peritoneum**, carry pain fibres in the **phrenic nerve (C3, C4, C5)**.

## Why the pain is felt at the shoulder
```flow
Inflamed parietal pericardium
Pain fibres run in the phrenic nerve
Enter the spinal cord at C3 to C5
The same segments supply the skin over the shoulder (supraclavicular nerves, C3 and C4)
The brain reads the pain as coming from the shoulder tip
```

## Pain from the heart and its coverings
| Source | Nerve | Where it is felt |
|---|---|---|
| **Parietal pericardium** | **Phrenic (C3 to C5)** | Sharp, at the **shoulder tip**, worse lying flat and on breathing |
| Heart muscle (ischaemia) | Sympathetic afferents (T1 to T4) | Central chest, medial arm, jaw |
| Visceral pericardium | Not sensitive to pain | None |

> "C3, 4, 5 keeps the diaphragm alive", and its sensory fibres send pericardial and diaphragmatic pain to the shoulder.', '{"0": "The vagus carries reflex sensation (stretch, cough) and some visceral afferents, but it does not explain pain felt in the **skin** of the shoulder.\n\n**Would be correct if** the question asked which nerve carries **parasympathetic** fibres that slow the heart.", "2": "The intercostal nerves supply the **costal and outer diaphragmatic** parietal pleura, giving pain in the **chest wall**. Upper thoracic segments also carry cardiac ischaemic pain.\n\n**Would be correct if** the pain came from the **costal pleura** (pleurisy), felt sharply over the chest wall, or from heart muscle ischaemia felt in the medial arm.", "3": "The greater splanchnic nerve carries pain from the **foregut** (stomach, duodenum, gallbladder), felt in the epigastrium.\n\n**Would be correct if** the question asked which nerve carries pain from **gallbladder or stomach** to the T5 to T9 segments.", "4": "The long thoracic nerve is a motor nerve to serratus anterior. It carries no pain from the chest.\n\n**Would be correct if** the patient had a **winged scapula** after an axillary node clearance."}'),
  ('ANA-0055', 'Anatomy', 'Thorax', 'Coronary artery territories', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'An ECG shows ST elevation in leads V1 to V4. Angiography shows a blocked coronary artery. Which artery is it, and which part of the heart has lost its blood supply?', '["Right coronary artery: inferior wall of the left ventricle and the SA node", "Circumflex artery: lateral and back wall of the left ventricle", "Posterior interventricular artery: posterior third of the septum", "Right marginal artery: right border of the right ventricle", "Anterior interventricular (left anterior descending) artery: front of the left ventricle and anterior two-thirds of the septum"]', 0, 4, 'Leads **V1 to V4** look at the **front of the heart and the septum**, the territory of the **left anterior descending (anterior interventricular) artery**.

## Coronary territories and ECG leads
| Artery | Main territory | ECG leads |
|---|---|---|
| **Left anterior descending** | **Anterior LV wall, anterior 2/3 of septum, apex** | **V1 to V4** |
| Circumflex | Lateral (and part of back) LV wall, left atrium | I, aVL, V5, V6 |
| Right coronary | Right ventricle, inferior LV wall, SA node (about 60%), AV node (about 80%) | II, III, aVF |
| Posterior interventricular | Posterior 1/3 of septum, inferior wall | II, III, aVF (and tall R in V1 to V2) |

## Why the LAD matters most
- It supplies the **largest mass** of left ventricle and most of the **septum**, which carries the bundle branches.
- Blockage near its origin is called the **"widow maker"**.

> V1 to V4 = anterior wall = LAD.', '{"0": "The right coronary artery supplies the **inferior** wall, seen in leads **II, III and aVF**, and usually the SA and AV nodes.\n\n**Would be correct if** the ECG showed ST elevation in **II, III and aVF** with a slow heart rate or heart block.", "1": "The circumflex supplies the **lateral** wall, seen in leads I, aVL, V5 and V6.\n\n**Would be correct if** the ST elevation were in **I, aVL, V5 and V6**.", "2": "The posterior interventricular artery supplies the **back third** of the septum and inferior wall. It is usually a branch of the right coronary.\n\n**Would be correct if** the question asked which artery supplies the **posterior third** of the interventricular septum.", "3": "The right marginal artery supplies the right border of the right ventricle, which no V1 to V4 pattern reflects.\n\n**Would be correct if** the question asked which branch of the right coronary runs along the **acute (inferior) margin** of the heart."}'),
  ('ANA-0056', 'Anatomy', 'Thorax', 'Thoracic dermatomes', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'An elderly man has a painful band of blisters wrapping around one side of his chest at the level of the nipple, stopping at the midline in front and behind. Which spinal nerve''s dermatome is affected?', '["T1", "T7", "T10", "C4", "T4"]', 0, 4, 'Shingles (**herpes zoster**) reactivates in one **dorsal root ganglion** and spreads along that nerve''s **dermatome**, giving a one-sided band that stops at the midline.

## Thoracic dermatome landmarks
| Landmark | Dermatome |
|---|---|
| Medial arm | T1 to T2 |
| Sternal angle / 2nd rib level | T2 |
| **Nipple** | **T4** |
| Xiphoid process | T6 to T7 |
| **Umbilicus** | **T10** |
| Inguinal ligament / pubis | L1 |

## Why the band wraps around the chest
- Each thoracic spinal nerve becomes an **intercostal nerve** that runs around the chest wall in its own space.
- Its lateral and anterior cutaneous branches supply a strip of skin from the back to the front midline.

> Nipple T4, xiphoid T6 to T7, umbilicus T10.', '{"0": "T1 supplies the skin on the **medial side of the forearm and arm**, not the chest at nipple level.\n\n**Would be correct if** the rash ran along the **inner side of the forearm** to the elbow.", "1": "T7 supplies the band at the level of the **xiphoid process**, below the nipple.\n\n**Would be correct if** the band of blisters lay over the **lower end of the sternum**.", "2": "T10 supplies the band at the level of the **umbilicus**.\n\n**Would be correct if** the rash wrapped around the abdomen **at the navel**.", "3": "C4 supplies the skin over the top of the shoulder and above the clavicle. C4 and T2 sit next to each other on the upper chest because C5 to T1 go into the arm.\n\n**Would be correct if** the rash lay over the **top of the shoulder and above the clavicle**."}'),
  ('ANA-0057', 'Anatomy', 'Thorax', 'Referred cardiac pain', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A 55-year-old man has crushing central chest pain that spreads down the inner side of his left arm. Why is heart pain felt in the medial arm?', '["Pain fibres from the heart enter the T1 to T4 cord segments, which also receive sensation from the skin of the medial arm", "The heart is supplied by branches of the brachial plexus", "Pain travels from the heart along the vagus nerve to the arm", "The pericardium is supplied by the medial cutaneous nerve of the arm", "Spasm of the subclavian artery spreads the pain into the arm"]', 0, 0, 'This is **referred pain**: pain from an organ is felt in the **skin supplied by the same spinal segments**.

## Pathway of cardiac pain
```flow
Ischaemic heart muscle
Pain fibres travel with the cardiac sympathetic nerves (back through the cardiac plexus)
Through the cervical and upper thoracic sympathetic ganglia
Enter the spinal cord at T1 to T4 (mostly left side)
Share neurons in the dorsal horn with skin nerves from the same segments
? Brain reads it as | Chest: T2 to T4 skin | Medial arm: T1 and T2 (medial cutaneous nerve of arm, intercostobrachial nerve)
```

## Where heart and nearby pain is felt
| Pain source | Segments | Felt in |
|---|---|---|
| **Heart muscle** | **T1 to T4** | **Central chest, medial left arm, jaw and neck** |
| Parietal pericardium, central diaphragm | C3 to C5 (phrenic) | Shoulder tip |
| Oesophagus | T4 to T6 | Behind the sternum |

> Heart pain follows its sympathetic afferents to T1 to T4, the same segments as the medial arm.', '{"1": "The brachial plexus supplies the upper limb only. The heart''s nerves come from the **cardiac plexus** (sympathetic chain and vagus).\n\n**Would be correct if** the question asked which plexus supplies the **muscles of the upper limb**.", "2": "Vagal afferents mainly carry reflex information (stretch, chemical), not the main pain of ischaemia. The vagus has no branches to the arm.\n\n**Would be correct if** the question asked which nerve carries the afferent limb of the **reflex slowing of the heart** (for example in an inferior MI with vomiting and bradycardia).", "3": "The fibrous and parietal pericardium are supplied by the **phrenic nerve**, which refers pain to the shoulder tip.\n\n**Would be correct if** the question asked which nerve supplies the **skin of the medial arm**, which is the area where the pain is felt.", "4": "Arterial spasm in the arm causes pain and pallor of the arm itself, not chest pain spreading down it.\n\n**Would be correct if** the patient had **arm pain on using the arm** with a weak radial pulse, as in subclavian steal or thoracic outlet syndrome."}'),
  ('ANA-0058', 'Anatomy', 'Thorax', 'Oesophageal constrictions', 'moderate', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A child swallows a coin. An X-ray shows it stuck in the oesophagus at the level of the fourth thoracic vertebra. What structure causes the narrowing at this level?', '["Cricopharyngeus muscle", "Oesophageal opening in the diaphragm", "Arch of the aorta crossing the left side of the oesophagus", "Left atrium pressing on the front of the oesophagus", "Azygos vein crossing the right side"]', 2, 2, 'The oesophagus has **three natural narrowings** where swallowed objects stick and where burns, strictures and cancer are common.

## The three constrictions
| Constriction | Level | Cause | Distance from incisor teeth |
|---|---|---|---|
| Upper (pharyngo-oesophageal) | **C6** | **Cricopharyngeus** (upper oesophageal sphincter) | about 15 cm |
| **Middle (thoracic)** | **T4 to T5** | **Arch of the aorta**, then the **left main bronchus** | about 22 to 27 cm |
| Lower (diaphragmatic) | **T10** | **Oesophageal opening** of the diaphragm | about 40 cm |

The **left atrium** also presses on the front of the lower oesophagus. This impression is not one of the three constrictions but is seen on a barium swallow when the atrium is enlarged.

## Commonest site for a swallowed coin
- The **upper** constriction (cricopharyngeus) is the narrowest and the commonest site overall.
- A coin at **T4** points to the **aortic arch** narrowing.

> 15, 25, 40 cm: cricopharyngeus, aortic arch and left bronchus, diaphragm.', '{"0": "The cricopharyngeus forms the upper narrowing at **C6**, in the neck.\n\n**Would be correct if** the coin were stuck at the level of the **cricoid cartilage** (C6), the narrowest point of the oesophagus.", "1": "The oesophageal opening is at **T10**, where the oesophagus passes into the abdomen.\n\n**Would be correct if** the coin were stuck just above the **stomach**, at the level of T10.", "3": "The left atrium lies in front of the **lower** oesophagus (about T6 to T8) and only narrows it when enlarged.\n\n**Would be correct if** a barium swallow showed the oesophagus **pushed backwards** by a large left atrium in mitral stenosis.", "4": "The azygos vein arches forward over the **root of the right lung** at about T4 but does not narrow the oesophagus.\n\n**Would be correct if** the question asked which vein arches over the right lung root to end in the **superior vena cava**."}'),
  ('ANA-0059', 'Anatomy', 'Thorax', 'Heart valve auscultation', 'easy', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A student is asked to listen to the mitral valve. Where on the chest wall should the stethoscope be placed?', '["Left fifth intercostal space in the midclavicular line (apex)", "Right second intercostal space next to the sternum", "Left second intercostal space next to the sternum", "Left fourth or fifth intercostal space next to the sternum", "Behind the sternum at the level of the fourth costal cartilage"]', 0, 0, 'Each valve is heard best **downstream** of it, where the blood flow carries the sound, not over the valve itself.

## Where valves lie and where they are heard
| Valve | Lies behind | Heard best at |
|---|---|---|
| Aortic | Left half of sternum at 3rd space | **Right 2nd space**, next to sternum |
| Pulmonary | Left 3rd costal cartilage at the sternum | **Left 2nd space**, next to sternum |
| Tricuspid | Sternum at 4th space | **Left 4th or 5th space**, next to sternum |
| **Mitral** | Left half of sternum at 4th cartilage | **Apex: left 5th space, midclavicular line** |

## Order to remember
```flow
Right 2nd space: Aortic
Left 2nd space: Pulmonary
Left lower sternal edge: Tricuspid
Apex: Mitral
```

> "All Physicians Take Money": aortic, pulmonary, tricuspid, mitral, moving from the right upper chest to the apex.', '{"1": "The right second intercostal space next to the sternum is where the **aortic** valve is heard best.\n\n**Would be correct if** the question asked where to listen for the murmur of **aortic stenosis**, which spreads to the neck.", "2": "The left second intercostal space next to the sternum is the **pulmonary** area.\n\n**Would be correct if** the question asked where to hear the **splitting of the second heart sound**.", "3": "The left lower sternal edge is the **tricuspid** area.\n\n**Would be correct if** the question asked where to listen for **tricuspid regurgitation**, which gets louder on breathing in.", "4": "This is near where the mitral valve **lies**, but valve sounds are heard best downstream, not over the valve.\n\n**Would be correct if** the question asked for the **anatomical position** of the mitral valve, not where it is heard."}'),
  ('ANA-0060', 'Anatomy', 'Thorax', 'Pleural reflections and the costodiaphragmatic recess', 'hard', 'BRS Gross Anatomy Ch. 4; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (thorax)', 'A liver biopsy needle is passed through the right ninth intercostal space in the mid-axillary line while the patient breathes out and holds the breath. Which layers is the needle most likely to pass through before it reaches the liver?', '["Lung tissue of the right lower lobe and visceral pleura", "Peritoneum only, as the pleura ends at the eighth rib here", "Two layers of parietal pleura across the costodiaphragmatic recess, and the diaphragm, but not lung", "The right lobe of the lung, then the diaphragm", "No pleura at all, since the pleura ends at the sixth rib"]', 2, 2, 'Below the lower edge of the lung, the pleural sac goes on for about **two more ribs**, making a slit called the **costodiaphragmatic recess**. A needle here passes through **pleura but not lung**.

## Lower limits of lung and pleura (quiet breathing)
| Line | Lung | Parietal pleura |
|---|---|---|
| Midclavicular | 6th rib | **8th rib** |
| **Mid-axillary** | **8th rib** | **10th rib** |
| Scapular / near spine | 10th rib | **12th rib** |

The rule is **6, 8, 10** for the lung and **8, 10, 12** for the pleura.

## What the needle crosses in the right 9th space, mid-axillary line
```flow
Skin and intercostal muscles
Costal parietal pleura
Costodiaphragmatic recess (empty in breath-out)
Diaphragmatic parietal pleura
Diaphragm
Peritoneum
Liver
```

## Why breath held in expiration
- In expiration the lung edge moves **up**, making the recess deeper and **free of lung**, so the risk of puncturing the lung falls.
- A breach of the pleura can still cause a **pneumothorax**.

> Lung 6, 8, 10; pleura 8, 10, 12. Between them lies the costodiaphragmatic recess.', '{"0": "In the mid-axillary line the lung ends at the **8th rib**, and in breath-out it rises further. The 9th space is below the lung.\n\n**Would be correct if** the needle were passed through the **6th or 7th space** in the mid-axillary line, which is within the lung.", "1": "The parietal pleura reaches the **10th rib** in the mid-axillary line, so the 9th space is still within the pleural sac.\n\n**Would be correct if** the question asked where the **lung** (not the pleura) ends in the **mid-axillary** line: the 8th rib.", "3": "The lung does not reach the 9th space in the mid-axillary line in quiet breathing or in held expiration.\n\n**Would be correct if** the biopsy were done in **deep inspiration**, when the lung can move down into the upper part of the recess.", "4": "The pleura extends well below the 6th rib. The **lung** reaches the 6th rib in the midclavicular line.\n\n**Would be correct if** the question asked where the lower border of the **lung** lies in the **midclavicular** line."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Thorax'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0041' AND 'ANA-0060';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 60) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 60);
