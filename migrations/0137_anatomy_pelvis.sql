-- PGET Paper I and FCPS Part 1: Anatomy, Pelvis and perineum, 20 questions (ANA-0081 to ANA-0100).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0081', 'Anatomy', 'Pelvis and perineum', 'Pudendal nerve block', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'To relieve pain during the second stage of labour, an obstetrician puts a finger in the vagina and feels a bony point on the side wall of the pelvis. The needle is aimed at this point, just below the pelvic floor, to block the pudendal nerve. What is this bony landmark?', '["Ischial tuberosity", "Sacral promontory", "Pubic tubercle", "Anterior superior iliac spine", "Ischial spine"]', 0, 4, 'The **pudendal nerve** (S2, S3, S4) leaves the pelvis through the **greater sciatic foramen**, hooks around the **ischial spine** (on the sacrospinous ligament), then re-enters through the **lesser sciatic foramen** into the **pudendal (Alcock''s) canal**. The ischial spine is felt through the side wall of the vagina.

## Course of the pudendal nerve
```flow
Sacral plexus (S2 to S4)
Out of the pelvis through the greater sciatic foramen, below piriformis
Crosses the back of the ischial spine (sacrospinous ligament): block here
In through the lesser sciatic foramen
Pudendal canal on the side wall of the ischioanal fossa
? Branches | Inferior rectal nerve: external anal sphincter, perianal skin | Perineal nerve: perineal muscles, labial or scrotal skin | Dorsal nerve of clitoris or penis
```

## What a pudendal block numbs, and what it does not
| Numbed | Not numbed |
|---|---|
| Lower vagina, vulva, perineum | **Upper vagina, cervix and uterus** (pain from contractions goes with sympathetic fibres to T10 to L1) |
| Perineal muscles (helps episiotomy and forceps) | Front of the labia (ilioinguinal and genitofemoral nerves) |

