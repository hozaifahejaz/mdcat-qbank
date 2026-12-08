-- PGET Paper I and FCPS Part 1: Physiology, Reproduction, 20 questions (PHS-0141 to PHS-0160).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0141', 'Physiology', 'Reproduction', 'Testicular cells and hormones', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'In the testis, which cell responds to LH, and what does it make?', '["Sertoli cell; testosterone", "Leydig cell; testosterone", "Leydig cell; inhibin", "Sertoli cell; androgen-binding protein in response to LH", "Spermatogonia; testosterone"]', 1, 1, '**LH** acts on **Leydig cells** (interstitial cells) to make **testosterone** (StAR, cholesterol side-chain cleavage). **FSH** acts on **Sertoli cells** to support spermatogenesis and make **androgen-binding protein (ABP)** and **inhibin B**. Testosterone feeds back on the hypothalamus and pituitary (↓ GnRH, ↓ LH); **inhibin B** feeds back on **FSH**.

## Testis: two cells, two hormones
| Cell | Stimulated by | Makes | Feedback |
|---|---|---|---|
| **Leydig** | **LH** | **Testosterone** | ↓ LH, ↓ GnRH |
| **Sertoli** | **FSH** (+ local testosterone) | **ABP, inhibin B**, AMH (fetus), blood-testis barrier | Inhibin ↓ FSH |

Memory aid: **"L for LH and Leydig; S for Sertoli and Sperm (FSH)."**

Exogenous testosterone (anabolic steroids) suppresses LH and FSH → **testicular atrophy**, low sperm count.

