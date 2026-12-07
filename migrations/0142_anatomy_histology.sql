-- PGET Paper I and FCPS Part 1: Anatomy, Histology, 20 questions (ANA-0181 to ANA-0200).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0181', 'Anatomy', 'Histology', 'Barrett''s oesophagus', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A man with years of heartburn has an endoscopy. A biopsy from the lower oesophagus shows columnar epithelium with goblet cells instead of the normal lining. What has happened?', '["Dysplasia of simple cuboidal epithelium", "Hyperplasia of keratinised stratified squamous epithelium", "Metaplasia of columnar epithelium to squamous epithelium", "Atrophy of pseudostratified ciliated columnar epithelium", "Metaplasia of non-keratinised stratified squamous epithelium to intestinal-type columnar epithelium"]', 0, 4, 'The normal oesophagus is lined by **non-keratinised stratified squamous epithelium**. Long-term **acid reflux** makes it change into a tougher, acid-resistant **columnar epithelium with goblet cells** (intestinal type): **Barrett''s oesophagus**. A change from one mature cell type to another is **metaplasia**.

## Epithelium along the gut
| Site | Epithelium |
|---|---|
| Mouth, oesophagus, anal canal (below pectinate line) | **Stratified squamous, non-keratinised** |
| **Stomach** | **Simple columnar** (mucus-secreting, no goblet cells) |
| Small and large intestine | **Simple columnar with goblet cells** (and villi in the small bowel) |

## From reflux to cancer
```flow
Chronic acid reflux
Squamous cells replaced by columnar cells with goblet cells (metaplasia)
Low-grade dysplasia
High-grade dysplasia
Adenocarcinoma of the lower oesophagus
(Regular endoscopy and biopsy to watch for dysplasia)
```

## Metaplasia examples
| Site | Change | Cause |
|---|---|---|
| **Lower oesophagus** | **Squamous → columnar** | Acid reflux |
| Bronchi | Pseudostratified ciliated → squamous | **Smoking** |
| Cervix (transformation zone) | Columnar → squamous | Acid vaginal pH at puberty |