> Feel the ischial spine through the vagina; the pudendal nerve hooks around it.', '{"0": "The ischial tuberosity is the landmark for the **transperineal (through the skin)** route: the needle goes in beside its medial side.\n\n**Would be correct if** the question asked about a pudendal block done **through the skin of the perineum**, not through the vagina.", "1": "The sacral promontory is felt at the back of the pelvic inlet and is used to measure the **diagonal conjugate**.\n\n**Would be correct if** the question asked which landmark is felt to measure the **diagonal conjugate** on vaginal examination.", "2": "The pubic tubercle is at the front of the pelvis and marks the attachment of the inguinal ligament.\n\n**Would be correct if** the question asked which landmark separates an **inguinal hernia** (above and medial) from a **femoral hernia** (below and lateral).", "3": "The ASIS is at the front of the iliac crest and is not felt from inside the vagina.\n\n**Would be correct if** the question asked where the **lateral femoral cutaneous nerve** can be trapped (meralgia paraesthetica)."}'),
  ('ANA-0082', 'Anatomy', 'Pelvis and perineum', 'Ureter and uterine artery in hysterectomy', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'After a difficult hysterectomy, a woman develops loin pain and fever, and imaging shows hydronephrosis on one side. Near the cervix, which structure was most likely clamped by mistake while the surgeon tied the uterine artery?', '["Internal iliac artery, which gives off the uterine artery", "Obturator nerve, which runs along the side wall of the pelvis", "Ovarian artery, in the suspensory ligament of the ovary", "Ureter, which passes below the uterine artery about 1 to 2 cm lateral to the cervix", "Round ligament of the uterus, in the broad ligament"]', 3, 3, 'Near the side of the cervix, the **uterine artery** crosses **over** the **ureter**: "**water under the bridge**". When clamping the artery, the ureter just below can be caught, tied or cut, causing **hydronephrosis**.

## The crossing in the base of the broad ligament
| Structure | Position |
|---|---|
| **Uterine artery** | Above (the bridge), running medially to the uterus |
| **Ureter** | Below (the water), running forwards to the bladder |
| Distance from the cervix | About **1.5 to 2 cm** lateral to it, at the level of the internal os |

## Other places the ureter is at risk in pelvic surgery
```flow
Pelvic brim: where the ovarian vessels in the suspensory ligament cross near it (clamping the ovarian vessels)
Base of the broad ligament: under the uterine artery (hysterectomy)
Lateral fornix of the vagina: close to the cervix
Entry into the bladder: during repair of the vaginal vault
```

> Water (ureter) under the bridge (uterine artery), just lateral to the cervix.', '{"0": "The internal iliac artery lies higher, on the pelvic side wall. It is tied on purpose to control severe bleeding, and tying it would not cause hydronephrosis.\n\n**Would be correct if** the question asked which artery may be tied to control **severe postpartum bleeding** when other measures fail.", "1": "The obturator nerve runs on the side wall of the pelvis to the obturator canal. Injury causes weak adduction of the thigh and numbness on the inner thigh, not hydronephrosis.\n\n**Would be correct if** the patient had **weakness of hip adduction** after removal of pelvic side-wall lymph nodes.", "2": "The ovarian artery is in the suspensory ligament, near the **pelvic brim**. The ureter is at risk there too, but the question places the injury next to the cervix.\n\n**Would be correct if** the injury happened while **clamping the suspensory (infundibulopelvic) ligament** during removal of the ovary.", "4": "The round ligament runs from the uterus to the deep inguinal ring. It contains no structure whose injury causes hydronephrosis.\n\n**Would be correct if** the question asked which ligament carries **lymph from the uterine fundus near the tube to the superficial inguinal nodes**."}'),
  ('ANA-0083', 'Anatomy', 'Pelvis and perineum', 'Rupture of the spongy urethra', 'hard', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A man falls astride a metal beam and cannot pass urine. Soon the scrotum, penis and lower front of the abdominal wall swell up with urine, but the swelling does not spread into the thighs or the anal region. Which part of the urethra is torn, and what limits the spread of urine?', '["Membranous urethra; the perineal membrane", "Prostatic urethra; the puboprostatic ligaments", "Spongy urethra; the deep fascia of the thigh blocks spread upwards", "Spongy (penile, bulbar) urethra; the attachments of Colles'' fascia", "Membranous urethra; the pelvic diaphragm"]', 3, 3, 'A **straddle injury** crushes the **bulb of the penis** against the pubis and tears the **spongy (bulbar) urethra**. Urine leaks into the **superficial perineal pouch**, bounded by **Colles'' fascia** (membranous layer of superficial fascia).

## Why the urine goes where it goes
| Colles'' fascia is attached to | So urine cannot spread |
|---|---|
| **Fascia lata** just below the inguinal ligament | Into the **thighs** |
| **Posterior border of the perineal membrane** | Back into the **anal region** (ischioanal fossa) |
| Ischiopubic rami | Laterally |

It is continuous with the **dartos** of the scrotum and penis and with **Scarpa''s fascia** of the abdominal wall, so urine spreads into the **scrotum, penis and up the anterior abdominal wall**.

## Compare the two urethral injuries
```flow
? Mechanism of injury | Straddle fall: spongy urethra torn below the perineal membrane, urine in superficial pouch, scrotum and abdominal wall | Pelvic fracture: membranous urethra torn above the perineal membrane, urine around the prostate and bladder (deep pouch and extraperitoneal space), high-riding prostate on rectal exam
```

> Straddle injury: urine fills the scrotum, penis and lower abdominal wall but stays out of the thighs.', '{"0": "A membranous urethra tear (usually with a **pelvic fracture**) leaks urine **above** the perineal membrane into the deep pouch and around the prostate and bladder, not into the scrotum at first.\n\n**Would be correct if** the patient had a **fractured pelvis**, blood at the meatus and a high-riding prostate on rectal examination.", "1": "The prostatic urethra lies inside the prostate, above the pelvic floor. It is rarely torn by a fall astride.\n\n**Would be correct if** the question asked about urethral injury during **transurethral resection of the prostate**.", "2": "The part of the urethra is right, but the reason is wrong: the spread into the thigh is stopped by **Colles'' (and Scarpa''s) fascia fusing with the fascia lata**, not by the fascia lata blocking spread upwards. Urine does spread **up** the abdominal wall.\n\n**Would be correct if** the question asked which fascia **Scarpa''s fascia** fuses with just below the inguinal ligament: the fascia lata.", "4": "The pelvic diaphragm (levator ani) lies above the deep pouch. A membranous tear leaks into the deep pouch, not past the pelvic diaphragm into the scrotum.\n\n**Would be correct if** the question asked which layer separates the **pelvic cavity** from the **ischioanal fossa** below."}'),
  ('ANA-0084', 'Anatomy', 'Pelvis and perineum', 'Rectouterine pouch and culdocentesis', 'easy', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A woman with a missed period has sudden lower abdominal pain and is pale with low blood pressure. A ruptured ectopic pregnancy is suspected. Where should a needle be passed to aspirate blood from the lowest point of her peritoneal cavity?', '["Through the anterior fornix into the vesicouterine pouch", "Through the posterior fornix of the vagina into the rectouterine pouch (of Douglas)", "Through the lateral fornix into the broad ligament", "Through the anterior abdominal wall into the hepatorenal pouch", "Through the perineum into the ischioanal fossa"]', 1, 1, 'In a woman the **rectouterine pouch (pouch of Douglas)** is the **lowest part of the peritoneal cavity** when upright, so blood from a ruptured ectopic pregnancy collects there. It lies directly behind the **posterior fornix of the vagina**, covered only by the vaginal wall and peritoneum.

## Culdocentesis
```flow
Speculum in the vagina; the cervix is held forward
Needle through the posterior fornix, in the midline (between the uterosacral ligaments)
Enters the rectouterine pouch
? What comes back | Non-clotting blood: bleeding into the peritoneum (ruptured ectopic or cyst) | Pus: pelvic abscess | Clear fluid: normal small amount
```
(Ultrasound has largely replaced this test, but the anatomy is the same.)

## Pelvic peritoneal pouches in a woman
| Pouch | Between | Depth |
|---|---|---|
| Vesicouterine | Bladder and uterus | Shallow |
| **Rectouterine (Douglas)** | **Rectum and uterus, posterior fornix** | **Deepest** |

> Posterior fornix: the thinnest wall between the vagina and the pouch of Douglas.', '{"0": "The vesicouterine pouch is **shallow** and lies in front of the uterus, so fluid collects there less. The bladder is also in the way.\n\n**Would be correct if** the question asked which pouch lies **between the bladder and the uterus**.", "2": "Through the lateral fornix the needle would risk the **uterine vessels and ureter** at the base of the broad ligament.\n\n**Would be correct if** the question asked which fornix lies close to the **ureter**, which can be felt there in some women.", "3": "The hepatorenal pouch is the lowest point of the **upper** abdomen in a **lying** patient and is used in a FAST scan, not for needle aspiration.\n\n**Would be correct if** the question asked where blood is first seen on a **FAST ultrasound** of the right upper quadrant.", "4": "The ischioanal fossa lies **outside** the peritoneal cavity, below the pelvic floor.\n\n**Would be correct if** the question asked where a **perianal (ischioanal) abscess** is drained."}'),
  ('ANA-0085', 'Anatomy', 'Pelvis and perineum', 'Haemorrhoids and the pectinate line', 'easy', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A man has bright red bleeding on the toilet paper after passing stools, but no pain. Proctoscopy shows swollen vascular cushions above the pectinate line. Why are these painless?', '["They are supplied by the pudendal nerve, which carries only motor fibres", "Above the pectinate line the lining has visceral (autonomic) innervation, which does not feel cutting or pricking", "The inferior rectal nerve supplies them and is pressure-sensitive only", "They drain into the inferior rectal veins, which have no nerve supply", "The lining above the pectinate line is stratified squamous epithelium without nerves"]', 1, 1, 'The **pectinate (dentate) line** divides the anal canal into an upper part from the **gut (endoderm)** and a lower part from the **skin (ectoderm)**. Almost everything changes at this line.

## Above and below the pectinate line
| Feature | **Above** (internal haemorrhoids) | **Below** (external haemorrhoids) |
|---|---|---|
| Lining | Columnar (mucosa) | Stratified squamous (skin) |
| **Nerves** | **Visceral (autonomic)**: feels stretch only, **painless** | **Somatic: inferior rectal nerve** (pudendal), **very painful** |
| Arteries | Superior rectal (from IMA) | Inferior rectal (from internal pudendal) |
| Veins | Superior rectal vein to **portal** system | Inferior rectal vein to **caval** system |
| Lymph | **Internal iliac** nodes | **Superficial inguinal** nodes |
| Cancer type | Adenocarcinoma | Squamous cell carcinoma |

## Grading internal haemorrhoids
```flow
Grade 1: bleed, do not prolapse
Grade 2: prolapse on straining, go back on their own
Grade 3: prolapse, need pushing back
Grade 4: stay prolapsed
```

> Above the line: painless bleeding; below the line: painful lumps.', '{"0": "The pudendal nerve (via the inferior rectal nerve) carries **sensory** fibres and supplies the skin **below** the line, which is very sensitive.\n\n**Would be correct if** the question asked which nerve makes **external haemorrhoids and anal fissures** so painful.", "2": "The inferior rectal nerve supplies the area **below** the pectinate line and carries sharp pain and touch.\n\n**Would be correct if** the question asked why a **thrombosed external haemorrhoid** is acutely painful.", "3": "Internal haemorrhoids drain into the **superior** rectal veins (portal system). Veins do not determine pain anyway.\n\n**Would be correct if** the question asked which veins drain the area **below** the pectinate line: inferior rectal veins to the internal pudendal and internal iliac veins.", "4": "Above the line the lining is **columnar** mucosa. Stratified squamous epithelium lies **below** the line, and it is well supplied by nerves.\n\n**Would be correct if** the question asked which type of epithelium lines the anal canal **below** the pectinate line."}'),
  ('ANA-0086', 'Anatomy', 'Pelvis and perineum', 'Prostate: lobes and zones', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A 68-year-old man has a hard, irregular nodule felt on digital rectal examination and a raised PSA. Later he develops back pain from spread to the lumbar vertebrae. Which part of the prostate is this cancer most likely to arise from, and by which route did it reach the spine?', '["Median lobe (transition zone); through the internal iliac lymph nodes", "Median lobe (transition zone); through the vertebral venous plexus", "Posterior lobe (peripheral zone); through the prostatic venous plexus into the valveless vertebral venous plexus", "Anterior lobe; through the ejaculatory ducts", "Posterior lobe (peripheral zone); through the superior rectal vein to the liver"]', 2, 2, '**Prostate cancer** usually starts in the **posterior lobe (peripheral zone)**, which lies against the rectum, so it is **felt on rectal examination**. It spreads to bone through the **valveless vertebral venous plexus (Batson''s plexus)**.

## Benign enlargement vs cancer
| Feature | **Cancer** | Benign prostatic hyperplasia |
|---|---|---|
| Site | **Posterior lobe / peripheral zone** | **Median lobe / transition zone** (around the urethra) |
| Rectal examination | Hard, irregular nodule; midline groove lost | Smooth, rubbery, enlarged; groove kept |
| Early symptoms | Often **none** (away from the urethra) | Urinary: frequency, nocturia, weak stream, retention |

## Route to the spine
```flow
Prostatic venous plexus (around the prostate)
Connects with the internal vertebral venous plexus (no valves)
Raised abdominal pressure (coughing, straining) pushes blood backwards
Cancer cells reach the lumbar vertebrae, pelvis and skull
Bone pain; sclerotic (osteoblastic) deposits on X-ray
```

> Cancer: posterior lobe, felt on rectal exam, spreads to the spine by Batson''s plexus. BPH: median lobe, blocks the urethra.', '{"0": "The median lobe (transition zone) is the usual site of **benign** enlargement, and lymph spread does not explain vertebral deposits.\n\n**Would be correct if** the question asked where **benign prostatic hyperplasia** begins, causing frequency and nocturia.", "1": "The route is right, but the median lobe is the usual site of **benign** enlargement, not cancer.\n\n**Would be correct if** the question asked which lobe enlarges to **lift the bladder neck** (the uvula) and block urine outflow.", "3": "The anterior lobe has little glandular tissue and seldom gives rise to cancer. Cancer does not spread to the spine along the ejaculatory ducts.\n\n**Would be correct if** the question asked which part of the prostate lies **in front of the urethra** and is mostly fibromuscular.", "4": "The site is right, but the prostate does not drain into the superior rectal (portal) vein, and spread to the spine does not go through the liver.\n\n**Would be correct if** the question asked how **rectal cancer** above the pectinate line spreads to the **liver**."}'),
  ('ANA-0087', 'Anatomy', 'Pelvis and perineum', 'Nerves of erection and prostatectomy', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'After a radical prostatectomy, a man can no longer get an erection. Which nerves were most likely damaged, and what is their origin?', '["Pudendal nerve, carrying somatic fibres from S2 to S4", "Cavernous nerves, carrying parasympathetic fibres from the pelvic splanchnic nerves (S2 to S4)", "Hypogastric nerves, carrying sympathetic fibres from L1 and L2", "Ilioinguinal nerve, from L1", "Genitofemoral nerve, from L1 and L2"]', 1, 1, 'Erection is a **parasympathetic** response. The fibres come from **S2 to S4** in the **pelvic splanchnic nerves**, run through the inferior hypogastric (pelvic) plexus, and reach the penis as the **cavernous nerves**, which run in the **neurovascular bundles beside the prostate**. They are easily damaged in prostate surgery.

## Nerves of male sexual function: "Point, Squeeze and Shoot"
| Phase | Nerve type | Nerves | Segments |
|---|---|---|---|
| **Erection (Point)** | **Parasympathetic** | **Pelvic splanchnic → cavernous nerves** | **S2 to S4** |
| Emission (Squeeze) | Sympathetic | Lumbar splanchnics, hypogastric nerves | L1, L2 |
| Ejaculation (Shoot) | Somatic | Pudendal (bulbospongiosus, ischiocavernosus) | S2 to S4 |

## How erection happens
```flow
Parasympathetic signal (cavernous nerves)
Nitric oxide released in the corpora cavernosa
Arteries (helicine arteries) relax and blood flows in
Spaces in the corpora fill and press the veins against the tunica albuginea
Blood is trapped: erection
```

> "Point and Shoot": parasympathetic points (erection), somatic shoots (ejaculation), sympathetic squeezes (emission).', '{"0": "The pudendal nerve supplies the **skin of the penis** and the **bulbospongiosus and ischiocavernosus** muscles. It helps sensation and ejaculation, but the nerves that start the erection are parasympathetic.\n\n**Would be correct if** the question asked about loss of **sensation of the penis** or weak **ejaculation** (rhythmic contraction).", "2": "Sympathetic fibres from L1 and L2 cause **emission**: moving sperm into the prostatic urethra and closing the bladder neck.\n\n**Would be correct if** the man had **dry ejaculation** (or retrograde ejaculation) after damage to the sympathetic chain or hypogastric plexus, as in retroperitoneal lymph node surgery.", "3": "The ilioinguinal nerve supplies skin of the **upper medial thigh, root of the penis and front of the scrotum**. It has no role in erection.\n\n**Would be correct if** the patient had **numbness of the front of the scrotum** after an inguinal hernia repair.", "4": "The genital branch of the genitofemoral nerve supplies the **cremaster** muscle and some scrotal skin.\n\n**Would be correct if** the question asked which nerve carries the motor part of the **cremasteric reflex**."}'),
  ('ANA-0088', 'Anatomy', 'Pelvis and perineum', 'Referred pain from the ovary', 'hard', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A woman with a large ovarian cyst lying against the side wall of the pelvis has pain on the inner side of her thigh. Which nerve explains this pain?', '["Obturator nerve, which runs on the lateral pelvic wall next to the ovarian fossa", "Femoral nerve, which runs in the groove between iliacus and psoas", "Pudendal nerve, which leaves the pelvis around the ischial spine", "Lateral femoral cutaneous nerve, which crosses the iliacus", "Sciatic nerve, which leaves the pelvis below piriformis"]', 0, 0, 'The **ovary** lies in the **ovarian fossa** on the side wall of the pelvis. The **obturator nerve** (L2 to L4) runs just behind it, on its way to the **obturator canal**. An enlarged or inflamed ovary can press on the nerve, causing pain on the **medial side of the thigh** (the nerve''s skin area).

## The ovarian fossa
| Boundary | Structure |
|---|---|
| Front | Obliterated umbilical artery |
| Back | Ureter and internal iliac vessels |
| Floor | **Obturator nerve and vessels** on obturator internus |

## The obturator nerve
```flow
Lumbar plexus (L2 to L4)
Medial border of psoas
Lateral pelvic wall, behind the ovary
Obturator canal
? Supplies | Muscles: adductors of the thigh (adductor longus, brevis, part of magnus, gracilis, obturator externus) | Skin: medial thigh | Joints: hip and knee (so hip disease can hurt in the knee)
```

> Ovary on the side wall + obturator nerve beneath it = pain on the inner thigh.', '{"1": "The femoral nerve runs **outside the pelvis** proper, in the groove between psoas and iliacus, far from the ovary. Its skin area is the **front** of the thigh.\n\n**Would be correct if** the pain were on the **front of the thigh** and the knee jerk were weak, for example from a psoas haematoma.", "2": "The pudendal nerve supplies the **perineum**, not the thigh.\n\n**Would be correct if** the pain were in the **vulva and perineum**.", "3": "The lateral femoral cutaneous nerve supplies the skin of the **outer** thigh and lies on iliacus in the iliac fossa, not the pelvic side wall.\n\n**Would be correct if** the patient had burning numbness on the **lateral thigh** (meralgia paraesthetica).", "4": "The sciatic nerve leaves through the greater sciatic foramen to the back of the thigh. Pressure on it gives pain down the **back of the leg**.\n\n**Would be correct if** a large pelvic mass caused pain down the **back of the thigh and leg** (sciatica)."}'),
  ('ANA-0089', 'Anatomy', 'Pelvis and perineum', 'Episiotomy', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'During a difficult delivery, an obstetrician cuts the perineum to enlarge the outlet. She cuts at an angle from the back of the vaginal opening rather than straight back in the midline. What is the main reason for this choice?', '["A mediolateral cut avoids the pudendal nerve, which runs in the midline", "A mediolateral cut passes through less muscle and bleeds less", "A midline cut always opens the rectouterine pouch", "A mediolateral cut avoids extending into the perineal body and the external anal sphincter", "A mediolateral cut avoids the urethra, which lies just behind the vagina"]', 3, 3, 'A **mediolateral episiotomy** runs from the back of the vaginal opening **away from the midline**, to the side of the **perineal body**. If it tears further, it goes into the **ischioanal fossa**, not into the **anal sphincter** and rectum.

## Midline vs mediolateral
| Feature | Midline (median) | **Mediolateral** |
|---|---|---|
| Cuts through | **Perineal body** | Beside the perineal body (bulbospongiosus, superficial transverse perineal muscle) |
| Bleeding and pain | Less | More |
| Ease of repair | Easier | Harder |
| Risk of extending into the **anal sphincter** | **Higher** | **Lower** |

## The perineal body
- A fibromuscular knot between the vagina and anus.
- Many muscles attach: bulbospongiosus, superficial and deep transverse perineal, **external anal sphincter**, levator ani (puborectalis).
- Damage weakens the pelvic floor and can cause **prolapse** and **faecal incontinence**.

```flow
? Which way does a tear go? | From a midline cut: straight back into the external anal sphincter and rectum (3rd or 4th degree tear) | From a mediolateral cut: into the ischioanal fossa fat, sparing the sphincter
```

> Cut to the side to protect the anal sphincter.', '{"0": "The pudendal nerve runs in the **pudendal canal on the side wall** of the ischioanal fossa, not in the midline. A wide lateral cut is more likely to reach its branches.\n\n**Would be correct if** the question asked which nerve is **blocked** before an episiotomy for pain relief.", "1": "A mediolateral cut goes through **more** muscle and bleeds **more** than a midline cut.\n\n**Would be correct if** the question asked why a **midline** episiotomy is relatively bloodless.", "2": "A perineal cut stays **below the pelvic floor** and does not reach the peritoneum.\n\n**Would be correct if** the question asked about a needle passed through the **posterior fornix** of the vagina (culdocentesis).", "4": "The urethra lies **in front of** the vagina, not behind it.\n\n**Would be correct if** the question asked which structure is at risk with a tear at the **front** of the vaginal opening (periurethral tear)."}'),
  ('ANA-0090', 'Anatomy', 'Pelvis and perineum', 'Bartholin''s gland', 'easy', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A woman has a painful, hot swelling in the back part of her right labium majus, at about the 7 to 8 o''clock position of the vaginal opening. Which structure is most likely infected?', '["Skene''s (paraurethral) gland", "Bulb of the vestibule", "Inguinal lymph node", "Canal of Nuck (patent processus vaginalis)", "Greater vestibular (Bartholin''s) gland"]', 0, 4, 'The **greater vestibular (Bartholin''s) glands** lie in the **superficial perineal pouch**, at the **back of each side of the vaginal opening** (about 4 and 8 o''clock). Their ducts open into the vestibule between the hymen and labium minus. A blocked duct forms a **cyst**; infection forms an **abscess**.

## Glands and swellings around the vaginal opening
| Structure | Position | Male equivalent |
|---|---|---|
| **Greater vestibular (Bartholin''s) gland** | **Posterolateral**, 4 and 8 o''clock | **Bulbourethral (Cowper''s) gland** |
| Paraurethral (Skene''s) glands | Beside the urethral opening, **front** | Prostate |
| Bulb of the vestibule | Erectile tissue along the sides of the opening | Bulb of the penis |

## Management
```flow
? What is it? | Painless cyst: may leave alone | Abscess: incision and drainage, with marsupialisation or a catheter to keep the duct open | Older woman with a new solid lump: biopsy to exclude cancer
```

> Swelling at the back of the labium, 4 or 8 o''clock: Bartholin''s gland.', '{"0": "Skene''s glands open beside the **urethral opening**, at the front of the vestibule. Infection gives tenderness near the urethra and pain on passing urine.\n\n**Would be correct if** the swelling were **beside the urethral opening** at the front of the vestibule.", "1": "The bulbs of the vestibule are erectile tissue along the sides of the opening. They can bleed after injury (haematoma) but do not form abscesses.\n\n**Would be correct if** the question asked about a **vulval haematoma** after a straddle injury or delivery.", "2": "Inguinal nodes lie in the **groin**, not in the labium.\n\n**Would be correct if** the swelling were in the **groin** below the inguinal ligament, draining a vulval infection.", "3": "A patent canal of Nuck causes a swelling in the **front** of the labium majus, coming down from the inguinal canal (hernia or hydrocele).\n\n**Would be correct if** the swelling were at the **upper front** of the labium majus and extended from the groin."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0091', 'Anatomy', 'Pelvis and perineum', 'Pelvic floor and stress incontinence', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A woman who has had several long vaginal deliveries leaks urine when she coughs or laughs, and the front wall of her vagina bulges. Damage to which muscle is mainly responsible?', '["Obturator internus", "Piriformis", "Levator ani (especially pubococcygeus)", "Ischiocavernosus", "Coccygeus"]', 2, 2, 'The **levator ani** (pubococcygeus, puborectalis, iliococcygeus) forms most of the **pelvic floor (pelvic diaphragm)**. It holds up the bladder neck, vagina and rectum. Stretching or tearing in childbirth weakens it, so the bladder neck drops and **stress incontinence** and **prolapse** follow.

## Parts of the pelvic diaphragm
| Muscle | Main role |
|---|---|
| **Pubococcygeus** | **Supports the bladder neck, urethra and vagina** (pubovaginalis) |
| Puborectalis | Sling around the anorectal junction; keeps the **anorectal angle** (faecal continence) |
| Iliococcygeus | Thin back part of the floor |
| Coccygeus | Small, behind levator ani, from ischial spine to sacrum and coccyx |

Nerve supply: **S3, S4** and the nerve to levator ani (plus the pudendal nerve).

## How stress incontinence happens
```flow
Childbirth stretches levator ani and its nerves
Bladder neck and urethra lose support and drop
On coughing, pressure rises in the bladder but is no longer passed to the urethra
Bladder pressure exceeds urethral pressure: urine leaks
? Treatment | Pelvic floor (Kegel) exercises | Surgery: sling under the mid-urethra
```

## Prolapse by compartment
| Front wall | Top | Back wall |
|---|---|---|
| Cystocele (bladder), urethrocele | Uterine or vault prolapse | Rectocele, enterocele |

> Pubococcygeus damaged in childbirth: stress incontinence and cystocele.', '{"0": "Obturator internus lines the **side wall** of the pelvis and rotates the hip laterally. Levator ani arises partly from its fascia (the tendinous arch), but it is not part of the pelvic floor.\n\n**Would be correct if** the question asked which muscle forms the **lateral wall** of the ischioanal fossa.", "1": "Piriformis forms the **back wall** of the pelvis and leaves through the greater sciatic foramen.\n\n**Would be correct if** the question asked which muscle divides the greater sciatic foramen into parts **above and below** it.", "3": "Ischiocavernosus covers the crus of the clitoris or penis in the superficial pouch. It helps erection, not continence.\n\n**Would be correct if** the question asked which muscle **squeezes blood into the crus** to maintain erection.", "4": "Coccygeus is a small muscle at the back of the floor. It supports the coccyx and has little role in bladder neck support.\n\n**Would be correct if** the question asked which muscle lies on the **sacrospinous ligament**."}'),
  ('ANA-0092', 'Anatomy', 'Pelvis and perineum', 'Supports of the uterus and prolapse', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A 60-year-old woman has her cervix coming down to the vaginal opening when she stands. Weakness of which ligament, the most important ligament support of the uterus, is the main cause?', '["Round ligament of the uterus", "Broad ligament", "Suspensory ligament of the ovary", "Ligament of the ovary", "Cardinal (transverse cervical, Mackenrodt''s) ligament"]', 0, 4, 'The uterus is held up mainly by the **pelvic floor** (levator ani, perineal body) and by thickened fascia at the **cervix**. Of the ligaments, the **cardinal (transverse cervical) ligaments** are the strongest support. When they stretch, the cervix descends: **uterine prolapse**.

## Supports of the uterus
| Support | Type | Role |
|---|---|---|
| **Levator ani and perineal body** | Muscle | **Main** support from below |
| **Cardinal (transverse cervical)** | Fascial condensation, cervix to side wall | **Strongest ligament**; carries the uterine vessels |
| **Uterosacral** | Cervix to sacrum | Hold the cervix back, keeping anteversion |
| Pubocervical | Cervix to pubis | Front support |
| Round ligament | Fundus to deep inguinal ring | Keeps **anteversion**; little support against prolapse |
| Broad ligament | Peritoneal fold | **No real support** |

## Degrees of uterine prolapse
```flow
First degree: cervix descends but stays inside the vagina
Second degree: cervix reaches the vaginal opening
Third degree: cervix outside the opening
Procidentia: whole uterus outside
```

> The cardinal ligaments are the key ligamentous support; the broad ligament is just a sheet of peritoneum.', '{"0": "The round ligament keeps the uterus **tipped forward** (anteverted) but gives little support against descent.\n\n**Would be correct if** the question asked which ligament passes through the **inguinal canal** to the labium majus, or which one keeps the uterus anteverted.", "1": "The broad ligament is a double fold of **peritoneum** with little strength.\n\n**Would be correct if** the question asked which peritoneal fold contains the **uterine tube, ovarian ligament and round ligament**.", "2": "The suspensory (infundibulopelvic) ligament holds the **ovarian vessels**, not the uterus.\n\n**Would be correct if** the question asked which ligament is clamped to tie the **ovarian artery** during removal of the ovary.", "3": "The ligament of the ovary joins the ovary to the **uterus**, just below the tube. It does not hold the uterus up.\n\n**Would be correct if** the question asked which structure, together with the round ligament, comes from the **gubernaculum**."}'),
  ('ANA-0093', 'Anatomy', 'Pelvis and perineum', 'Lymph drainage of pelvic organs', 'hard', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A woman is found to have cancer of the ovary. A radiologist looks at the lymph nodes to see whether it has spread. Which group of lymph nodes is the first to receive lymph from the ovary?', '["Superficial inguinal nodes", "Internal iliac nodes", "Para-aortic (lumbar) nodes at the level of the renal vessels", "Sacral nodes", "Deep inguinal nodes"]', 2, 2, 'Lymph from the **ovary** follows the **ovarian vessels** up the **suspensory ligament** to the **para-aortic (lumbar) nodes**, near where the ovarian arteries arise from the aorta (about L1 to L2). This is the same pattern as the testis, because both organs develop high up on the back wall of the abdomen and descend, taking their vessels with them.

## Lymph from female pelvic organs
| Organ | First nodes | Why |
|---|---|---|
| **Ovary**, uterine tube | **Para-aortic** | Follows the ovarian vessels |
| Fundus of the uterus | Para-aortic; a few to **superficial inguinal** (along the round ligament) | Round ligament route |
| Body of the uterus | External iliac | Along the broad ligament |
| **Cervix** | **External iliac, internal iliac, obturator, sacral** | Along the uterine vessels and uterosacral ligaments |
| Lower vagina, vulva | **Superficial inguinal** | Skin-like drainage |

```flow
? Where is the cancer? | Ovary or testis: para-aortic nodes first | Cervix: pelvic side-wall nodes (iliac, obturator) | Vulva or scrotal skin: superficial inguinal nodes
```

> Gonads drain where they were born: to the para-aortic nodes.', '{"0": "Superficial inguinal nodes drain the **vulva, lower vagina** and a little of the uterine fundus via the round ligament, not the ovary.\n\n**Would be correct if** the question asked about spread from **cancer of the vulva** or the **lower third of the vagina**.", "1": "Internal iliac nodes drain the **cervix**, upper vagina and bladder base, not the ovary.\n\n**Would be correct if** the question asked about spread from **cancer of the cervix**.", "3": "Sacral nodes receive some lymph from the **cervix** along the uterosacral ligaments, and from the rectum.\n\n**Would be correct if** the question asked which nodes receive lymph along the **uterosacral ligaments**.", "4": "Deep inguinal nodes lie beside the femoral vein and receive lymph from the superficial inguinal nodes and the deep tissues of the leg.\n\n**Would be correct if** the question asked which nodes receive lymph from the **glans of the clitoris or penis** and the deep leg."}'),
  ('ANA-0094', 'Anatomy', 'Pelvis and perineum', 'Ischioanal fossa abscess', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A man has a painful, swollen, red area on one side of the anus. An ischioanal abscess is drained. A few weeks later pus appears on the other side too. How did the infection spread across?', '["The two ischioanal fossae communicate behind the anal canal, above the anococcygeal body", "Through the perineal membrane into the opposite superficial pouch", "Across the midline in front of the anus, through the perineal body", "Through the pudendal canal, which crosses the midline", "By lymph to the opposite inguinal nodes and back"]', 0, 0, 'The **ischioanal (ischiorectal) fossae** lie on each side of the anal canal, filled with fat. They **connect with each other behind the anal canal**, above the anococcygeal body. Pus can spread from one side to the other here, forming a **horseshoe abscess**.

## Boundaries of the ischioanal fossa
| Boundary | Structure |
|---|---|
| Medial | **External anal sphincter** and **levator ani** |
| Lateral | **Obturator internus** with its fascia (containing the **pudendal canal**) |
| Roof | Levator ani (sloping) |
| Floor | Skin of the perineum |
| Front | Perineal membrane (anterior recesses run forward above it) |

## Types of anorectal abscess
```flow
Infected anal gland at the pectinate line
? Which way does pus spread? | Down to the skin: perianal abscess | Through the external sphincter: ischioanal abscess | Behind the anal canal to the other side: horseshoe abscess | Up above levator ani: supralevator abscess
```

> The two ischioanal fossae join behind the anus: pus can cross as a horseshoe.', '{"1": "The perineal membrane is in the **urogenital** triangle, in front. Pus in the ischioanal fossa does not need to pass through it to reach the other side.\n\n**Would be correct if** the question asked which layer forms the **front boundary** of the ischioanal fossa.", "2": "The perineal body is a dense **fibromuscular** knot in the midline **in front** of the anus. It blocks spread rather than allowing it.\n\n**Would be correct if** the question asked which structure is **cut in a midline episiotomy**.", "3": "The pudendal canal lies on the **lateral wall** of each fossa. It does not cross the midline.\n\n**Would be correct if** the question asked where the **pudendal nerve and internal pudendal vessels** run in the perineum.", "4": "Lymph from the perianal skin does go to the superficial inguinal nodes, but infection does not travel back to the opposite fossa this way.\n\n**Would be correct if** the question asked which nodes may be **enlarged** with a perianal infection below the pectinate line."}'),
  ('ANA-0095', 'Anatomy', 'Pelvis and perineum', 'Male and female pelvis', 'easy', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A forensic doctor examines a skeleton and decides that the pelvis is female. Which feature most supports this?', '["Narrow subpubic angle (about 50 to 60 degrees)", "Heart-shaped pelvic inlet", "Large, round obturator foramen", "Wide subpubic angle (about 80 to 90 degrees) and a round, wide pelvic inlet", "Deep, narrow greater sciatic notch"]', 3, 3, 'The **female pelvis** is shaped for childbirth: it is **wider and shallower**, with a **round inlet** and a **wide outlet**.

## Male vs female pelvis
| Feature | **Female** | Male |
|---|---|---|
| Build | Light, thin | Heavy, thick, marked muscle markings |
| Pelvic inlet | **Round or oval** (gynaecoid) | Heart-shaped (android) |
| Pelvic cavity | Wide, shallow | Narrow, deep |
| **Subpubic angle** | **Wide, about 80 to 90°** (like the angle between thumb and index finger) | Narrow, about 50 to 60° (like between index and middle fingers) |
| Greater sciatic notch | **Wide**, about 90° | Narrow, deep, about 70° |
| Obturator foramen | **Oval or triangular**, small | Round, large |
| Ischial spines | Turned outwards, less prominent | Project inwards |
| Sacrum | Short, wide, less curved | Long, narrow, more curved |

## Pelvic shapes
```flow
? Shape of the inlet | Round: gynaecoid (most women, best for birth) | Heart-shaped: android (male type, difficult labour) | Long front to back: anthropoid | Wide side to side, flat: platypelloid
```

> Wide subpubic angle, wide sciatic notch, round inlet: female.', '{"0": "A narrow subpubic angle of 50 to 60° is a **male** feature.\n\n**Would be correct if** the question asked which feature suggests a **male** pelvis.", "1": "A heart-shaped inlet is the **android** (male) type.\n\n**Would be correct if** the question asked which inlet shape is linked with **obstructed labour** from a narrow front part of the pelvis.", "2": "A large, round obturator foramen is typical of the **male** pelvis. In women it is smaller and oval or triangular.\n\n**Would be correct if** the question asked which feature of the obturator foramen suggests a **male** skeleton.", "4": "A deep, narrow greater sciatic notch is a **male** feature. In women it is wide and shallow.\n\n**Would be correct if** the question asked which notch shape is typical of the **male** pelvis."}'),
  ('ANA-0096', 'Anatomy', 'Pelvis and perineum', 'Vasectomy and the spermatic cord', 'easy', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'During a vasectomy, the surgeon feels the spermatic cord at the top of the scrotum and picks out a firm, cord-like tube to cut. Which feature identifies this tube, and what happens to the ejaculate afterwards?', '["The ductus deferens, felt as a hard ''whipcord'' at the back of the cord; semen still forms but contains no sperm", "The testicular artery, felt pulsating; the testis stops making sperm", "The pampiniform plexus, felt as a bag of worms; the volume of semen falls by half", "The genital branch of the genitofemoral nerve; ejaculation stops", "The cremaster muscle; the testis can no longer be raised"]', 0, 0, 'The **ductus (vas) deferens** has a very thick muscular wall, so it feels like a **hard cord** (whipcord) between finger and thumb at the **back of the spermatic cord**. Cutting it stops sperm reaching the urethra.

## Contents of the spermatic cord ("rule of 3s")
| Group | Contents |
|---|---|
| 3 coverings | External spermatic fascia, cremaster muscle and fascia, internal spermatic fascia |
| 3 arteries | Testicular, artery to the ductus, cremasteric |
| 3 nerves | Genital branch of genitofemoral, sympathetic (testicular plexus), ilioinguinal (on the cord, not inside) |
| 3 other | **Ductus deferens**, pampiniform plexus, lymph vessels |

## Why semen volume hardly changes
| Source | Share of semen |
|---|---|
| Seminal vesicles | About **60 to 70%** |
| Prostate | About 20 to 30% |
| Testis (sperm, via the ductus) | **Under 5%** |

```flow
Cut and tie the ductus deferens
Sperm still made in the testis, then broken down in the epididymis
Seminal vesicle and prostate fluid still released
Semen looks the same but has no sperm (check after about 3 months)
```

> Vasectomy: cut the whipcord; semen stays, sperm go.', '{"1": "Cutting the testicular artery would risk **testicular atrophy**. It is not the target of a vasectomy.\n\n**Would be correct if** the question asked which artery, if damaged in hernia or varicocele surgery, could cause **atrophy of the testis**.", "2": "The pampiniform plexus is the network of veins in the cord. Its dilation is a **varicocele**. Cutting it does not affect semen volume.\n\n**Would be correct if** the question asked which structure is tied in **varicocele surgery**.", "3": "The genital branch of the genitofemoral nerve supplies the cremaster. Ejaculation depends on sympathetic and pudendal nerves.\n\n**Would be correct if** the question asked which nerve carries the motor part of the **cremasteric reflex**.", "4": "The cremaster is a covering of the cord, not a tube inside it.\n\n**Would be correct if** the question asked which muscle **raises the testis** when the inner thigh is stroked."}'),
  ('ANA-0097', 'Anatomy', 'Pelvis and perineum', 'Nerves of the bladder', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'After a spinal injury that destroys the sacral segments S2 to S4, a man cannot empty his bladder and it becomes large and floppy. Loss of which nerve fibres explains this?', '["Sympathetic fibres from T11 to L2 to the internal urethral sphincter", "Somatic fibres in the pudendal nerve to the external urethral sphincter", "Parasympathetic fibres in the pelvic splanchnic nerves to the detrusor muscle", "Sympathetic fibres in the greater splanchnic nerve", "Somatic fibres in the obturator nerve"]', 2, 2, 'The **detrusor muscle** contracts to empty the bladder. It is driven by **parasympathetic** fibres from **S2 to S4** in the **pelvic splanchnic nerves**. If these segments are destroyed, the bladder cannot contract: a large, **flaccid, overflowing** bladder.

## Nerves of the bladder
| Nerve type | Segments | Action |
|---|---|---|
| **Parasympathetic** (pelvic splanchnic) | **S2 to S4** | **Contracts detrusor**, relaxes internal sphincter: **empties** the bladder |
| Sympathetic (hypogastric plexus) | T11 to L2 | Relaxes detrusor, closes the internal sphincter (in men, stops semen entering the bladder): **stores** urine |
| Somatic (pudendal) | S2 to S4 | **External urethral sphincter**: voluntary hold |

## Level of injury and bladder type
```flow
? Where is the spinal injury? | Above the sacral segments (e.g. cervical or thoracic cord): reflex arc intact, spastic small bladder that empties by itself, often with sphincter spasm | At the sacral segments or cauda equina: reflex arc lost, flaccid large bladder with overflow incontinence
```

> "Parasympathetic pees": S2, 3, 4 empty the bladder.', '{"0": "Sympathetic fibres **relax** the detrusor and close the internal sphincter, helping **storage**. Their loss would not make the bladder unable to contract.\n\n**Would be correct if** the question asked which fibres prevent **retrograde ejaculation** by closing the bladder neck.", "1": "The pudendal nerve controls the **voluntary** external sphincter. Its loss causes leaking on straining, not failure to contract the bladder.\n\n**Would be correct if** the question asked which nerve lets a person **hold urine voluntarily** by tightening the external sphincter.", "3": "The greater splanchnic nerve (T5 to T9) supplies the foregut organs, not the bladder.\n\n**Would be correct if** the question asked which nerve carries **pain from the stomach** and gallbladder.", "4": "The obturator nerve supplies the **adductors** of the thigh. It has no role in the bladder.\n\n**Would be correct if** the patient had **weak hip adduction** after a pelvic injury."}'),
  ('ANA-0098', 'Anatomy', 'Pelvis and perineum', 'Internal iliac artery ligation', 'hard', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A woman has heavy bleeding after childbirth that does not stop with drugs or uterine massage. The surgeon ties both internal iliac arteries (anterior divisions). Why does the uterus survive, and why does the bleeding slow?', '["Pulse pressure in the uterine arteries falls, but collateral flow (lumbar, median sacral, ovarian, superior rectal) keeps the tissues alive", "The uterus is supplied only by the ovarian arteries, so tying the internal iliacs has no effect", "The uterine artery comes from the external iliac artery, so the uterus is not affected", "Tying the internal iliac arteries stops all blood flow to the pelvis, so the uterus contracts", "The superior gluteal artery takes over the full supply of the uterus directly"]', 0, 0, 'Tying the **internal iliac artery** (preferably its **anterior division**, beyond the posterior division) lowers the **pulse pressure** in the uterine arteries so clots can form. The pelvis has many **anastomoses**, so blood still arrives at **lower pressure** and the uterus survives (women can have later pregnancies).

## Collateral routes to the pelvis after ligation
| From | Joins |
|---|---|
| **Lumbar arteries** (aorta) | **Iliolumbar** artery |
| **Median sacral** (aorta) | **Lateral sacral** arteries |
| **Ovarian artery** (aorta) | **Uterine artery** |
| **Superior rectal** (IMA) | **Middle and inferior rectal** arteries |
| Inferior epigastric (external iliac) | Obturator artery |

## Branches of the internal iliac artery
```flow
Internal iliac artery
? Divides into | Posterior division: iliolumbar, lateral sacral, superior gluteal | Anterior division: umbilical (superior vesical), obturator, inferior vesical or vaginal, uterine, middle rectal, internal pudendal, inferior gluteal
```

## Why tie the anterior division
- Sparing the **posterior division** keeps blood to the **gluteal muscles** (superior gluteal artery), avoiding buttock ischaemia.

> Tie the internal iliac: pressure falls, collaterals keep the pelvis alive.', '{"1": "The uterus gets most of its blood from the **uterine arteries** (internal iliac). The ovarian arteries add a smaller supply through anastomoses.\n\n**Would be correct if** the question asked which artery **anastomoses with the uterine artery** near the uterine tube.", "2": "The uterine artery is a branch of the **anterior division of the internal iliac** artery, not the external iliac.\n\n**Would be correct if** the question asked which artery gives the **inferior epigastric** and deep circumflex iliac arteries.", "3": "Flow does **not** stop, because of the collateral arteries. If it did, pelvic organs would die.\n\n**Would be correct if** the question asked about the effect of **blocking the aorta** above its bifurcation, which some balloon techniques do briefly.", "4": "The superior gluteal artery supplies the **buttock**. It joins the network around the hip, not the uterus.\n\n**Would be correct if** the question asked which artery is the **largest branch of the posterior division** and leaves above piriformis."}'),
  ('ANA-0099', 'Anatomy', 'Pelvis and perineum', 'Ectopic pregnancy and the uterine tube', 'easy', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'A woman has a ruptured ectopic pregnancy. At surgery, the pregnancy is in the widest and longest part of the uterine tube, where fertilisation normally happens. Which part is this?', '["Isthmus", "Infundibulum", "Intramural (uterine) part", "Fimbriae", "Ampulla"]', 0, 4, 'The **ampulla** is the **longest and widest** part of the uterine tube and is where **fertilisation** normally takes place. It is also the **commonest site of ectopic pregnancy**.

## Parts of the uterine tube, from ovary to uterus
| Part | Features | Ectopic pregnancy |
|---|---|---|
| Fimbriae | Finger-like fringes over the ovary | Rare |
| Infundibulum | Funnel opening into the peritoneal cavity | Uncommon |
| **Ampulla** | **Longest, widest; site of fertilisation** | **Commonest (about 70 to 80%)** |
| Isthmus | Narrow, thick-walled | Ruptures **early** (little room); tubal ligation site |
| Intramural | Inside the uterine wall | Rare but bleeds **heavily** (cornual) |

## Ruptured ectopic: what happens
```flow
Embryo implants in the tube wall
Tube stretches (about 6 to 8 weeks)
Tube ruptures: blood into the peritoneal cavity
Blood collects in the rectouterine pouch
Pain, shoulder tip pain (blood under the diaphragm), shock
```

> Ampulla: where the egg meets the sperm, and where ectopic pregnancy usually sits.', '{"0": "The isthmus is the narrow part near the uterus. Pregnancies here rupture **earlier**, but they are less common than in the ampulla.\n\n**Would be correct if** the question asked which part of the tube is usually cut and tied in **tubal ligation**.", "1": "The infundibulum is the funnel-shaped outer end that opens into the peritoneal cavity. It is not the site of fertilisation.\n\n**Would be correct if** the question asked which part of the tube **opens into the peritoneal cavity**, a route for infection to reach the peritoneum.", "2": "The intramural part runs through the uterine wall. Ectopic pregnancy there is rare but very dangerous, because of the rich blood supply.\n\n**Would be correct if** the question asked which tubal ectopic gives the **heaviest bleeding** when it ruptures (interstitial or cornual pregnancy).", "3": "The fimbriae sweep the ovum into the tube at ovulation.\n\n**Would be correct if** the question asked which part of the tube **picks up the ovum** from the ovary (one fimbria is attached to the ovary)."}'),
  ('ANA-0100', 'Anatomy', 'Pelvis and perineum', 'Position of the uterus', 'moderate', 'BRS Gross Anatomy Ch. 6; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (pelvis and perineum)', 'On bimanual examination of a healthy woman, the uterus is tipped forward over the bladder and its body is bent forward on the cervix. What are these two positions called and what angles do they describe?', '["Anteflexion (angle between cervix and vagina) and anteversion (angle between body and cervix)", "Anteversion (angle between cervix and vagina) and anteflexion (angle between body and cervix)", "Retroversion and retroflexion", "Anteversion (angle between uterus and bladder) and anteflexion (angle between vagina and rectum)", "Retroversion (angle between cervix and vagina) and anteflexion (angle between body and cervix)"]', 1, 1, 'The normal uterus is **anteverted** and **anteflexed**, lying almost horizontally on top of the bladder.

## The two angles
| Term | Angle between | Normal |
|---|---|---|
| **Anteversion** | Long axis of the **cervix** and the long axis of the **vagina** | About **90°**, tipped forward |
| **Anteflexion** | Long axis of the **body** of the uterus and the long axis of the **cervix** | About **120 to 170°**, bent forward |

## What keeps the uterus anteverted
- **Uterosacral ligaments** pull the cervix back.
- **Round ligaments** pull the fundus forward.
- The bladder below supports it.

## Retroverted uterus
```flow
? Uterus tipped backwards (retroverted) | Mobile and painless: normal variant in about 1 in 5 women | Fixed and tender: think of endometriosis or pelvic infection holding it down
```

> Version = cervix on vagina; flexion = body on cervix.', '{"0": "The angles are swapped: **version** describes the cervix on the vagina, and **flexion** describes the body on the cervix.\n\n**Would be correct if** the definitions were reversed, which they are not.", "2": "Retroversion and retroflexion describe a uterus tipped and bent **backwards**, towards the rectum.\n\n**Would be correct if** the uterus were felt **behind** the cervix, in the pouch of Douglas.", "3": "The terms are right but the angles are wrong. They describe the uterus relative to the **vagina** and **cervix**, not the bladder or rectum.\n\n**Would be correct if** the question asked which organ the anteverted uterus **rests on**: the bladder.", "4": "The body is bent forward, but a retroverted uterus is tipped **backwards** on the vagina, which is not what was felt.\n\n**Would be correct if** the uterus were tipped back but the body still bent forward on the cervix, a less common combination."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Pelvis and perineum'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0081' AND 'ANA-0100';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 100) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 100);