> LH → Leydig → testosterone. FSH → Sertoli → sperm support, inhibin.', '{"0": "Sertoli cells do not make testosterone; they respond to FSH.\n\n**Would be correct if** the question asked which cell makes **androgen-binding protein** (to concentrate testosterone near developing sperm).", "2": "Leydig cells make testosterone, not inhibin.\n\n**Would be correct if** the question asked which cell makes **inhibin B** (Sertoli cells).", "3": "Sertoli cells respond to **FSH**, not LH.\n\n**Would be correct if** the stem asked which cell responds to **FSH**.", "4": "Spermatogonia are germ cells; they do not make hormones.\n\n**Would be correct if** the question asked which cells **divide by mitosis** at the base of the seminiferous tubule."}'),
  ('PHS-0142', 'Physiology', 'Reproduction', '5α-reductase deficiency', 'hard', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A child raised as a girl, with ambiguous external genitalia at birth, develops a deeper voice, muscle growth and an enlarging phallus at puberty. Karyotype is 46,XY with normal testes and internal male ducts. What is deficient?', '["Androgen receptor", "Aromatase", "5α-reductase type 2, so testosterone is not converted to DHT", "Anti-Müllerian hormone", "21-hydroxylase"]', 2, 2, '**DHT** (made from testosterone by **5α-reductase type 2**) is needed for the fetal **external genitalia** (penis, scrotum) and prostate. Testosterone itself is enough for the **internal Wolffian ducts** (epididymis, vas deferens, seminal vesicles). In **5α-reductase deficiency**, boys are born with ambiguous or female-looking external genitalia. At **puberty**, the surge of testosterone (and type 1 enzyme) causes **virilisation**.

## Male sexual differentiation
| Hormone | Source | Effect |
|---|---|---|
| **AMH** | **Sertoli** cells | Müllerian duct regression |
| **Testosterone** | **Leydig** cells | **Wolffian ducts** (internal male) |
| **DHT** | Testosterone via **5α-reductase** | **External genitalia, prostate** |

## 46,XY disorders
| Condition | Internal | External | Puberty |
|---|---|---|---|
| **5α-reductase deficiency** | Male | Ambiguous/female | **Virilises** |
| Androgen insensitivity (complete) | **No Wolffian or Müllerian** structures; testes | Female | Breasts, no pubic hair |

Finasteride (5α-reductase inhibitor) treats benign prostatic hyperplasia and baldness.

> Testosterone builds the internal ducts; DHT builds the outside. No DHT = ambiguous genitalia, virilises at puberty.', '{"0": "In complete androgen insensitivity, neither testosterone nor DHT works: **no virilisation** at puberty, and Wolffian ducts are absent.\n\n**Would be correct if** the child developed **breasts** with scant pubic hair and a blind vaginal pouch at puberty.", "1": "Aromatase converts androgens to oestrogens; its lack causes virilisation of both mother and fetus, and tall stature.\n\n**Would be correct if** a 46,XX baby were virilised and the **mother** was virilised during pregnancy.", "3": "Lack of AMH leaves **Müllerian structures** (uterus, tubes) in a male.\n\n**Would be correct if** a normal-looking boy were found to have a **uterus** during hernia repair.", "4": "21-hydroxylase deficiency virilises **46,XX** girls, not undervirilises boys.\n\n**Would be correct if** a 46,XX baby had ambiguous genitalia with **salt wasting**."}'),
  ('PHS-0143', 'Physiology', 'Reproduction', 'LH surge and ovulation', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'What triggers the mid-cycle LH surge that causes ovulation?', '["A fall in oestradiol at the end of the follicular phase", "Rising progesterone from the corpus luteum", "A rise in inhibin B", "Falling prolactin", "Sustained high oestradiol from the dominant follicle switching to positive feedback"]', 0, 4, 'For most of the cycle, oestradiol gives **negative feedback** on LH and FSH. When the **dominant follicle** produces **high oestradiol (> ~200 pg/mL) for about 36–48 hours**, feedback flips to **positive**. GnRH pulses and pituitary sensitivity rise, causing the **LH surge**. Ovulation follows about **24–36 hours** after the surge starts (urine LH kits detect it).

```flow
Follicular phase: FSH recruits follicles; dominant follicle makes oestradiol
Oestradiol high for ~2 days → positive feedback
LH surge (and smaller FSH surge)
Ovulation ~day 14 (24–36 h after surge onset)
Corpus luteum → progesterone (luteal phase, fixed ~14 days)
No hCG → corpus luteum regresses → menses
```

## Menstrual cycle hormones
| Phase | Dominant hormone | Endometrium |
|---|---|---|
| Follicular (variable length) | **Oestradiol** | **Proliferative** |
| Ovulation | **LH surge** | |
| Luteal (14 days) | **Progesterone** | **Secretory** |

> High oestradiol for 2 days flips to positive feedback → LH surge → ovulation.', '{"0": "A fall in oestradiol does not trigger the surge; the surge needs **high** oestradiol.\n\n**Would be correct if** the question asked what happens at the **end of the luteal phase** (falling oestrogen and progesterone → menses).", "1": "Progesterone rises **after** ovulation and suppresses LH.\n\n**Would be correct if** the question asked which hormone **raises basal body temperature** after ovulation.", "2": "Inhibin B suppresses FSH; it does not trigger the LH surge.\n\n**Would be correct if** the question asked which hormone from granulosa cells **lowers FSH** in the follicular phase.", "3": "Prolactin does not control the LH surge.\n\n**Would be correct if** the question asked why **high** prolactin causes **anovulation**."}'),
  ('PHS-0144', 'Physiology', 'Reproduction', 'Corpus luteum and hCG', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Why does the corpus luteum not regress at the end of the luteal phase in a conception cycle?', '["Placental progesterone takes over immediately after implantation", "FSH from the pituitary rises and maintains it", "hCG from the syncytiotrophoblast acts on LH receptors to maintain it", "Prolactin maintains the corpus luteum in humans", "Oestrogen from the fetus maintains it"]', 2, 2, 'After implantation, the **syncytiotrophoblast** makes **hCG**, which is structurally like LH (same **α subunit**) and acts on **LH receptors** on the corpus luteum. This keeps it making **progesterone** (and oestrogen) to maintain the endometrium. By about **8–10 weeks**, the **placenta** makes enough progesterone itself (**luteal-placental shift**), and hCG falls after peaking at ~10 weeks.

## hCG
| Point | Detail |
|---|---|
| Source | **Syncytiotrophoblast** |
| Shares α subunit with | **LH, FSH, TSH** (β subunit is specific; tests detect β-hCG) |
| Detectable | Blood ~8 days after fertilisation; urine soon after |
| Peak | ~10 weeks |
| Very high | **Molar pregnancy**, twins, choriocarcinoma (may cause hyperthyroidism) |
| Low or slowly rising | Ectopic pregnancy, miscarriage |

> hCG rescues the corpus luteum until the placenta takes over at 8–10 weeks.', '{"0": "The placenta does not make enough progesterone until about **8–10 weeks**.\n\n**Would be correct if** the question asked about pregnancy **after 10 weeks**, when the corpus luteum is no longer needed.", "1": "FSH is suppressed in pregnancy by high oestrogen, progesterone and inhibin.\n\n**Would be correct if** the question asked which hormone recruits follicles in the **early follicular phase**.", "3": "Prolactin is luteotrophic in rodents, but in humans hCG maintains the corpus luteum.\n\n**Would be correct if** the question asked about **rats** (prolactin as a luteotrophin).", "4": "The fetus provides precursors (DHEA-S) for placental oestriol later in pregnancy, but it does not maintain the corpus luteum.\n\n**Would be correct if** the question asked about the **fetoplacental unit** making **oestriol**."}'),
  ('PHS-0145', 'Physiology', 'Reproduction', 'Two-cell theory of ovarian steroidogenesis', 'hard', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'How do theca and granulosa cells cooperate to make oestradiol in the follicular phase?', '["FSH makes theca cells produce oestradiol directly", "LH makes theca cells produce androstenedione; FSH makes granulosa cells aromatise it to oestradiol", "LH makes granulosa cells produce androgens; theca cells aromatise them", "Granulosa cells make cholesterol; theca cells convert it to progesterone only", "Both cells make oestradiol independently under prolactin"]', 1, 1, '**Theca interna** cells have **LH receptors** and the enzymes (17α-hydroxylase, 17,20-lyase) to make **androgens** (androstenedione) from cholesterol, but little aromatase. **Granulosa** cells have **FSH receptors** and **aromatase** but cannot make androgens. Androgens diffuse from theca to granulosa cells, where FSH-induced aromatase converts them to **oestradiol**.

```flow
LH → theca cell: cholesterol → androstenedione
Androstenedione diffuses to granulosa cell
FSH → granulosa cell: aromatase → oestrone → oestradiol (17β-HSD)
Oestradiol → circulation and follicular fluid
```

Clinical links:
- **PCOS**: high LH drives theca androgen excess; relatively low FSH limits aromatisation → **hyperandrogenism**.
- **Aromatase inhibitors** (letrozole): ovulation induction, breast cancer.

> LH → theca → androgens; FSH → granulosa → aromatase → oestradiol.', '{"0": "Theca cells lack the aromatase activity to make much oestradiol, and they respond to LH, not FSH.\n\n**Would be correct if** the question asked which hormone acts on **granulosa** cells (FSH).", "2": "The cell roles are reversed.\n\n**Would be correct if** the question asked about the **luteal phase**, when LH also acts on luteinised granulosa cells (which then make progesterone).", "3": "Both cells take up cholesterol (mainly from LDL); theca cells make androgens, not only progesterone.\n\n**Would be correct if** the question asked which steroid the **corpus luteum** makes most.", "4": "Prolactin does not drive ovarian oestradiol synthesis.\n\n**Would be correct if** the question asked which hormone **suppresses** GnRH when high, causing anovulation."}'),
  ('PHS-0146', 'Physiology', 'Reproduction', 'Menopause hormones', 'easy', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 52-year-old woman has had no periods for 14 months and has hot flushes. What hormone pattern is expected?', '["Low FSH and LH, low oestradiol", "High FSH, high oestradiol", "Low FSH, high inhibin", "High FSH and LH, low oestradiol, low inhibin", "High prolactin, low FSH"]', 3, 3, 'At **menopause**, the ovaries run out of responsive follicles. **Oestradiol** and **inhibin** fall, removing negative feedback, so **FSH rises** (first and most) and **LH** rises too. A raised FSH is the classic marker of ovarian failure.

## Hormone patterns
| State | FSH/LH | Oestradiol |
|---|---|---|
| **Menopause, premature ovarian insufficiency** | **↑↑** | **↓** |
| Hypothalamic amenorrhoea (low weight, exercise, stress) | ↓ or normal | ↓ |
| Pituitary failure (Sheehan) | ↓ | ↓ |
| PCOS | LH ↑ (LH:FSH > 2), FSH normal | Normal |
| Pregnancy | ↓ | ↑↑ |

Consequences of low oestrogen: hot flushes, vaginal atrophy, **osteoporosis**, raised cardiovascular risk.

> Menopause: ovaries fail → oestrogen and inhibin fall → FSH rises.', '{"0": "Low FSH and LH with low oestradiol suggest **hypothalamic or pituitary** failure.\n\n**Would be correct if** the woman had **Sheehan syndrome** or anorexia nervosa.", "1": "High oestradiol suppresses FSH.\n\n**Would be correct if** the question asked about an **FSH-secreting** pituitary tumour (rare) with ovarian hyperstimulation.", "2": "Inhibin is **low** at menopause, so FSH is high.\n\n**Would be correct if** the question asked about a **granulosa cell tumour**, which secretes inhibin and oestrogen (low FSH).", "4": "High prolactin suppresses GnRH but does not explain menopause at 52.\n\n**Would be correct if** the woman had a **prolactinoma** with amenorrhoea and galactorrhoea."}'),
  ('PHS-0147', 'Physiology', 'Reproduction', 'Lactation', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Prolactin rises steadily during pregnancy, yet milk production starts only after delivery. Why?', '["Prolactin is inactive until oxytocin rises", "The breast lacks prolactin receptors until delivery", "High oestrogen and progesterone block prolactin''s action on the breast; their fall after delivery allows lactation", "hPL blocks prolactin secretion", "Dopamine levels are highest during pregnancy"]', 2, 2, 'During pregnancy, oestrogen, progesterone, prolactin and **hPL** develop the breast (ducts and alveoli). But high **oestrogen and progesterone** block prolactin''s effect on milk synthesis. After the placenta is delivered, they fall sharply and **lactogenesis** begins (milk "comes in" at 2–4 days). **Suckling** keeps prolactin high (inhibiting dopamine) and releases **oxytocin** for **milk ejection**.

```flow
Suckling → nerve impulses to hypothalamus
↓ Dopamine → ↑ prolactin → milk synthesis (alveoli)
↑ Oxytocin (posterior pituitary) → myoepithelial contraction → let-down
High prolactin ↓ GnRH → lactational amenorrhoea
```

| Hormone | Role in breastfeeding |
|---|---|
| **Prolactin** | **Milk production** |
| **Oxytocin** | **Milk ejection** (also uterine contraction) |
| Oestrogen + progesterone | Breast growth; **block** milk secretion in pregnancy |

> Placenta out → oestrogen and progesterone fall → prolactin can make milk.', '{"0": "Prolactin makes milk without oxytocin; oxytocin only ejects it.\n\n**Would be correct if** the question asked why milk **does not flow** without a let-down reflex (for example a stressed mother).", "1": "Breast prolactin receptors are present during pregnancy.\n\n**Would be correct if** the question asked about a **prolactin receptor defect** (very rare).", "3": "hPL does not block prolactin secretion; it has lactogenic and anti-insulin effects.\n\n**Would be correct if** the question asked which hormone causes **insulin resistance** in pregnancy.", "4": "Dopamine is not highest in pregnancy; prolactin rises because oestrogen stimulates lactotrophs.\n\n**Would be correct if** the question asked why **bromocriptine** stops lactation."}'),
  ('PHS-0148', 'Physiology', 'Reproduction', 'Human placental lactogen and gestational diabetes', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Why do some women develop gestational diabetes in the second half of pregnancy?', '["The placenta breaks down insulin completely", "Pregnancy destroys β cells", "Oestrogen blocks glucose absorption", "Placental hormones such as hPL, progesterone and cortisol cause insulin resistance", "The fetus secretes glucagon into the mother"]', 3, 3, '**Human placental lactogen (hPL, human chorionic somatomammotropin)** rises with placental mass. It is **anti-insulin**: it reduces maternal glucose uptake and promotes **lipolysis**, so more glucose and amino acids go to the fetus, while the mother uses fatty acids. **Progesterone, cortisol, prolactin** and placental **GH** add to insulin resistance. If β cells cannot raise insulin enough, **gestational diabetes** results.

```flow
Placenta grows → ↑ hPL, progesterone, cortisol, placental GH
Maternal insulin resistance (2nd-3rd trimester)
β cells must double insulin output
? Can β cells keep up? | Yes: normal glucose | No: gestational diabetes
```

| Effect of maternal hyperglycaemia | |
|---|---|
| Fetal hyperinsulinaemia | **Macrosomia**, shoulder dystocia |
| After birth | **Neonatal hypoglycaemia** |
| Later | Mother at high risk of type 2 diabetes |

> hPL is anti-insulin; it diverts glucose to the fetus.', '{"0": "The placenta has some insulinase activity but does not destroy all insulin.\n\n**Would be correct if** the question asked about a **minor** contributor to increased insulin needs in pregnancy.", "1": "Pregnancy does not destroy β cells; it increases their mass.\n\n**Would be correct if** the patient had **type 1 diabetes**, with autoimmune β cell loss.", "2": "Oestrogen does not block glucose absorption.\n\n**Would be correct if** the question asked about **acarbose**, which slows carbohydrate digestion.", "4": "Fetal hormones do not cross into the mother in amounts that matter, and glucose crosses to the fetus, not the other way round.\n\n**Would be correct if** the question asked which hormone the **fetus** makes in response to maternal hyperglycaemia (insulin)."}'),
  ('PHS-0149', 'Physiology', 'Reproduction', 'Physiological changes in pregnancy', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which change is normal in a healthy woman at 30 weeks of pregnancy?', '["Decreased cardiac output and decreased GFR", "Increased cardiac output, increased GFR, and a fall in haemoglobin concentration", "Increased systemic vascular resistance and raised diastolic BP", "Decreased tidal volume and respiratory acidosis", "Increased serum creatinine"]', 1, 1, 'Pregnancy expands **plasma volume** by about **40–50%**, more than red cell mass (~20–30%), so Hb concentration falls (**physiological dilutional anaemia**). **Cardiac output rises ~40%** (stroke volume and heart rate). **Systemic vascular resistance falls** (progesterone, NO), so diastolic BP falls in mid-pregnancy. **GFR rises ~50%**, so **creatinine and urea fall**. **Progesterone** drives breathing (↑ tidal volume) → **respiratory alkalosis** with renal compensation.

## Normal pregnancy changes
| System | Change |
|---|---|
| Plasma volume | ↑ 40–50% |
| Red cell mass | ↑ 20–30% → **↓ Hb (dilution)** |
| **Cardiac output** | **↑ ~40%** |
| SVR, diastolic BP | ↓ (mid-trimester) |
| **GFR** | **↑ ~50%** → ↓ creatinine |
| Tidal volume | ↑ → **respiratory alkalosis** (PaCO2 ~30) |
| FRC | ↓ (diaphragm pushed up) |
| Coagulation factors | ↑ (hypercoagulable) |

> Pregnancy: more blood, more output, more filtration, more breathing.', '{"0": "Cardiac output and GFR both **rise**.\n\n**Would be correct if** the question asked about **heart failure** or pre-renal kidney injury.", "2": "SVR **falls** in pregnancy; raised diastolic BP suggests a problem.\n\n**Would be correct if** the woman had **pre-eclampsia**.", "3": "Tidal volume **rises** and PaCO2 falls (respiratory alkalosis).\n\n**Would be correct if** the question asked about **opioid overdose** with hypoventilation.", "4": "Creatinine **falls** in pregnancy; a ''normal'' non-pregnant creatinine may be abnormal in pregnancy.\n\n**Would be correct if** the woman had **pre-eclampsia or kidney disease** with reduced GFR."}'),
  ('PHS-0150', 'Physiology', 'Reproduction', 'Erection and ejaculation', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which autonomic pathway and messenger produce penile erection?', '["Sympathetic hypogastric nerves releasing noradrenaline", "Somatic pudendal nerve releasing ACh at skeletal muscle", "Parasympathetic nerves raising cAMP via β2 receptors", "Parasympathetic ACh directly contracting cavernosal smooth muscle", "Parasympathetic pelvic nerves (S2–S4) releasing NO, raising cGMP in cavernosal smooth muscle"]', 0, 4, '**Erection** is **parasympathetic** (pelvic splanchnic nerves, **S2–S4**). Nerves and endothelium release **nitric oxide**, which activates **guanylyl cyclase → cGMP**. Cavernosal smooth muscle relaxes, arteries dilate, sinusoids fill and veins are compressed. **PDE5 inhibitors** (sildenafil) slow cGMP breakdown.

**Emission** (moving semen into the urethra) is **sympathetic** (hypogastric, T11–L2). **Ejaculation** is **somatic** (pudendal nerve, bulbospongiosus contraction).

## "Point, Squeeze and Shoot"
| Stage | Nerve | Messenger |
|---|---|---|
| **Erection (Point)** | **Parasympathetic, S2–S4** | **NO → cGMP** |
| Emission (Squeeze) | Sympathetic, T11–L2 | Noradrenaline (α1) |
| Ejaculation (Shoot) | Somatic, pudendal | ACh |

Contraindication: PDE5 inhibitors with **nitrates** (severe hypotension).

> Erection = parasympathetic + NO + cGMP.', '{"0": "Sympathetic noradrenaline causes **detumescence** and **emission**, not erection.\n\n**Would be correct if** the question asked about **emission** of semen.", "1": "The pudendal nerve controls **ejaculation** through skeletal muscle.\n\n**Would be correct if** the question asked about **ejaculation**.", "2": "Parasympathetic nerves act mainly via NO and cGMP, not β2 receptors and cAMP.\n\n**Would be correct if** the question asked about **alprostadil** (PGE1), which raises cAMP.", "3": "Erection needs smooth muscle **relaxation**, not contraction. ACh helps mainly by releasing NO from endothelium.\n\n**Would be correct if** the question asked how parasympathetic nerves **contract the bladder detrusor** (M3) during micturition."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHS-0151', 'Physiology', 'Reproduction', 'Klinefelter syndrome', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A tall 25-year-old man with small firm testes, gynaecomastia and infertility has a 47,XXY karyotype. Which hormone pattern is expected?', '["Low FSH and LH, low testosterone", "Normal FSH, high testosterone", "High FSH and LH, low testosterone, low inhibin B", "Low FSH, high inhibin B", "High prolactin, low LH"]', 2, 2, 'In **Klinefelter syndrome** (47,XXY), the seminiferous tubules **hyalinise** (Sertoli damage → **low inhibin B**, azoospermia) and **Leydig cells** fail (**low testosterone**). Loss of negative feedback raises **FSH** (most) and **LH**: **primary (hypergonadotrophic) hypogonadism**. Relatively high oestrogen (more aromatisation, high SHBG) causes **gynaecomastia**.

## Male hypogonadism
| Type | FSH/LH | Testosterone | Examples |
|---|---|---|---|
| **Primary (testicular)** | **↑** | ↓ | **Klinefelter**, mumps orchitis, chemotherapy, cryptorchidism |
| Secondary (pituitary/hypothalamic) | **↓** | ↓ | **Kallmann**, pituitary tumour, hyperprolactinaemia, anabolic steroids |

> Klinefelter: testes fail, FSH and LH climb.', '{"0": "Low FSH and LH with low testosterone is **secondary** hypogonadism.\n\n**Would be correct if** the man had **Kallmann syndrome** (anosmia) or a pituitary tumour.", "1": "Testosterone is **low** in Klinefelter.\n\n**Would be correct if** the question asked about **androgen insensitivity**, where testosterone and LH are high.", "3": "Inhibin B is **low** because Sertoli cells are damaged.\n\n**Would be correct if** the question asked about a **Sertoli cell tumour** making inhibin.", "4": "Prolactin is not the main issue in Klinefelter.\n\n**Would be correct if** the man had a **prolactinoma** with low libido and low LH."}'),
  ('PHS-0152', 'Physiology', 'Reproduction', 'Kallmann syndrome', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 17-year-old boy has not entered puberty and cannot smell. FSH, LH and testosterone are all low. What is the cause?', '["Testicular failure from an extra X chromosome", "Androgen receptor mutation", "Prolactinoma", "Failure of GnRH neurons to migrate from the olfactory placode to the hypothalamus", "5α-reductase deficiency"]', 3, 3, 'In **Kallmann syndrome**, **GnRH neurons** fail to migrate with the olfactory nerve fibres from the **olfactory placode** to the hypothalamus. The result is **GnRH deficiency** (low LH, FSH and sex steroids: **hypogonadotrophic hypogonadism**) plus **anosmia** (hypoplastic olfactory bulbs). Common gene: **KAL1 (ANOS1)**, X-linked.

```flow
Olfactory placode
GnRH neurons should migrate along olfactory nerves to the hypothalamus
Migration fails
No GnRH → low LH, FSH → low testosterone → no puberty
Olfactory bulbs underdeveloped → anosmia
```

Treatment: **pulsatile GnRH** or gonadotrophins (for fertility); testosterone (for puberty). Continuous GnRH (leuprolide) would **suppress** the axis.

> Delayed puberty + anosmia + low LH/FSH = Kallmann.', '{"0": "Testicular failure (Klinefelter) gives **high** FSH and LH.\n\n**Would be correct if** FSH and LH were **high** with small firm testes and gynaecomastia.", "1": "Androgen receptor mutation gives **high** testosterone and LH, with a female phenotype in complete forms.\n\n**Would be correct if** a phenotypic girl had **primary amenorrhoea**, breasts and no pubic hair.", "2": "A prolactinoma can lower GnRH but does not cause anosmia.\n\n**Would be correct if** prolactin were **very high** with headache and visual field loss.", "4": "5α-reductase deficiency causes ambiguous genitalia at birth with virilisation at puberty, not absent puberty with anosmia.\n\n**Would be correct if** a 46,XY child raised as a girl **virilised** at puberty."}'),
  ('PHS-0153', 'Physiology', 'Reproduction', 'Labour and oxytocin', 'easy', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'As the fetal head stretches the cervix, uterine contractions become stronger and more frequent. Which mechanism explains this?', '["Ferguson reflex: cervical stretch releases oxytocin, a positive feedback loop", "Negative feedback of oxytocin on the hypothalamus", "Progesterone surge from the placenta", "hCG rise at term", "Prolactin release from cervical stretch"]', 0, 0, 'The **Ferguson reflex**: stretch of the cervix and vagina sends signals to the hypothalamus, releasing **oxytocin** from the **posterior pituitary**. Oxytocin acts on uterine **oxytocin receptors** (which increase greatly at term under oestrogen) via **Gq → IP3/Ca2+**, causing stronger contractions, which push the head further down, causing more stretch: **positive feedback** until delivery.

```flow
Fetal head stretches cervix
Afferents to hypothalamus
Oxytocin released (posterior pituitary)
Uterine contraction (Gq, Ca2+) + prostaglandins
More stretch → more oxytocin (positive feedback) → delivery
```

| Factor | Role in labour |
|---|---|
| **Oxytocin** | Contractions; positive feedback |
| **Oestrogen** | ↑ Oxytocin receptors, gap junctions |
| Prostaglandins (PGE2, PGF2α) | Cervical ripening, contractions |
| **Progesterone** | Keeps uterus **quiet** in pregnancy (fall in its effect permits labour) |

> Cervical stretch → oxytocin → contraction → more stretch (positive feedback).', '{"1": "Negative feedback would **reduce** contractions. Labour uses positive feedback.\n\n**Would be correct if** the question asked about most hormone systems, such as **cortisol** suppressing ACTH.", "2": "Progesterone **relaxes** the uterus; a progesterone surge would stop labour.\n\n**Would be correct if** the question asked which hormone maintains **uterine quiescence** in pregnancy.", "3": "hCG peaks at 10 weeks and has no role at term.\n\n**Would be correct if** the question asked which hormone maintains the **corpus luteum** in early pregnancy.", "4": "Prolactin is released by **suckling**, not cervical stretch.\n\n**Would be correct if** the question asked which hormone suckling releases to **make milk**."}'),
  ('PHS-0154', 'Physiology', 'Reproduction', 'Combined oral contraceptive pill', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'How does the combined oral contraceptive pill mainly prevent pregnancy?', '["It kills sperm in the vagina", "It causes the corpus luteum to regress", "It stimulates the LH surge early", "It blocks implantation only, with ovulation unaffected", "Oestrogen and progestogen suppress GnRH, FSH and the LH surge, preventing ovulation"]', 0, 4, 'The **combined pill** contains an **oestrogen** (ethinylestradiol) and a **progestogen**. Continuous negative feedback suppresses **GnRH**, **FSH** (so no follicle becomes dominant) and the **LH surge**, so **ovulation does not occur**. The progestogen also **thickens cervical mucus** and makes the endometrium thin. The pill-free week causes a **withdrawal bleed**.

| Component | Main effect |
|---|---|
| **Oestrogen** | **↓ FSH** → no dominant follicle |
| **Progestogen** | **↓ LH surge**, thick cervical mucus, thin endometrium |

Risks: **venous thromboembolism** (oestrogen raises clotting factors), hypertension. Contraindicated in migraine with aura, smokers over 35, history of VTE, breast cancer.

> Combined pill: suppresses FSH and the LH surge → no ovulation.', '{"0": "The pill is not a spermicide.\n\n**Would be correct if** the question asked about **nonoxynol-9** spermicidal gels.", "1": "The pill prevents ovulation, so no corpus luteum forms in the first place.\n\n**Would be correct if** the question asked about **luteolysis** at the end of a non-conception cycle (falling LH, prostaglandins).", "2": "The pill **prevents** the LH surge.\n\n**Would be correct if** the question asked about **clomiphene**, which raises FSH and LH to induce ovulation.", "3": "The combined pill mainly blocks ovulation; endometrial effects are secondary.\n\n**Would be correct if** the question asked about the **copper IUD**, which mainly prevents fertilisation and implantation."}'),
  ('PHS-0155', 'Physiology', 'Reproduction', 'Progesterone actions', 'easy', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A woman tracking her fertility notices her basal body temperature rises by about 0.3–0.5 °C and stays raised for about two weeks each cycle. Which hormone causes this, and what does it tell her?', '["Oestradiol from the follicle; ovulation is about to happen", "LH; she is at the peak of the LH surge", "FSH; a new follicle is being recruited", "Progesterone from the corpus luteum; ovulation has occurred", "Prolactin; she is pregnant"]', 3, 3, 'After ovulation, the **corpus luteum** makes **progesterone**, which acts on the hypothalamic **thermoregulatory centre** and raises basal body temperature. A sustained rise means **ovulation has already occurred**. A **day-21 serum progesterone** (7 days before menses) above about 30 nmol/L also confirms ovulation.

## Progesterone actions
| Target | Effect |
|---|---|
| Endometrium | **Secretory** change; prepares for implantation |
| Cervical mucus | **Thick**, hostile to sperm |
| Myometrium | Relaxes (pregnancy maintenance) |
| Hypothalamus | **↑ Body temperature**, ↓ LH and FSH |
| Breathing | ↑ Ventilation (respiratory alkalosis in pregnancy) |
| Smooth muscle | Relaxes (constipation, reflux in pregnancy) |

> Temperature rise after ovulation = progesterone from the corpus luteum.', '{"0": "Oestradiol before ovulation does not raise basal temperature, and a rise appears only after ovulation.\n\n**Would be correct if** the question asked which hormone makes cervical mucus **thin and stretchy** before ovulation.", "1": "The LH surge itself does not cause a sustained temperature rise.\n\n**Would be correct if** the question asked what **home ovulation kits** detect.", "2": "FSH recruitment happens in the early follicular phase, without a temperature change.\n\n**Would be correct if** the question asked which hormone rises slightly at the **start** of the cycle.", "4": "A temperature rise lasting only two weeks then falling with menses means no pregnancy; if pregnant, it would stay high (because of progesterone, not prolactin).\n\n**Would be correct if** the question asked which hormone makes **milk** after delivery."}'),
  ('PHS-0156', 'Physiology', 'Reproduction', 'Polycystic ovary syndrome', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 24-year-old woman has irregular periods, acne, hirsutism and obesity. Ultrasound shows many small peripheral follicles. Which hormonal feature is typical?', '["Low LH and high FSH", "Low androgens and high oestradiol", "High prolactin as the primary cause", "Low insulin levels", "High LH relative to FSH and high androgens, with insulin resistance"]', 0, 4, 'In **PCOS**, increased **GnRH pulse frequency** favours **LH** over FSH (LH:FSH often > 2). LH drives **theca cell androgen** production. **Insulin resistance** and high insulin add to androgen production (insulin acts with LH on theca cells) and lower **SHBG**, raising free testosterone. Relatively low FSH means follicles arrest without a dominant one: **anovulation**.

```flow
↑ GnRH pulse frequency → LH > FSH
LH + insulin → theca cells → excess androgens
↓ SHBG → more free testosterone → acne, hirsutism
Low FSH effect → follicles arrest → anovulation, irregular periods
```

Rotterdam criteria (2 of 3): **oligo/anovulation**, **hyperandrogenism**, **polycystic ovaries** on ultrasound.

Treatment: weight loss, **metformin**, combined pill (cycles and androgens), **letrozole or clomiphene** (fertility). Unopposed oestrogen raises **endometrial cancer** risk.

> PCOS: LH high, androgens high, insulin resistance, anovulation.', '{"0": "Low LH with high FSH suggests early ovarian failure.\n\n**Would be correct if** the woman had **premature ovarian insufficiency** with high FSH.", "1": "Androgens are **high** in PCOS.\n\n**Would be correct if** the woman had an **oestrogen-secreting granulosa cell tumour**.", "2": "Prolactin can be mildly raised in PCOS but is not the cause.\n\n**Would be correct if** she had **galactorrhoea** with a prolactinoma.", "3": "Insulin is usually **high** (insulin resistance).\n\n**Would be correct if** the question asked about **type 1 diabetes**."}'),
  ('PHS-0157', 'Physiology', 'Reproduction', 'Spermatogenesis and temperature', 'easy', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A man with an undescended testis that remains in the abdomen into adulthood is at risk of infertility from that testis. Why?', '["Spermatogenesis needs a temperature about 2–3 °C below core body temperature", "Leydig cells cannot make testosterone in the abdomen", "The abdominal testis lacks FSH receptors", "The vas deferens is always absent", "Abdominal pressure crushes the seminiferous tubules"]', 0, 0, '**Spermatogenesis** works best at about **2–3 °C below core temperature**. The scrotum keeps the testes cool through the **pampiniform plexus** (countercurrent heat exchange), **dartos** and **cremaster** muscles and thin skin. In **cryptorchidism**, the warmer abdominal environment damages germ cells, while **Leydig cells** (testosterone) keep working. Undescended testes also have a higher risk of **germ cell tumours** (seminoma), even after orchidopexy.

| Cell | Effect of heat |
|---|---|
| **Germ cells** | **Damaged** → low sperm |
| Leydig cells | Mostly preserved → normal testosterone |

Orchidopexy is recommended before about **12–18 months** of age.

> Sperm need a cool scrotum; Leydig cells do not.', '{"1": "Leydig cells usually keep making testosterone in an undescended testis.\n\n**Would be correct if** the question asked about **Leydig cell failure** (as in Klinefelter or after radiation).", "2": "FSH receptors are present; temperature is the problem.\n\n**Would be correct if** the question asked about **FSH receptor mutations** (rare).", "3": "The vas deferens is usually present in cryptorchidism.\n\n**Would be correct if** the patient had **cystic fibrosis**, with congenital bilateral absence of the vas deferens.", "4": "Pressure is not the mechanism.\n\n**Would be correct if** the question asked about **testicular torsion**, where twisting cuts off the blood supply."}'),
  ('PHS-0158', 'Physiology', 'Reproduction', 'Fertilisation and capacitation', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Freshly ejaculated sperm cannot fertilise an egg until they have spent time in the female tract. What change is needed, and where does fertilisation usually occur?', '["Capacitation (removal of glycoproteins and cholesterol from the sperm membrane); ampulla of the uterine tube", "Acrosome formation; uterine cavity", "Meiosis II of the sperm; isthmus of the tube", "Tail growth; cervix", "Mitochondrial loss; fimbriae"]', 0, 0, '**Capacitation** takes several hours in the female tract: cholesterol and glycoproteins are removed from the sperm head membrane, and motility becomes hyperactive. Only capacitated sperm can undergo the **acrosome reaction** at the **zona pellucida** (binding ZP3), releasing enzymes (acrosin, hyaluronidase) to penetrate it. Fertilisation usually occurs in the **ampulla** of the uterine tube. Sperm entry triggers the **cortical reaction** (blocks polyspermy) and completion of the **oocyte''s meiosis II**.

```flow
Ejaculation → cervix → uterus → tube
Capacitation (hours)
Acrosome reaction at zona pellucida (ZP3)
Sperm fuses with oocyte in the ampulla
Cortical reaction (block to polyspermy); oocyte completes meiosis II
```

> Sperm must capacitate first; fertilisation is in the ampulla.', '{"1": "The acrosome forms during **spermiogenesis** in the testis, and fertilisation is not in the uterus.\n\n**Would be correct if** the question asked where the embryo **implants** (uterine wall, usually posterior upper body).", "2": "Sperm complete meiosis in the testis; it is the **oocyte** that completes meiosis II at fertilisation.\n\n**Would be correct if** the question asked which cell completes **meiosis II** only after sperm entry (the secondary oocyte).", "3": "The tail forms in the testis (spermiogenesis).\n\n**Would be correct if** the question asked which part of the female tract filters out abnormal sperm (**cervical mucus**).", "4": "Sperm mitochondria are destroyed after fertilisation, not before; fimbriae collect the oocyte.\n\n**Would be correct if** the question asked why **mitochondrial DNA** is inherited from the **mother**."}'),
  ('PHS-0159', 'Physiology', 'Reproduction', 'Androgen insensitivity syndrome', 'hard', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'A 16-year-old with normal breasts, female external genitalia, scant pubic hair and primary amenorrhoea is found to have a blind vaginal pouch, no uterus, and intra-abdominal testes. Karyotype 46,XY. Which hormone pattern fits?', '["High testosterone, high LH, normal-to-high oestradiol", "Low testosterone, high LH", "Low testosterone, low LH", "High testosterone, low LH", "Low AMH, uterus present"]', 0, 0, 'In **complete androgen insensitivity syndrome (CAIS)**, the **androgen receptor** does not work. Testes form (SRY present) and make **AMH**, so **Müllerian structures regress** (no uterus, tubes or upper vagina). Testosterone cannot act, so **Wolffian ducts regress** and external genitalia are female. The hypothalamus and pituitary also ignore testosterone, so **LH rises** and drives more **testosterone**, which is **aromatised to oestradiol**: **breast development**. Testes are removed after puberty (tumour risk).

## Primary amenorrhoea with absent uterus
| | CAIS | Müllerian agenesis (MRKH) |
|---|---|---|
| Karyotype | **46,XY** | 46,XX |
| Gonads | **Testes** | Ovaries |
| Pubic hair | **Scant** | Normal |
| Testosterone | **Male range (high)** | Female range |

> CAIS: testosterone and LH high, no response; oestrogen from aromatisation gives breasts.', '{"1": "Testosterone is **high**, not low, because LH is high and the testes are normal.\n\n**Would be correct if** the child had **gonadal dysgenesis** (e.g. Swyer syndrome, 46,XY) with non-functioning gonads.", "2": "Low testosterone and low LH would mean hypothalamic or pituitary failure.\n\n**Would be correct if** the patient had **Kallmann syndrome**.", "3": "LH is **high** because the hypothalamus and pituitary cannot sense testosterone.\n\n**Would be correct if** the patient were taking **exogenous testosterone** (which suppresses LH).", "4": "AMH is normal from the testes, so the uterus is **absent**.\n\n**Would be correct if** the patient had **persistent Müllerian duct syndrome** (AMH or AMH receptor defect) in a normal male."}'),
  ('PHS-0160', 'Physiology', 'Reproduction', 'Placental hormones', 'moderate', 'BRS Physiology Ch. 7; Guyton and Hall Textbook of Medical Physiology; Costanzo Physiology', 'Which hormone measured in maternal urine reflects the combined function of the fetus and placenta, because the placenta needs fetal adrenal precursors to make it?', '["Progesterone", "Oestriol", "hCG", "hPL", "Relaxin"]', 1, 1, 'The placenta lacks **17α-hydroxylase**, so it cannot make androgens. The **fetal adrenal** makes **DHEA-S**, the **fetal liver** 16-hydroxylates it, and the **placenta** aromatises it to **oestriol**. So oestriol reflects the health of the **fetoplacental unit** (and is part of the **quadruple test**: low in Down syndrome).

```flow
Maternal cholesterol → placenta → pregnenolone
Fetal adrenal → DHEA-S
Fetal liver → 16-OH-DHEA-S
Placenta (aromatase) → oestriol → maternal blood and urine
```

## Placental hormones
| Hormone | Main role |
|---|---|
| hCG | Maintains corpus luteum |
| **Progesterone** | Uterine quiescence (placenta makes it from maternal cholesterol) |
| **Oestriol** | **Marker of fetoplacental unit** |
| hPL | Anti-insulin, fetal nutrition |

> Oestriol needs the fetus, liver and placenta: a marker of fetal well-being.', '{"0": "The placenta makes progesterone from **maternal** cholesterol without fetal help.\n\n**Would be correct if** the question asked which hormone the placenta makes **independently** of the fetus.", "2": "hCG comes from the syncytiotrophoblast alone.\n\n**Would be correct if** the question asked about the hormone tested in **pregnancy tests**.", "3": "hPL reflects placental mass, not fetal adrenal function.\n\n**Would be correct if** the question asked which hormone causes **insulin resistance** in pregnancy.", "4": "Relaxin from the corpus luteum and placenta softens ligaments and the cervix.\n\n**Would be correct if** the question asked which hormone **loosens the pelvic ligaments**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Physiology', 'Reproduction'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHS-0141' AND 'PHS-0160';

INSERT INTO question_counters (prefix, n) VALUES ('PHS', 160) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 160);