> Barrett''s: squamous to intestinal columnar metaplasia, a step towards adenocarcinoma.', '{"0": "The oesophagus is not lined by cuboidal epithelium, and dysplasia means disordered growth, not a change of cell type.\n\n**Would be correct if** the question asked which epithelium lines the **ducts of glands** such as the salivary glands.", "1": "Hyperplasia means **more cells of the same type**. The normal oesophageal lining is **non-keratinised**.\n\n**Would be correct if** the biopsy showed a **thickened squamous lining** with more cell layers, as in reflux oesophagitis without Barrett''s.", "2": "Columnar to squamous is the **opposite** direction: it happens in the bronchi of smokers and at the cervical transformation zone.\n\n**Would be correct if** the biopsy came from the **bronchus of a smoker**.", "3": "Pseudostratified ciliated columnar epithelium lines the **airways**, not the oesophagus.\n\n**Would be correct if** the question asked which epithelium lines the **trachea and bronchi**."}'),
  ('ANA-0182', 'Anatomy', 'Histology', 'Cilia and Kartagener syndrome', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A young man has had repeated chest infections and sinusitis since childhood, and he is infertile with immotile sperm. A chest X-ray shows his heart on the right side. A defect in which protein explains all of these?', '["Dystrophin in muscle cells", "CFTR chloride channel", "Dynein arms of the axoneme (9 + 2 microtubules)", "Keratin in epithelial cells", "Spectrin in the red cell membrane"]', 2, 2, 'This is **primary ciliary dyskinesia (Kartagener syndrome)**. **Dynein arms**, the motor proteins of the **axoneme**, are missing or faulty, so **cilia and sperm tails cannot beat**.

## Structure of a cilium
| Part | Detail |
|---|---|
| Axoneme | **9 pairs of outer microtubules + 2 central** (9 + 2) |
| **Dynein arms** | On the outer pairs; use ATP to **slide** the microtubules, bending the cilium |
| Basal body | **9 triplets**, no central pair (like a centriole) |

## Why each feature appears
```flow
Faulty dynein: cilia cannot beat
? Effects | Airways: mucus not cleared → bronchiectasis, chronic sinusitis | Sperm tail (flagellum, same 9 + 2 structure): immotile sperm → male infertility | Fallopian tube cilia: reduced female fertility, ectopic pregnancy | Embryonic node cilia: left-right sides set at random → situs inversus in about half
```

> Kartagener = bronchiectasis + sinusitis + situs inversus, from faulty dynein arms.', '{"0": "Dystrophin defects cause **Duchenne muscular dystrophy**: muscle weakness, not cilia problems.\n\n**Would be correct if** a boy had **weak hip muscles** and big calves (pseudohypertrophy).", "1": "CFTR defects cause **cystic fibrosis**: chest infections and male infertility (absent vas deferens), but **sperm move normally** and the heart is on the left.\n\n**Would be correct if** the patient had **salty sweat**, pancreatic insufficiency and absent vas deferens.", "3": "Keratin defects cause skin blistering diseases such as **epidermolysis bullosa simplex**.\n\n**Would be correct if** the patient had **skin blisters** with minor friction.", "4": "Spectrin defects cause **hereditary spherocytosis**: haemolytic anaemia with round red cells.\n\n**Would be correct if** the patient had **anaemia, jaundice and a big spleen** with spherocytes on the blood film."}'),
  ('ANA-0183', 'Anatomy', 'Histology', 'Cell junctions and blistering diseases', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A 70-year-old woman has large, tense blisters on her limbs that do not break easily. Biopsy shows the split lies below the epidermis, and antibodies are deposited in a straight line along the basement membrane. Which structure is the target?', '["Desmosomes (desmoglein)", "Hemidesmosomes (bullous pemphigoid antigen)", "Tight junctions (claudins)", "Gap junctions (connexins)", "Adherens junctions (cadherins and actin)"]', 1, 1, '**Hemidesmosomes** anchor the **basal cells** of the epidermis to the **basement membrane**. In **bullous pemphigoid**, antibodies attack hemidesmosome proteins (BP180, BP230), so the **whole epidermis lifts off**: **tense, subepidermal** blisters.

## Cell junctions
| Junction | Joins | Protein | Disease if attacked |
|---|---|---|---|
| Tight junction (zonula occludens) | Cell to cell, **seals** the gap | Claudins, occludin | |
| Adherens junction | Cell to cell, links **actin** | **E-cadherin** | Loss in invasive cancers (e.g. diffuse gastric cancer) |
| **Desmosome** (macula adherens) | Cell to cell, links **keratin** | **Desmoglein** (cadherin) | **Pemphigus vulgaris** |
| **Hemidesmosome** | **Cell to basement membrane** | **Integrins, BP180** | **Bullous pemphigoid** |
| Gap junction | Lets ions pass between cells | **Connexins** | |

## Pemphigus vs pemphigoid
| Feature | Pemphigus vulgaris | **Bullous pemphigoid** |
|---|---|---|
| Split | **Within** the epidermis (above the basal layer) | **Below** the epidermis |
| Blisters | **Flaccid**, break easily; **mouth** involved | **Tense**, stay intact; mouth rarely |
| Nikolsky sign | **Positive** | Negative |
| Immunofluorescence | ''Fishnet'' around cells | **Linear** along basement membrane |
| Age | Middle age | **Elderly** |

> Tense blisters, linear IgG at the basement membrane: pemphigoid (hemidesmosomes).', '{"0": "Antibodies to desmoglein in desmosomes cause **pemphigus vulgaris**: flaccid blisters that break easily, mouth ulcers, and a split **inside** the epidermis.\n\n**Would be correct if** the patient had **fragile blisters and mouth ulcers** with a positive Nikolsky sign.", "2": "Tight junctions seal the space between cells. Toxins (e.g. from *Clostridium perfringens*) can damage claudins, causing diarrhoea, not blisters.\n\n**Would be correct if** the question asked which junction forms the **blood-brain barrier** between endothelial cells.", "3": "Gap junctions let ions pass so cells act together (heart, smooth muscle). Connexin defects cause some deafness and neuropathy syndromes.\n\n**Would be correct if** the question asked how **cardiac muscle cells** spread excitation to each other.", "4": "Adherens junctions link actin of neighbouring cells using E-cadherin. Their loss lets cancer cells spread.\n\n**Would be correct if** the question asked about loss of **E-cadherin** in signet-ring cell gastric cancer."}'),
  ('ANA-0184', 'Anatomy', 'Histology', 'Transitional epithelium (urothelium)', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A biopsy shows an epithelium several cells thick with large, dome-shaped surface cells, some with two nuclei. When the organ is stretched, the epithelium becomes thinner. Which organ is this from?', '["Oesophagus", "Urinary bladder", "Trachea", "Skin of the palm", "Small intestine"]', 1, 1, '**Transitional epithelium (urothelium)** lines the **urinary tract** from the **renal calyces** to the upper **urethra**. Its surface **umbrella (dome) cells** flatten when the bladder fills, so the epithelium can **stretch** while staying waterproof.

## Features of transitional epithelium
- Several layers thick when empty; **thinner** when stretched.
- Large **dome-shaped (umbrella) surface cells**, often **binucleate**.
- Surface **plaques (uroplakins)** in the cell membrane make it **impermeable** to urine.

## Common epithelia and where they are
| Type | Site |
|---|---|
| Simple squamous | Alveoli, endothelium, Bowman''s capsule |
| Simple cuboidal | Kidney tubules, thyroid follicles |
| Simple columnar | Stomach, intestines, gallbladder |
| Pseudostratified ciliated columnar | Trachea, bronchi |
| Stratified squamous, non-keratinised | Oesophagus, vagina, cornea |
| Stratified squamous, keratinised | Skin |
| **Transitional** | **Calyces, ureter, bladder, upper urethra** |

```flow
? Cancer of urothelium | Most bladder cancers: urothelial (transitional cell) carcinoma | Risks: smoking, aniline dyes, Schistosoma haematobium (squamous cell carcinoma)
```

> Dome cells that flatten on stretching: transitional epithelium of the bladder.', '{"0": "The oesophagus has **non-keratinised stratified squamous** epithelium with flat surface cells.\n\n**Would be correct if** the surface cells were **flat** and the layers did not change with stretching.", "2": "The trachea has **pseudostratified ciliated columnar** epithelium with goblet cells.\n\n**Would be correct if** the surface showed **cilia and goblet cells** on a single layer of cells at different heights.", "3": "Palm skin has **thick keratinised stratified squamous** epithelium with a heavy keratin layer.\n\n**Would be correct if** the biopsy showed a thick **keratin layer** on top.", "4": "The small intestine has **simple columnar** epithelium with goblet cells on **villi**.\n\n**Would be correct if** the biopsy showed **villi and crypts** lined by a single layer of tall cells."}'),
  ('ANA-0185', 'Anatomy', 'Histology', 'Basement membrane and collagen type IV', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A young man coughs up blood and develops kidney failure. Biopsy of the kidney shows antibodies deposited in a smooth, linear pattern along the glomerular basement membrane. Which molecule do these antibodies attack?', '["Type IV collagen (alpha-3 chain)", "Type I collagen", "Type II collagen", "Type III collagen", "Fibrillin"]', 0, 0, '**Basement membranes** (basal lamina) are made of **type IV collagen**, laminin and proteoglycans. In **Goodpasture (anti-GBM) disease**, antibodies attack the **alpha-3 chain of type IV collagen**, found in the **glomerular and alveolar basement membranes**, causing **kidney failure and lung bleeding**.

## Types of collagen
| Type | Where | Disease |
|---|---|---|
| **I** | **Bone**, skin, tendon, dentin, cornea (strongest, commonest) | Osteogenesis imperfecta |
| **II** | **Cartilage** (hyaline), vitreous, nucleus pulposus | |
| **III** | **Reticular fibres**: blood vessels, skin, uterus, granulation tissue | Vascular Ehlers-Danlos |
| **IV** | **Basement membrane** | **Goodpasture** (antibodies), **Alport syndrome** (gene defect) |

Memory aid: **''Be So Totally Cool, Read Books''**: Bone (I), Cartilage (II), Reticular (III), Basement membrane (IV).

## Goodpasture vs Alport
```flow
? Type IV collagen problem | Antibodies against it: Goodpasture (lungs + kidneys, linear IgG) | Gene defect: Alport syndrome (kidney disease + deafness + eye problems)
```

> Linear antibodies on the GBM plus lung bleeding: Goodpasture, against type IV collagen.', '{"1": "Type I collagen is in **bone, skin and tendon**. Defects cause **osteogenesis imperfecta** (brittle bones, blue sclerae).\n\n**Would be correct if** a child had **many fractures and blue sclerae**.", "2": "Type II collagen is in **cartilage**. It is a target in some forms of arthritis, not the GBM.\n\n**Would be correct if** the question asked which collagen forms **hyaline cartilage** and the vitreous body.", "3": "Type III collagen forms **reticular fibres** in vessels and skin. Defects cause the **vascular Ehlers-Danlos** type with arterial rupture.\n\n**Would be correct if** the question asked which collagen is laid down first in **healing wounds** (granulation tissue).", "4": "Fibrillin forms microfibrils around **elastin**. Its defect causes **Marfan syndrome**.\n\n**Would be correct if** a tall man had **lens dislocation** and aortic root dilation."}'),
  ('ANA-0186', 'Anatomy', 'Histology', 'Collagen synthesis and scurvy', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'An elderly man who lives alone and eats no fruit or vegetables has bleeding swollen gums, bruises, and small bleeds around hair follicles. Which step in collagen synthesis is faulty?', '["Glycosylation of hydroxylysine in the Golgi", "Cleavage of propeptides outside the cell", "Hydroxylation of proline and lysine inside the fibroblast (needs vitamin C)", "Cross-linking of collagen fibrils by lysyl oxidase (needs copper)", "Formation of the triple helix from three alpha chains"]', 2, 2, '**Vitamin C (ascorbic acid)** is a cofactor for **prolyl and lysyl hydroxylase**, which hydroxylate **proline and lysine** in the **rough endoplasmic reticulum**. Without it, collagen cannot form stable **triple helices** with hydrogen bonds, so collagen is weak. Vessels become fragile and bleed: **scurvy**.

## Steps of collagen synthesis
```flow
INSIDE the fibroblast
1. Translation of pre-pro-alpha chains (Gly-X-Y repeats) on the rough ER
2. Hydroxylation of proline and lysine (vitamin C) ← scurvy
3. Glycosylation of hydroxylysine
4. Three chains form a triple helix (procollagen)
5. Secretion through the Golgi
OUTSIDE the cell
6. Propeptides cut off (procollagen peptidases): tropocollagen ← some Ehlers-Danlos types
7. Lysyl oxidase cross-links fibrils (needs copper) ← Menkes disease
```

## Signs of scurvy
- Swollen, bleeding gums; loose teeth
- **Perifollicular haemorrhages**, corkscrew hairs
- Easy bruising, poor wound healing
- In children: bone pain and subperiosteal bleeding

> Scurvy: no vitamin C, so no hydroxylation of proline and lysine, so weak collagen.', '{"0": "Glycosylation does not depend on vitamin C, and its failure is not the cause of scurvy.\n\n**Would be correct if** the question asked which step follows hydroxylation and adds **glucose and galactose** to hydroxylysine.", "1": "Faulty cleavage of the propeptides causes some types of **Ehlers-Danlos syndrome** (dermatosparaxis type), with very fragile skin.\n\n**Would be correct if** the patient had **hyperextensible, fragile skin** from birth.", "3": "Lysyl oxidase needs **copper**, not vitamin C. Its failure occurs in **Menkes disease** (copper transport defect).\n\n**Would be correct if** a baby boy had **kinky, brittle hair**, poor growth and seizures.", "4": "Triple helix formation fails when a **glycine** in the chains is replaced, as in **osteogenesis imperfecta**.\n\n**Would be correct if** the patient had **brittle bones and blue sclerae** from a mutation in type I collagen."}'),
  ('ANA-0187', 'Anatomy', 'Histology', 'Marfan syndrome and elastic fibres', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A tall, thin teenager with long fingers and a chest wall deformity is found to have a dislocated lens and a dilated aortic root. A defect in which protein of the extracellular matrix is responsible?', '["Fibrillin-1", "Elastin", "Type I collagen", "Type III collagen", "Laminin"]', 0, 0, '**Marfan syndrome** is caused by a mutation in **fibrillin-1** (FBN1 gene on chromosome 15), inherited as **autosomal dominant**. Fibrillin forms the **microfibrils** that act as a scaffold for **elastin** in elastic fibres, and it also controls TGF-beta signalling.

## Elastic fibres
| Part | Role |
|---|---|
| **Elastin** (core) | Stretches and recoils (rich in glycine, proline, desmosine cross-links) |
| **Fibrillin microfibrils** (around it) | **Scaffold** for laying down elastin |

Elastic fibres are plentiful in the **aorta**, lungs, skin and the **suspensory ligament of the lens** (zonular fibres).

## Features of Marfan syndrome
```flow
Faulty fibrillin-1
? Body system | Skeleton: tall, long limbs, arachnodactyly (long fingers), chest deformity, scoliosis, joint laxity | Eye: lens dislocation, usually upwards | Heart: aortic root dilation, aortic dissection, mitral valve prolapse
```

> Marfan: fibrillin defect → tall, lens up and out of place, aortic root dilation.', '{"1": "Elastin defects cause **supravalvular aortic stenosis** and **cutis laxa** (loose skin), not the full Marfan picture.\n\n**Would be correct if** the question asked about **Williams syndrome**, which includes elastin gene loss and supravalvular aortic stenosis.", "2": "Type I collagen defects cause **osteogenesis imperfecta**: brittle bones and blue sclerae.\n\n**Would be correct if** the child had **many fractures** and blue sclerae.", "3": "Type III collagen defects cause **vascular Ehlers-Danlos**: thin skin, easy bruising and **arterial or bowel rupture**, without lens dislocation.\n\n**Would be correct if** the patient had **arterial rupture** and translucent skin.", "4": "Laminin is a basement membrane protein. Its defects cause some congenital muscular dystrophies and blistering disorders.\n\n**Would be correct if** the question asked which glycoprotein links cells to **type IV collagen** in the basement membrane."}'),
  ('ANA-0188', 'Anatomy', 'Histology', 'Osteoclasts and osteopetrosis', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A child has dense, brittle bones that fracture easily, anaemia, and blindness from narrowed nerve foramina. X-rays show very white bones with no marrow cavity. Failure of which cell explains this?', '["Osteoblast, from a type I collagen defect", "Osteocyte, from poor nutrient diffusion", "Chondrocyte, from FGFR3 overactivity", "Osteoclast, from a defect such as carbonic anhydrase II deficiency", "Osteoprogenitor cell, from vitamin D deficiency"]', 3, 3, '**Osteopetrosis (''marble bone disease'')** is a genetic failure of **osteoclast** bone resorption. Bone is laid down but **not removed**, so bones become **dense but brittle**, and the **marrow cavity and foramina** are not opened.

## How an osteoclast resorbs bone
```flow
Osteoclast (multinucleated, from monocyte-macrophage line) attaches to bone
Ruffled border seals a resorption bay (Howship''s lacuna)
Carbonic anhydrase II makes H+ ions
Proton pumps acidify the bay: mineral dissolves
Cathepsin K digests the collagen
```
A fault in carbonic anhydrase II, the proton pump or chloride channel stops this.

## Effects of osteopetrosis
| Problem | Reason |
|---|---|
| Fractures | Dense bone is **brittle** |
| **Anaemia**, infections | **No marrow cavity**: extramedullary haemopoiesis, big liver and spleen |
| **Blindness, deafness, facial palsy** | Narrowed **cranial nerve foramina** |

Treatment in severe forms: **bone marrow transplant** (osteoclasts come from marrow cells).

## Bone cells
| Cell | Job |
|---|---|
| Osteoblast | Makes bone matrix (osteoid) |
| Osteocyte | Maintains bone, senses load |
| **Osteoclast** | **Resorbs bone** |

> Bone that cannot be removed: dense, brittle, no marrow = osteoclast failure.', '{"0": "Faulty osteoblast collagen causes **osteogenesis imperfecta**: thin, brittle bones, not dense ones.\n\n**Would be correct if** the X-rays showed **thin bones** with many fractures and blue sclerae.", "1": "Osteocytes sit in lacunae and maintain bone. Poor nutrient supply leads to **bone death (avascular necrosis)**.\n\n**Would be correct if** the question asked about **avascular necrosis** of the femoral head.", "2": "FGFR3 overactivity slows growth plate chondrocytes and causes **achondroplasia** (short limbs, normal trunk).\n\n**Would be correct if** the child had **short limbs** with a normal-sized trunk and large head.", "4": "Vitamin D deficiency causes **poorly mineralised** bone (rickets, osteomalacia), which is soft, not dense.\n\n**Would be correct if** a child had **bowed legs** and a rickety rosary."}'),
  ('ANA-0189', 'Anatomy', 'Histology', 'Mast cells and type I hypersensitivity', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'Within minutes of a bee sting, a woman has widespread itchy hives, swollen lips and wheezing. Which cell, found in connective tissue near blood vessels, released the mediators?', '["Plasma cell, releasing IgG", "Macrophage, releasing interleukin-1", "Mast cell, releasing histamine after IgE cross-linking", "Fibroblast, releasing collagen", "Neutrophil, releasing myeloperoxidase"]', 2, 2, '**Mast cells** sit in **connective tissue near small blood vessels**, especially in skin, airways and gut. Their surfaces carry **IgE** bound to Fc receptors. When an **allergen cross-links** two IgE molecules, the mast cell **degranulates** within minutes: **type I (immediate) hypersensitivity**.

## What mast cells release
| Mediator | Effect |
|---|---|
| **Histamine** (preformed) | Vasodilation, **leaky vessels** (hives, swelling), itching, bronchoconstriction |
| Heparin | Anticoagulant |
| Tryptase | Marker of mast cell activation (measured after anaphylaxis) |
| Leukotrienes, prostaglandins (made fresh) | Strong, longer **bronchoconstriction** |

## The reaction
```flow
First contact: allergen → B cells make IgE → IgE coats mast cells (sensitisation)
Second contact: allergen cross-links IgE on mast cells
Degranulation within minutes
Hives, angioedema, wheeze, low blood pressure (anaphylaxis)
Treatment: IM adrenaline first; then antihistamine, steroid
```

> Minutes after exposure, hives and wheeze: mast cells releasing histamine (IgE-mediated).', '{"0": "Plasma cells make antibodies. They do not release histamine, and IgG is not the antibody of immediate allergy.\n\n**Would be correct if** the question asked which cell **makes the IgE** in the first place (a plasma cell derived from a B cell).", "1": "Macrophages release IL-1 and TNF, causing fever and inflammation over hours, not instant hives.\n\n**Would be correct if** the question asked which cell drives **delayed (type IV)** reactions with T cells, such as a positive tuberculin test.", "3": "Fibroblasts make collagen and ground substance for repair. They do not cause allergic reactions.\n\n**Would be correct if** the question asked which cell lays down **scar tissue**.", "4": "Neutrophils arrive over hours in acute inflammation and kill bacteria with myeloperoxidase.\n\n**Would be correct if** the question asked which cell makes **pus** in a bacterial abscess."}'),
  ('ANA-0190', 'Anatomy', 'Histology', 'Sarcomere structure', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'When a skeletal muscle fibre contracts, which band of the sarcomere stays the same length?', '["I band", "H zone", "Distance between two Z lines", "The whole sarcomere", "A band"]', 0, 4, 'During contraction, **thin (actin) filaments slide** over **thick (myosin) filaments** towards the M line. The filaments themselves **do not shorten**. So the **A band**, which equals the length of the thick filaments, stays **the same**.

## Bands of the sarcomere
| Band | Contains | During contraction |
|---|---|---|
| **A band** (dark) | **Whole length of thick filaments** (with overlapping thin) | **Unchanged** |
| I band (light) | **Thin filaments only** | **Shortens** |
| H zone | **Thick filaments only** (centre of A band) | **Shortens** |
| Z line (disc) | Anchors thin filaments (alpha-actinin) | Lines move closer |
| M line | Centre of thick filaments | |

Sarcomere = from one **Z line to the next**: it shortens.

## Memory aid
```flow
''HI'' shrink: the H zone and the I band get shorter
''A'' stays: the A band (myosin length) does not change
```

> Filaments slide, they do not shrink: A band constant; H and I shorten.', '{"0": "The I band contains only thin filaments and **shortens** as they slide into the A band.\n\n**Would be correct if** the question asked which band **disappears almost completely** in a fully contracted muscle.", "1": "The H zone contains only thick filaments and **shortens** as thin filaments slide in.\n\n**Would be correct if** the question asked which part of the A band **narrows** during contraction.", "2": "Z lines move **closer together** in contraction, so their distance shortens.\n\n**Would be correct if** the question asked what defines the **length of one sarcomere**.", "3": "The sarcomere **shortens** during contraction; that is how the muscle shortens.\n\n**Would be correct if** the question asked about an **isometric** contraction, where overall length does not change (but filaments still interact)."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0191', 'Anatomy', 'Histology', 'Cardiac muscle and intercalated discs', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A section of muscle shows branching cells with one central nucleus each, cross-striations, and dark transverse lines where cells meet end to end. What lets the electrical impulse pass quickly from cell to cell across these lines?', '["Gap junctions in the lateral parts of the intercalated discs", "Desmosomes in the transverse parts of the intercalated discs", "Fascia adherens linking actin filaments", "Tight junctions sealing the cells together", "Motor end plates on each cell"]', 0, 0, 'This is **cardiac muscle**. The dark transverse lines are **intercalated discs**, which hold the cells together and connect them electrically. **Gap junctions** in the discs let ions pass directly between cells, so the heart contracts as one unit (**functional syncytium**).

## Parts of the intercalated disc
| Part | Junction | Role |
|---|---|---|
| Transverse part | **Fascia adherens** | Anchors **actin** of the end sarcomeres |
| Transverse part | **Desmosomes** | Hold cells together under strain (link intermediate filaments) |
| **Lateral part** | **Gap junctions** (connexin 43) | **Electrical coupling** |

## Comparing the three muscle types
| Feature | Skeletal | **Cardiac** | Smooth |
|---|---|---|---|
| Shape | Long cylinders | **Branched** | Spindle |
| Nuclei | **Many, peripheral** | **One or two, central** | One, central |
| Striations | Yes | Yes | No |
| Intercalated discs | No | **Yes** | No |
| T tubules | At A–I junction (triads) | At **Z line** (diads) | None (caveolae) |
| Regeneration | Satellite cells | **Very little** (scar after infarct) | Good |

> Intercalated discs: desmosomes and fascia adherens hold, gap junctions conduct.', '{"1": "Desmosomes hold the cells together mechanically. They do not pass electrical current.\n\n**Would be correct if** the question asked what stops cardiac cells **pulling apart** during contraction.", "2": "Fascia adherens anchor actin to the cell membrane at the disc, transmitting force, not current.\n\n**Would be correct if** the question asked where the **thin filaments** of the last sarcomere attach.", "3": "Cardiac muscle cells are not joined by tight junctions. Tight junctions seal epithelia and the blood-brain barrier.\n\n**Would be correct if** the question asked about the junctions between **brain capillary endothelial cells**.", "4": "Motor end plates are found in **skeletal** muscle, where each fibre is supplied by a motor neuron. The heart contracts by its own conducting system.\n\n**Would be correct if** the question asked how a **skeletal** muscle fibre is stimulated."}'),
  ('ANA-0192', 'Anatomy', 'Histology', 'Muscle regeneration', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'After a heart attack, the dead heart muscle is replaced by a fibrous scar. But after a minor crush injury, skeletal muscle can repair itself with new fibres. Which cells allow skeletal muscle to regenerate?', '["Fibroblasts of the endomysium", "Pericytes around capillaries", "Myoepithelial cells", "Intercalated disc cells", "Satellite cells lying between the sarcolemma and basal lamina"]', 0, 4, '**Satellite cells** are muscle **stem cells** that lie between the **sarcolemma** (cell membrane) and the **basal lamina** of skeletal muscle fibres. After injury they divide and fuse to form new fibres or repair damaged ones. **Cardiac muscle** has almost no such cells, so it heals with a **scar**.

## Repair in the three muscle types
| Muscle | Repair |
|---|---|
| **Skeletal** | **Satellite cells** form new fibres (limited if the injury is large) |
| **Cardiac** | Almost **none**; dead cells replaced by **fibrous scar** |
| Smooth | **Good**: cells can divide (e.g. uterus in pregnancy) and pericytes help |

## After myocardial infarction
```flow
0 to 24 hours: coagulative necrosis begins
1 to 3 days: neutrophils
3 to 7 days: macrophages remove dead tissue (wall weakest: rupture risk)
1 to 2 weeks: granulation tissue
Weeks to months: collagen scar (no new heart muscle)
```

> Skeletal muscle repairs with satellite cells; heart muscle heals with a scar.', '{"0": "Fibroblasts make collagen. In a large injury they form a **scar**, not new muscle fibres.\n\n**Would be correct if** the question asked which cells lay down the **scar** after a heart attack.", "1": "Pericytes around small vessels can help **smooth muscle and vessel** repair, but not skeletal muscle fibres.\n\n**Would be correct if** the question asked which cells help repair **blood vessel walls**.", "2": "Myoepithelial cells surround gland units (sweat, mammary, salivary) and squeeze out secretions.\n\n**Would be correct if** the question asked which cells **eject milk** under the action of oxytocin.", "3": "There are no special ''intercalated disc cells''. The discs are junctions between cardiac cells.\n\n**Would be correct if** the question asked which structures join **cardiac muscle cells**."}'),
  ('ANA-0193', 'Anatomy', 'Histology', 'Duchenne muscular dystrophy', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A 5-year-old boy has trouble climbing stairs and uses his hands to push on his thighs to stand up from the floor. His calves are enlarged and his blood creatine kinase is very high. Which protein is missing?', '["Titin, which anchors myosin to the Z line", "Troponin C, which binds calcium", "Dystrophin, which links actin to the sarcolemma", "Nebulin, which sets the length of thin filaments", "Myosin heavy chain"]', 2, 2, '**Duchenne muscular dystrophy** is an **X-linked recessive** disease (frameshift deletions in the **DMD gene** for **dystrophin**). Dystrophin links the **actin cytoskeleton** inside the muscle fibre to the **dystroglycan complex** in the membrane and the **basal lamina** outside. Without it, the membrane tears during contraction, and fibres die.

## The link that fails
```flow
Actin (inside the fibre)
Dystrophin
Dystroglycan complex in the sarcolemma
Laminin in the basal lamina
Extracellular matrix
```

## Features of Duchenne
| Feature | Reason |
|---|---|
| Boys, about 3 to 5 years | X-linked recessive |
| **Gowers'' sign** (climbing up the legs to stand) | Weak **hip and thigh** muscles |
| **Big calves** (pseudohypertrophy) | Dead muscle replaced by **fat and fibrous tissue** |
| Very high **creatine kinase** | Leaking from damaged fibres |
| Wheelchair by early teens; heart and breathing failure | Progressive |

## Duchenne vs Becker
| | Duchenne | Becker |
|---|---|---|
| Mutation | **Frameshift**: no dystrophin | In-frame: some (faulty) dystrophin |
| Severity | Severe, early | Milder, later |

> Boy + Gowers'' sign + big calves + very high CK = Duchenne (no dystrophin).', '{"0": "Titin is a giant elastic protein from the Z line to the M line. Its defects cause some cardiomyopathies.\n\n**Would be correct if** the question asked which protein gives muscle its **passive elasticity**.", "1": "Troponin C binds calcium to start contraction. Cardiac troponins in the blood are markers of **heart muscle damage**.\n\n**Would be correct if** the question asked which protein **binds calcium** to move tropomyosin.", "3": "Nebulin controls the length of thin filaments in skeletal muscle. Its defect causes **nemaline myopathy**.\n\n**Would be correct if** the question asked about **rod-shaped bodies** in muscle fibres in a floppy infant.", "4": "Myosin heavy chain defects cause **hypertrophic cardiomyopathy** (beta-myosin heavy chain), not this picture.\n\n**Would be correct if** a young athlete died suddenly with a thick, disorganised heart muscle."}'),
  ('ANA-0194', 'Anatomy', 'Histology', 'Gastric parietal cells', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A woman has a large red cell (megaloblastic) anaemia with tingling in her feet. She has antibodies against the cells of her gastric glands that secrete acid. Which cell is destroyed, and what second product of this cell is lost?', '["Chief (zymogenic) cell; pepsinogen", "G cell; gastrin", "Mucous neck cell; mucus", "Enterochromaffin-like cell; histamine", "Parietal (oxyntic) cell; intrinsic factor"]', 0, 4, '**Parietal (oxyntic) cells** in the **body and fundus** of the stomach make **HCl** and **intrinsic factor**. In **pernicious anaemia**, autoantibodies destroy parietal cells (and block intrinsic factor). Without intrinsic factor, **vitamin B12** cannot be absorbed in the **terminal ileum**.

## Cells of the gastric glands
| Cell | Where | Secretes |
|---|---|---|
| **Parietal** (big, pink, ''fried egg'') | Neck and middle of glands, body and fundus | **HCl, intrinsic factor** |
| Chief (zymogenic) | Base of glands | **Pepsinogen**, gastric lipase |
| Mucous neck cells | Neck | Mucus |
| **G cells** | **Antrum** | **Gastrin** (into blood) |
| ECL cells | Body | Histamine |
| D cells | Antrum and body | Somatostatin |

## Pernicious anaemia
```flow
Autoimmune attack on parietal cells (body and fundus)
Less acid (achlorhydria) and less intrinsic factor
B12 not absorbed in terminal ileum
? Effects | Blood: megaloblastic anaemia | Nerves: subacute combined degeneration of the cord, neuropathy
High gastrin (no acid to switch it off); risk of gastric cancer and carcinoid
```

> Parietal cells: acid + intrinsic factor. Lose them: pernicious anaemia.', '{"0": "Chief cells make **pepsinogen**, not acid or intrinsic factor.\n\n**Would be correct if** the question asked which cell at the **base of the gastric glands** makes the precursor of pepsin.", "1": "G cells in the antrum make **gastrin**. Their loss would not cause B12 deficiency. In pernicious anaemia gastrin is actually **high**.\n\n**Would be correct if** the question asked which antral cells release the hormone that is **raised** in pernicious anaemia, because no acid switches them off.", "2": "Mucous neck cells make protective mucus. Their loss does not cause B12 deficiency.\n\n**Would be correct if** the question asked which cells protect the **gastric lining** with mucus and bicarbonate.", "3": "ECL cells release **histamine**, which stimulates parietal cells. They are not destroyed in pernicious anaemia.\n\n**Would be correct if** the question asked which cell''s histamine is blocked by **H2 antagonists** such as famotidine."}'),
  ('ANA-0195', 'Anatomy', 'Histology', 'Type II pneumocytes and surfactant', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A baby born at 28 weeks becomes breathless soon after birth, with grunting and a ''ground-glass'' chest X-ray. Which cells in the lung were not yet producing enough of a key substance?', '["Type I pneumocytes, forming the air-blood barrier", "Clara (club) cells, producing secretory proteins", "Alveolar macrophages (dust cells)", "Type II pneumocytes, producing surfactant", "Goblet cells, producing mucus"]', 3, 3, '**Type II pneumocytes** are cuboidal cells in the alveolar wall that make **surfactant** (mainly **dipalmitoylphosphatidylcholine**, lecithin). Surfactant lowers **surface tension**, stopping small alveoli from collapsing on breathing out. It is made in enough amounts from about **34 to 35 weeks**, so premature babies get **neonatal respiratory distress syndrome**.

## Cells of the alveolus
| Cell | Shape | Share of cells / surface | Job |
|---|---|---|---|
| Type I pneumocyte | **Flat** | ~40% of cells, **~95% of surface** | Thin air-blood barrier for gas exchange |
| **Type II pneumocyte** | **Cuboidal**, lamellar bodies | ~60% of cells, ~5% of surface | **Surfactant**; **stem cells** that replace type I cells |
| Alveolar macrophage | | | Removes dust and germs |

## Preventing and treating neonatal RDS
```flow
Preterm delivery expected
Give the mother corticosteroids (speeds surfactant production)
After birth: surfactant through the tube into the lungs, CPAP
Lecithin to sphingomyelin ratio in amniotic fluid above 2 suggests mature lungs
```

> Type II pneumocytes make surfactant; too little in premature babies causes RDS.', '{"0": "Type I pneumocytes form the **thin barrier for gas exchange**. They do not make surfactant.\n\n**Would be correct if** the question asked which cells cover **most of the alveolar surface**.", "1": "Club (Clara) cells line the **bronchioles**, secrete protective proteins and detoxify substances. They do not make the main alveolar surfactant.\n\n**Would be correct if** the question asked which non-ciliated cells line the **terminal bronchioles**.", "2": "Alveolar macrophages clear dust and microbes. They also break down old surfactant but do not make it.\n\n**Would be correct if** the question asked about **''heart failure cells''** that contain haemosiderin in the alveoli.", "4": "Goblet cells make mucus in the **larger airways**, not in the alveoli.\n\n**Would be correct if** the question asked which cells **increase in number** in the bronchi of smokers with chronic bronchitis."}'),
  ('ANA-0196', 'Anatomy', 'Histology', 'Liver sinusoid cells', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'In chronic liver injury from alcohol or viral hepatitis, which cells in the space of Disse change from storing vitamin A to laying down collagen, causing cirrhosis?', '["Kupffer cells", "Hepatic stellate (Ito) cells", "Sinusoidal endothelial cells", "Hepatocytes", "Cholangiocytes"]', 1, 1, '**Hepatic stellate (Ito) cells** lie in the **space of Disse**, between the sinusoid lining and hepatocytes. Normally they **store vitamin A** in fat droplets. When the liver is injured, they become **myofibroblast-like** and lay down **collagen**: the main cause of **fibrosis and cirrhosis**.

## Cells of the liver sinusoid
| Cell | Location | Job |
|---|---|---|
| Sinusoidal endothelial cells | Line the sinusoid; **fenestrated**, no basement membrane | Let plasma reach hepatocytes |
| **Kupffer cells** | Inside the sinusoid | **Macrophages**: remove old red cells, bacteria from portal blood |
| **Stellate (Ito) cells** | **Space of Disse** | **Store vitamin A**; make collagen in injury |
| Hepatocytes | Plates of cells | Metabolism, bile, proteins |

## From injury to cirrhosis
```flow
Liver injury (alcohol, hepatitis B or C, fatty liver)
Kupffer cells release cytokines (TGF-beta)
Stellate cells activate: lose vitamin A, become myofibroblasts
Lay down type I and III collagen in the space of Disse
Sinusoids lose their windows (capillarisation)
Fibrous bands and regenerating nodules: cirrhosis
```

> Ito cells: vitamin A store turned scar maker in cirrhosis.', '{"0": "Kupffer cells are **macrophages**. They drive inflammation but do not lay down most of the collagen.\n\n**Would be correct if** the question asked which liver cells **remove old red cells and bacteria** from portal blood.", "2": "Endothelial cells line the sinusoids with **fenestrations**. In cirrhosis they lose these windows but are not the main collagen makers.\n\n**Would be correct if** the question asked which cells have **open pores** and no basement membrane in the normal liver.", "3": "Hepatocytes are the main working cells; they die and regenerate in injury, but do not make the scar.\n\n**Would be correct if** the question asked which cells make **albumin and clotting factors**.", "4": "Cholangiocytes line the **bile ducts**. They proliferate in biliary disease (ductular reaction).\n\n**Would be correct if** the question asked which cells are attacked in **primary biliary cholangitis**."}'),
  ('ANA-0197', 'Anatomy', 'Histology', 'Glomerular filtration barrier', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A child has heavy protein in the urine, low blood albumin and swelling around the eyes. Kidney biopsy looks normal on light microscopy, but electron microscopy shows effacement (flattening) of the foot processes of the cells covering the glomerular capillaries. Which cells are these?', '["Podocytes (visceral epithelial cells of Bowman''s capsule)", "Mesangial cells", "Parietal epithelial cells of Bowman''s capsule", "Juxtaglomerular cells", "Fenestrated endothelial cells"]', 0, 0, '**Podocytes** wrap the glomerular capillaries with interlocking **foot processes**. The **slit diaphragms** between them (made of **nephrin**) are the last barrier stopping protein leaking into urine. Flattening of the foot processes is the key finding of **minimal change disease**, the commonest cause of **nephrotic syndrome in children**.

## The three layers of the filtration barrier
| Layer | Feature | Blocks |
|---|---|---|
| Capillary endothelium | **Fenestrated** (holes) | Blood cells |
| **Glomerular basement membrane** | Type IV collagen, **negative charge** (heparan sulfate) | Large and negatively charged proteins (albumin) |
| **Podocyte foot processes** | **Slit diaphragms** (nephrin) | Remaining proteins |

## Minimal change disease
```flow
Child with nephrotic syndrome
Light microscopy: normal glomeruli
Electron microscopy: effaced podocyte foot processes
Loss of negative charge: albumin leaks (selective proteinuria)
Responds well to steroids
```

> Podocyte foot processes flattened: minimal change disease.', '{"1": "Mesangial cells support the capillary loops, take up trapped material and can contract. They increase in IgA nephropathy.\n\n**Would be correct if** the biopsy showed **IgA deposits in the mesangium** after a sore throat with blood in the urine.", "2": "Parietal cells line the **outer** wall of Bowman''s capsule. Their proliferation forms **crescents** in rapidly progressive glomerulonephritis.\n\n**Would be correct if** the biopsy showed **crescents** in Bowman''s space.", "3": "Juxtaglomerular cells are modified smooth muscle cells in the afferent arteriole that release **renin**.\n\n**Would be correct if** the question asked which cells release **renin** when blood pressure falls.", "4": "Endothelial cells have **pores** that let plasma through but keep cells in. They do not have foot processes.\n\n**Would be correct if** the question asked which layer stops **red blood cells** entering the filtrate."}'),
  ('ANA-0198', 'Anatomy', 'Histology', 'Zones of the adrenal cortex', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A man has high blood pressure and low potassium. A tumour is found in the outermost layer of the adrenal cortex. Which hormone does it make?', '["Cortisol", "Aldosterone", "Androgens (DHEA)", "Adrenaline", "Noradrenaline"]', 1, 1, 'The adrenal cortex has **three zones**, each making a different class of steroid. The **outermost**, **zona glomerulosa**, makes **aldosterone**. An aldosterone-secreting adenoma (**Conn''s syndrome**) causes **high blood pressure** (salt and water kept) and **low potassium** (potassium lost in urine).

## Layers of the adrenal gland, outside to inside: ''GFR''
| Zone | Hormone | Controlled by | Memory aid |
|---|---|---|---|
| **Zona Glomerulosa** | **Aldosterone** (mineralocorticoid) | **Renin-angiotensin II**, high K+ | **Salt** |
| Zona Fasciculata | **Cortisol** (glucocorticoid) | ACTH | **Sugar** |
| Zona Reticularis | **Androgens** (DHEA) | ACTH | **Sex** |
| Medulla | **Adrenaline**, noradrenaline | Sympathetic (preganglionic) nerves | |

''The deeper you go, the sweeter it gets'': **salt, sugar, sex**.

## Conn''s syndrome
```flow
Aldosterone-secreting adenoma in the zona glomerulosa
More sodium and water kept, more potassium and H+ lost
High blood pressure, low potassium, metabolic alkalosis
Renin LOW (switched off by the high blood pressure)
```

> Outer zone = glomerulosa = aldosterone = salt.', '{"0": "Cortisol comes from the **zona fasciculata**, the middle zone. Excess causes **Cushing''s syndrome**.\n\n**Would be correct if** the patient had central obesity, purple stretch marks, a moon face and high blood sugar.", "2": "Androgens come from the **zona reticularis**, the innermost cortical zone.\n\n**Would be correct if** a woman had **excess hair and deepening voice** from an adrenal tumour.", "3": "Adrenaline comes from the **medulla** (chromaffin cells), not the cortex. Excess causes episodes of high blood pressure, headache, sweating and palpitations.\n\n**Would be correct if** the patient had a **phaeochromocytoma** with attacks of palpitations and sweating.", "4": "Noradrenaline also comes from the **medulla**.\n\n**Would be correct if** the question asked which hormone is the main product of **extra-adrenal** phaeochromocytomas (paragangliomas)."}'),
  ('ANA-0199', 'Anatomy', 'Histology', 'Thyroid parafollicular cells', 'moderate', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A thyroid lump is removed. Histology shows a tumour of cells that lie between the follicles, with amyloid in the stroma. The patient''s blood calcitonin is very high. From which cells did the tumour arise, and what is their embryonic origin?', '["Follicular cells, from the floor of the pharynx (thyroglossal duct)", "Parafollicular cells, from the 2nd pharyngeal arch", "Chief cells of the parathyroid, from the 3rd pouch", "Parafollicular (C) cells, from neural crest via the ultimobranchial body (4th pouch)", "Follicular cells, from the 4th pharyngeal cleft"]', 3, 3, '**Parafollicular (C) cells** lie **between the thyroid follicles** and secrete **calcitonin**, which lowers blood calcium by slowing osteoclasts. A tumour of these cells is a **medullary thyroid carcinoma**, which often contains **amyloid** (from calcitonin).

## Two cell types in the thyroid
| Cell | Origin | Product |
|---|---|---|
| **Follicular** | **Endoderm** of the pharyngeal floor (foramen caecum) | **T3, T4** (stored as thyroglobulin) |
| **Parafollicular (C)** | **Neural crest** → **ultimobranchial body** (4th / 5th pouch) | **Calcitonin** |

## Thyroid cancers
| Cancer | Cell | Notes |
|---|---|---|
| Papillary | Follicular | Commonest; Orphan Annie nuclei, psammoma bodies |
| Follicular | Follicular | Spreads by blood |
| **Medullary** | **C cells** | **Calcitonin**, amyloid; **MEN 2A and 2B** (RET gene) |
| Anaplastic | Follicular | Elderly, very aggressive |

```flow
Medullary carcinoma found
Check for MEN 2 (RET mutation)
? Also look for | Phaeochromocytoma (check before surgery) | Parathyroid hyperplasia (MEN 2A)
```

> C cells: calcitonin, neural crest origin, medullary carcinoma with amyloid.', '{"0": "Follicular cells come from the **pharyngeal floor** and make thyroid hormones, not calcitonin.\n\n**Would be correct if** the tumour made **thyroglobulin** and was a papillary or follicular carcinoma.", "1": "The cell type is right, but the 2nd arch forms structures such as the stapes and facial muscles, not C cells.\n\n**Would be correct if** the question asked which arch forms the **muscles of facial expression**.", "2": "Parathyroid chief cells make **PTH**, which **raises** calcium. The inferior parathyroids come from the 3rd pouch.\n\n**Would be correct if** the patient had **high calcium** from a parathyroid adenoma.", "4": "Follicular cells do not come from a pharyngeal cleft. The 1st cleft forms the external ear canal; others usually disappear.\n\n**Would be correct if** the question asked about a **branchial cyst** from a persistent cervical sinus (2nd cleft)."}'),
  ('ANA-0200', 'Anatomy', 'Histology', 'Duodenum: Brunner''s glands', 'easy', 'BRS Cell Biology and Histology; Junqueira Basic Histology', 'A biopsy of the small intestine shows villi, and in the submucosa there are many coiled mucous glands. Which part of the gut is this, and what do these glands secrete?', '["Jejunum; digestive enzymes", "Ileum; intrinsic factor", "Colon; bicarbonate-rich mucus", "Duodenum; alkaline mucus that neutralises stomach acid", "Stomach; pepsinogen"]', 3, 3, '**Brunner''s glands** are found in the **submucosa of the duodenum** only. They secrete **alkaline mucus** (rich in bicarbonate) that protects the duodenum from **acid chyme** coming from the stomach. Their presence identifies the duodenum on a slide.

## Telling the parts of the gut apart on a slide
| Part | Key feature |
|---|---|
| **Duodenum** | Villi + **Brunner''s glands in the submucosa** |
| Jejunum | Tall, leaf-like villi; many **plicae circulares**; no Brunner''s glands; no Peyer''s patches |
| Ileum | Shorter villi; **Peyer''s patches** (lymphoid tissue in the submucosa) |
| Colon | **No villi**; straight crypts with many **goblet cells**; taeniae coli |
| Stomach | Gastric pits and glands; no villi |

## Other secretions of the small intestine
- **Paneth cells** (base of crypts): **lysozyme and defensins** (antibacterial).
- Goblet cells: mucus.
- Enteroendocrine cells: **secretin, CCK**.

```flow
Acid chyme enters the duodenum
Secretin released → pancreas sends bicarbonate
Brunner''s glands add alkaline mucus
Duodenal lining protected; pancreatic enzymes work at neutral pH
```

> Villi plus submucosal glands = duodenum (Brunner''s glands).', '{"0": "The jejunum has tall villi but **no** submucosal glands. Its brush border enzymes are on the cell surface, not from glands.\n\n**Would be correct if** the slide showed tall villi and many plicae with **no** submucosal glands or Peyer''s patches.", "1": "The ileum has **Peyer''s patches**, not Brunner''s glands, and intrinsic factor comes from the **stomach**.\n\n**Would be correct if** the slide showed **large lymphoid follicles** in the submucosa.", "2": "The colon has **no villi**.\n\n**Would be correct if** the slide showed straight crypts full of **goblet cells** with no villi.", "4": "The stomach has no villi and its glands are in the **mucosa**, not the submucosa.\n\n**Would be correct if** the slide showed **gastric pits** with parietal and chief cells."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Histology'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0181' AND 'ANA-0200';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 200) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 200);
