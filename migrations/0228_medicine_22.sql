-- PGET Paper II and FCPS Part 1: Medicine, Dermatology, 20 questions (MED-0421 to MED-0440).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0421', 'Medicine', 'Dermatology', 'Moderate acne vulgaris', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 17-year-old girl has inflamed papules, pustules and some comedones on her face and upper back, with no nodules or scarring. Topical benzoyl peroxide alone for 3 months has not helped enough. What is the best next treatment?', '["Topical retinoid with benzoyl peroxide plus oral doxycycline (or lymecycline) for up to 3 months", "Oral isotretinoin immediately", "Oral prednisolone", "Topical clindamycin alone long term", "Oral erythromycin as the first choice"]', 0, 0, '## Acne treatment ladder

```flow
Mild (comedones, few papules)
 -> topical RETINOID (adapalene) + BENZOYL PEROXIDE (or azelaic acid)
Moderate (papules, pustules)
 -> topical combination + ORAL TETRACYCLINE (doxycycline/lymecycline)
    max about 3 months; always with topical BPO to limit resistance
 -> girls: combined oral contraceptive (co-cyprindiol) as alternative
Severe (nodules, cysts, scarring) or failed treatment
 -> ORAL ISOTRETINOIN (dermatologist; pregnancy prevention)
```

Tetracyclines: avoid in pregnancy and under 12; photosensitivity.

> Key point: moderate acne not helped by topical treatment is stepped up to a topical combination plus a short course of oral tetracycline.', '{"1": "Isotretinoin is for severe nodular or scarring acne, or failure of the above.\n\n**Would be correct if** she had nodulocystic acne with scarring.", "2": "Oral steroids cause or worsen acne.\n\n**Would be correct if** she had acne fulminans with systemic features, short-term alongside isotretinoin under a specialist.", "3": "Topical antibiotics alone breed resistance.\n\n**Would be correct if** clindamycin were combined with benzoyl peroxide for mild-to-moderate acne.", "4": "Erythromycin is less effective and causes more GI upset than a tetracycline.\n\n**Would be correct if** she were pregnant, when tetracyclines are contraindicated."}'),
  ('MED-0422', 'Medicine', 'Dermatology', 'Seborrhoeic dermatitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man has itchy, red, greasy scaling of the scalp, eyebrows, nasolabial folds and behind the ears, worse in winter and with stress. What is the most appropriate first-line treatment?', '["Oral terbinafine", "Potent topical steroid to the face long term", "Oral isotretinoin", "Topical permethrin", "Ketoconazole 2% shampoo and cream"]', 0, 4, '## Seborrhoeic dermatitis

```flow
Inflammatory reaction to MALASSEZIA yeast in sebaceous areas
 -> scalp (dandruff), eyebrows, nasolabial folds, ears, chest
 -> greasy yellow scale on red skin
 -> infants: cradle cap
 -> SEVERE or sudden widespread disease -> think HIV, Parkinson disease
 -> treat: KETOCONAZOLE shampoo/cream, selenium sulphide, short mild steroid
```

> Key point: seborrhoeic dermatitis is treated with topical antifungals such as ketoconazole; severe new disease can signal HIV.', '{"0": "Oral terbinafine treats dermatophyte nail and scalp infections, not Malassezia dermatitis.\n\n**Would be correct if** he had fungal nail infection (onychomycosis) confirmed by microscopy.", "1": "Long-term potent steroids on the face cause atrophy, telangiectasia and perioral dermatitis.\n\n**Would be correct if** he had a thick psoriatic plaque on the elbow.", "2": "Isotretinoin is for severe acne.\n\n**Would be correct if** he had nodular scarring acne.", "3": "Permethrin treats scabies and lice.\n\n**Would be correct if** he had itchy burrows between the fingers with family members affected."}'),
  ('MED-0423', 'Medicine', 'Dermatology', 'Allergic contact dermatitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old woman has itchy, red, vesicular, eczematous patches on her earlobes, wrist under her watch strap and around her navel where her jeans stud touches. What is the most useful test to confirm the cause?', '["Skin prick testing", "Serum total IgE", "Patch testing (nickel likely)", "Skin biopsy for immunofluorescence", "KOH microscopy of skin scrapings"]', 2, 2, '## Contact dermatitis

| | IRRITANT | ALLERGIC |
|---|---|---|
| Mechanism | Direct damage (soap, water, detergents) | TYPE IV delayed hypersensitivity |
| Who | Anyone with enough exposure (hand eczema in cleaners, nurses) | Sensitised people |
| Common causes | Soaps, solvents | NICKEL, fragrances, hair dye (PPD), rubber, chromate (cement) |
| Test | None | PATCH TESTING |

```flow
Type IV reaction -> patch test (read at 48 and 96 h)
Type I (immediate: urticaria, anaphylaxis) -> skin prick test / specific IgE
```

> Key point: allergic contact dermatitis is a type IV reaction confirmed by patch testing; nickel is the commonest cause.', '{"0": "Skin prick tests detect immediate IgE (type I) allergy.\n\n**Would be correct if** she had urticaria and wheeze minutes after eating peanuts.", "1": "Total IgE is non-specific and does not identify contact allergens.\n\n**Would be correct if** ABPA or atopic disease severity were being assessed.", "3": "Immunofluorescence diagnoses blistering diseases such as pemphigoid.\n\n**Would be correct if** an elderly woman had tense blisters on the limbs.", "4": "KOH microscopy diagnoses fungal infection.\n\n**Would be correct if** she had an annular scaly rash with central clearing (tinea)."}'),
  ('MED-0424', 'Medicine', 'Dermatology', 'Vitiligo', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old man has well-defined depigmented, milky-white patches on his hands, around his mouth and eyes, which are spreading. The patches glow under Wood''s lamp. He has a family history of thyroid disease. Which condition should be screened for?', '["Leprosy", "Tinea versicolor", "Tuberous sclerosis", "Autoimmune thyroid disease", "Hypopituitarism"]', 3, 3, '## Hypopigmented and depigmented patches

| Condition | Clues |
|---|---|
| VITILIGO | COMPLETE DEPIGMENTATION, symmetrical, periorificial, hands; bright under WOOD''S LAMP; autoimmune |
| Pityriasis versicolor | Fine scale, hypo/hyperpigmented, trunk, KOH spaghetti and meatballs |
| Leprosy | Hypopigmented, ANAESTHETIC patches, thick nerves |
| Pityriasis alba | Children, faint patches on face, atopy |
| Tuberous sclerosis | Ash-leaf macules from birth, seizures |

Vitiligo associations: AUTOIMMUNE THYROID disease, type 1 diabetes, Addison, pernicious anaemia, alopecia areata.

Treatment: sun protection, topical steroids or tacrolimus, narrowband UVB.

> Key point: vitiligo is autoimmune; screen for thyroid disease and other autoimmune conditions.', '{"0": "Leprosy patches are hypopigmented but not milky white, and they lose sensation.\n\n**Would be correct if** his patches were numb with thickened ulnar nerves.", "1": "Tinea versicolor has fine scale and does not cause complete depigmentation.\n\n**Would be correct if** he had scaly patches on the trunk with KOH showing hyphae and yeasts.", "2": "Ash-leaf macules are present from infancy with seizures and angiofibromas.\n\n**Would be correct if** a child had epilepsy, hypopigmented ash-leaf macules and facial angiofibromas.", "4": "Hypopituitarism causes pallor, not patchy depigmentation.\n\n**Would be correct if** he had low ACTH, low TSH and loss of body hair after pituitary surgery."}'),
  ('MED-0425', 'Medicine', 'Dermatology', 'Alopecia areata', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old woman has 3 round, smooth patches of complete hair loss on her scalp that appeared over 2 weeks. The skin in the patches looks normal, not scaly or scarred, and short broken ''exclamation mark'' hairs are seen at the edges. What is the most likely diagnosis?', '["Alopecia areata", "Tinea capitis", "Trichotillomania", "Discoid lupus", "Telogen effluvium"]', 0, 0, '## Patchy hair loss

| Condition | Scalp | Clues |
|---|---|---|
| ALOPECIA AREATA | Smooth, normal skin | EXCLAMATION MARK hairs, autoimmune, nail pitting |
| Tinea capitis | SCALY, broken hairs, may be inflamed (kerion) | Children, KOH/culture |
| Trichotillomania | Irregular, hairs of different lengths | Hair pulling, stress |
| Discoid lupus | SCARRING, red scaly plaques | Permanent loss |
| Telogen effluvium | DIFFUSE thinning | 2 to 3 months after illness, childbirth |

Alopecia areata: often regrows; intralesional or potent topical steroids; JAK inhibitors for severe.

> Key point: smooth round patches with exclamation mark hairs on normal skin = alopecia areata.', '{"1": "Tinea capitis causes scaly patches with broken hairs, mainly in children.\n\n**Would be correct if** a child had scaly patches with black dots and a positive fungal culture.", "2": "Trichotillomania gives irregular patches with broken hairs of different lengths.\n\n**Would be correct if** she admitted to pulling her hair under stress.", "3": "Discoid lupus causes scarring alopecia with red scaly plaques.\n\n**Would be correct if** the patches were scarred with follicular plugging and pigment change.", "4": "Telogen effluvium is diffuse thinning, not well-defined patches.\n\n**Would be correct if** she noticed diffuse shedding 3 months after childbirth."}'),
  ('MED-0426', 'Medicine', 'Dermatology', 'DRESS syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'Four weeks after starting carbamazepine, a 40-year-old woman develops fever, a widespread morbilliform rash, facial swelling and lymphadenopathy. Eosinophils are 3.1 x10^9/L, ALT 420 U/L and atypical lymphocytes are seen. There is no mucosal involvement or skin detachment. What is the diagnosis?', '["Stevens-Johnson syndrome", "Simple drug-induced urticaria", "Measles", "Fixed drug eruption", "DRESS (drug reaction with eosinophilia and systemic symptoms)"]', 0, 4, '## Severe cutaneous adverse reactions

| | DRESS | SJS/TEN |
|---|---|---|
| Onset after drug | 2 to 8 WEEKS (late) | 4 days to 4 weeks |
| Skin | Morbilliform rash, FACIAL OEDEMA | Blisters, SKIN DETACHMENT, target lesions |
| Mucosa | Mild or none | SEVERE (2 or more sites) |
| Systemic | EOSINOPHILIA, atypical lymphocytes, HEPATITIS, nephritis, lymphadenopathy | Less organ involvement |
| Drugs | Anticonvulsants, ALLOPURINOL, sulfonamides, dapsone, minocycline | Similar drugs |

DRESS: stop drug, supportive care, systemic steroids if organ involvement; HHV-6 reactivation; never re-challenge.

> Key point: rash, fever, facial swelling, eosinophilia and hepatitis weeks after starting an anticonvulsant = DRESS.', '{"0": "SJS has mucosal erosions and skin detachment, which she does not have.\n\n**Would be correct if** she had painful mouth and eye erosions with blistering under 10% of the body surface.", "1": "Urticaria is itchy wheals without fever, eosinophilia or hepatitis.\n\n**Would be correct if** she had transient wheals within hours of a dose.", "2": "Measles has cough, coryza, conjunctivitis and Koplik spots, without eosinophilia.\n\n**Would be correct if** an unvaccinated child had cough, red eyes and Koplik spots before the rash.", "3": "A fixed drug eruption is a single or few dusky patches that recur at the same site.\n\n**Would be correct if** a round violaceous patch recurred on the lip each time she took a drug."}'),
  ('MED-0427', 'Medicine', 'Dermatology', 'Erythema multiforme', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 25-year-old man has recurrent episodes of a symmetrical rash on his palms, backs of hands and forearms, made of target lesions with three rings and a dusky centre. Each episode follows a cold sore by about a week. There is mild oral involvement only. What is the most likely trigger and preventive treatment?', '["Drug reaction; stop all medicines permanently", "Streptococcal infection; long-term penicillin", "Herpes simplex virus; continuous oral aciclovir for recurrent episodes", "Lyme disease; doxycycline", "Mycoplasma; azithromycin long term"]', 2, 2, '## Erythema multiforme (EM)

```flow
EM MINOR: typical TARGET lesions (3 zones), acral, symmetrical,
 mild or no mucosal involvement
 -> commonest trigger: HERPES SIMPLEX (also mycoplasma, drugs less often)
 -> self-limiting in 2 to 4 weeks
 -> RECURRENT HSV-associated EM -> continuous oral ACICLOVIR suppression
EM MAJOR: + significant mucosal involvement (often mycoplasma)
SJS/TEN: flat atypical targets, widespread, detachment, usually DRUGS
```

> Key point: recurrent erythema multiforme after cold sores is HSV-driven and can be prevented with continuous aciclovir.', '{"0": "EM minor is mostly infection-triggered; the cold sore link points to HSV.\n\n**Would be correct if** he had SJS with widespread atypical targets and mucosal erosions after starting lamotrigine.", "1": "Streptococcal infection is linked to erythema nodosum and guttate psoriasis.\n\n**Would be correct if** he had recurrent rheumatic fever needing secondary prophylaxis.", "3": "Lyme disease causes erythema migrans, a single expanding ring.\n\n**Would be correct if** he had an expanding red ring after a tick bite in an endemic area.", "4": "Mycoplasma can trigger EM major, but recurrences after cold sores point to HSV.\n\n**Would be correct if** he had atypical pneumonia with EM major and prominent mucosal involvement (treat the infection, not long term)."}'),
  ('MED-0428', 'Medicine', 'Dermatology', 'Pyoderma gangrenosum', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 34-year-old woman with ulcerative colitis has a rapidly enlarging, very painful ulcer on her shin with a violaceous, undermined edge. It started as a pustule after a minor knock, and got worse after surgical debridement. Swabs grow only skin flora. What is the diagnosis and first treatment?', '["Venous ulcer; compression bandaging", "Pyoderma gangrenosum; systemic steroids (and avoid debridement)", "Necrotising fasciitis; emergency debridement", "Ecthyma; oral antibiotics", "Basal cell carcinoma; excision"]', 1, 1, '## Pyoderma gangrenosum

```flow
Neutrophilic dermatosis
 -> associated: IBD (UC, Crohn), RA, haematological malignancy, myeloma
 -> pustule -> rapidly enlarging PAINFUL ulcer, VIOLACEOUS UNDERMINED edge
 -> PATHERGY: trauma (including SURGERY) makes it worse
 -> diagnosis of exclusion (infection, vasculitis, malignancy)
 -> treat: potent topical steroid/tacrolimus (small),
    SYSTEMIC STEROIDS or ciclosporin; infliximab in IBD
```

> Key point: a painful violaceous undermined ulcer in a patient with IBD that worsens after debridement is pyoderma gangrenosum; treat with immunosuppression.', '{"0": "Venous ulcers are shallow, on the gaiter area, with varicose veins and less pain.\n\n**Would be correct if** she had a shallow medial malleolus ulcer with varicose eczema and normal ABPI.", "2": "Necrotising fasciitis is a fast systemic infection; debridement made her ulcer worse (pathergy).\n\n**Would be correct if** she had sepsis, crepitus and pain out of proportion with spreading necrosis.", "3": "Ecthyma is a bacterial punched-out ulcer with crusting, responding to antibiotics.\n\n**Would be correct if** swabs grew Streptococcus pyogenes from a crusted ulcer.", "4": "BCC is slow-growing over months to years, usually on sun-exposed face.\n\n**Would be correct if** an older man had a pearly rolled-edge nodule on his nose."}'),
  ('MED-0429', 'Medicine', 'Dermatology', 'Acanthosis nigricans', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old woman with obesity has velvety, dark brown thickening of the skin of her neck and armpits. She has irregular periods and acne. What should be checked?', '["Skin scraping for fungus", "Fasting glucose, HbA1c and features of insulin resistance (such as PCOS)", "Serum cortisol only", "Serum copper", "Urine porphyrins"]', 1, 1, '## Acanthosis nigricans

```flow
Velvety hyperpigmented plaques: neck, axillae, groin
 -> INSULIN RESISTANCE (commonest): obesity, type 2 diabetes,
    PCOS, Cushing, acromegaly
 -> MALIGNANT: sudden, extensive, older, mucosal, palms
    ("tripe palms"), especially GASTRIC ADENOCARCINOMA
 -> drugs: nicotinic acid, steroids
 -> treat the cause: weight loss, metformin
```

> Key point: acanthosis nigricans in a young obese woman points to insulin resistance (PCOS, prediabetes); sudden onset in an older adult suggests gastric cancer.', '{"0": "This is not a fungal infection.\n\n**Would be correct if** she had scaly patches with KOH showing yeasts (pityriasis versicolor).", "2": "Cortisol alone misses the far more common cause, insulin resistance; Cushing is checked if features suggest it.\n\n**Would be correct if** she had striae, proximal myopathy and hypertension.", "3": "Copper is checked for Wilson disease.\n\n**Would be correct if** she had liver disease with Kayser-Fleischer rings.", "4": "Porphyrins diagnose porphyria, which causes blisters on sun-exposed skin.\n\n**Would be correct if** she had fragile skin and blisters on the backs of the hands."}'),
  ('MED-0430', 'Medicine', 'Dermatology', 'Guttate psoriasis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 16-year-old boy develops many small, drop-shaped, scaly pink papules over his trunk and limbs, 2 weeks after a sore throat. Throat swab grew group A Streptococcus. What is the most likely diagnosis?', '["Pityriasis rosea", "Secondary syphilis", "Scarlet fever", "Guttate psoriasis", "Tinea corporis"]', 3, 3, '## Guttate psoriasis

```flow
Children and young adults
 -> 2 to 4 weeks after STREPTOCOCCAL throat infection
 -> showers of small DROP-LIKE scaly papules on trunk and limbs
 -> often clears in 3 to 4 months; may lead to plaque psoriasis
 -> treat: emollients, topical steroid/vitamin D analogue, UVB phototherapy
```

| | Guttate psoriasis | Pityriasis rosea |
|---|---|---|
| Trigger | Streptococcus | HHV-6/7 (viral) |
| First lesion | None | HERALD PATCH |
| Pattern | Drops everywhere | "Christmas tree" on the back, collarette scale |

> Key point: small drop-like scaly papules after a streptococcal sore throat = guttate psoriasis.', '{"0": "Pityriasis rosea starts with a herald patch, then oval patches along skin lines.\n\n**Would be correct if** a single large oval patch preceded a Christmas-tree rash on his back.", "1": "Secondary syphilis involves the palms and soles, with lymphadenopathy.\n\n**Would be correct if** he had a recent painless genital ulcer and a rash on the palms and soles.", "2": "Scarlet fever gives a sandpaper rash and strawberry tongue during the infection, not later scaly drops.\n\n**Would be correct if** he had fever, sore throat and a fine sandpaper rash with circumoral pallor.", "4": "Tinea corporis forms annular plaques with central clearing, not hundreds of drops.\n\n**Would be correct if** he had a few itchy rings with active scaly edges."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0431', 'Medicine', 'Dermatology', 'Venous leg ulcer', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman has a shallow, painless-to-mildly painful ulcer above the medial malleolus for 3 months, with surrounding brown pigmentation, eczema and varicose veins. Foot pulses are palpable and ankle-brachial pressure index is 0.95. What is the mainstay of treatment?', '["Long-term oral antibiotics", "Topical potent steroid to the ulcer base", "Urgent below-knee amputation", "Bed rest with legs dependent", "Multilayer compression bandaging"]', 0, 4, '## Leg ulcers

| | VENOUS | ARTERIAL | NEUROPATHIC |
|---|---|---|---|
| Site | GAITER area, MEDIAL malleolus | Toes, pressure points, lateral | Plantar, pressure areas |
| Look | Shallow, irregular, sloughy | PUNCHED-OUT, deep | Callus rim |
| Skin | Haemosiderin, eczema, lipodermatosclerosis | Shiny, hairless, cold | Normal or dry |
| Pain | Mild, better elevated | SEVERE, worse elevated (rest pain) | Painless |

```flow
Check ABPI BEFORE compression
 -> 0.8 to 1.3 -> full COMPRESSION (40 mmHg multilayer)
 -> 0.5 to 0.8 -> reduced compression, vascular review
 -> under 0.5 -> NO compression, urgent vascular referral
 -> over 1.3 -> calcified vessels (diabetes): toe pressures
```

> Key point: venous ulcers heal with compression once ABPI confirms adequate arterial supply.', '{"0": "Antibiotics are only for clinical infection (spreading cellulitis).\n\n**Would be correct if** she had spreading redness, warmth and fever around the ulcer.", "1": "Steroids on the ulcer base delay healing; mild steroid can treat the surrounding varicose eczema only.\n\n**Would be correct if** she had itchy varicose eczema without an ulcer.", "2": "Her circulation is adequate; this ulcer is treatable.\n\n**Would be correct if** she had unreconstructable critical limb ischaemia with wet gangrene and sepsis.", "3": "Dependency worsens venous hypertension; elevation helps.\n\n**Would be correct if** she had arterial rest pain, which may ease when the leg hangs down (but this needs vascular review)."}'),
  ('MED-0432', 'Medicine', 'Dermatology', 'Erythroderma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old man with long-standing psoriasis stopped his oral prednisolone (prescribed elsewhere) suddenly. Within a week over 90% of his skin is red and scaly. He is shivering, has ankle oedema and is tachycardic. What is the immediate priority?', '["Discharge with a potent topical steroid", "Admit for fluid balance, temperature control, emollients and monitoring for infection", "Start oral isotretinoin", "Phototherapy as an outpatient this week", "Restart high-dose prednisolone and discharge"]', 1, 1, '## Erythroderma

```flow
Red, inflamed skin over 90% of body surface
 -> causes: PSORIASIS (steroid withdrawal), ECZEMA, DRUGS,
    cutaneous T-cell lymphoma (Sezary), pityriasis rubra pilaris
 -> skin failure:
    HEAT LOSS (hypothermia), FLUID and protein loss (oedema, low albumin),
    high-output cardiac failure, INFECTION/SEPSIS
 -> ADMIT: warm room, fluids, nutrition, emollients, mild topical steroid,
    treat infection, find and treat the cause
```

> Key point: erythroderma is a dermatological emergency (skin failure) needing admission for fluid, temperature and infection control.', '{"0": "He is systemically unwell with skin failure.\n\n**Would be correct if** he had a small localised psoriatic flare with normal observations.", "2": "Isotretinoin is for acne; acitretin is a psoriasis retinoid used later by specialists.\n\n**Would be correct if** he had severe nodulocystic acne.", "3": "Phototherapy can worsen erythroderma and is not acute care.\n\n**Would be correct if** he had stable chronic plaque psoriasis not controlled by topical treatment.", "4": "Systemic steroids in psoriasis cause rebound flares; discharge is unsafe.\n\n**Would be correct if** he had a severe eczema flare with no systemic features, under specialist advice (short course)."}'),
  ('MED-0433', 'Medicine', 'Dermatology', 'Onychomycosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 55-year-old man with diabetes has thickened, yellow, crumbly toenails on both big toes for 2 years. Nail clippings show fungal hyphae and culture grows Trichophyton rubrum. Liver tests are normal. What is the best treatment?', '["Oral fluconazole for 1 week", "Topical clotrimazole cream for 2 weeks", "Oral terbinafine for about 3 months", "Oral griseofulvin for 2 weeks", "Topical steroid"]', 2, 2, '## Fungal nail infection

```flow
Dermatophytes (Trichophyton rubrum commonest) > yeasts
 -> confirm with CLIPPINGS (microscopy + culture) before oral treatment
 -> DERMATOPHYTE: ORAL TERBINAFINE
    fingernails 6 weeks, TOENAILS 3 MONTHS
    (check LFTs; rare hepatotoxicity)
 -> CANDIDA: itraconazole pulses
 -> mild/limited: amorolfine nail lacquer
 -> nail looks normal only after it grows out (12 to 18 months for toenails)
```

Treat in diabetes: fissures can let bacteria in, causing cellulitis.

> Key point: dermatophyte toenail infection is treated with oral terbinafine for about 3 months after confirming fungus.', '{"0": "A week of fluconazole does not cure dermatophyte nail infection.\n\n**Would be correct if** he had vaginal or oral candidiasis.", "1": "Creams do not penetrate the nail plate.\n\n**Would be correct if** he had athlete''s foot (tinea pedis) between the toes.", "3": "Griseofulvin is less effective and needs many months; it is mainly used for tinea capitis in children.\n\n**Would be correct if** a child had tinea capitis (Microsporum) where griseofulvin is used.", "4": "Steroids worsen fungal infection.\n\n**Would be correct if** he had nail psoriasis with pitting (topical steroid to the nail fold)."}'),
  ('MED-0434', 'Medicine', 'Dermatology', 'Hidradenitis suppurativa', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old woman who smokes and is overweight has recurrent painful nodules and abscesses in both armpits and groins for 3 years, with sinus tracts and rope-like scars. Cultures are repeatedly negative. What is the diagnosis?', '["Recurrent MRSA boils", "Hidradenitis suppurativa", "Crohn disease of the skin only", "Scrofula (TB lymphadenitis)", "Acanthosis nigricans"]', 1, 1, '## Hidradenitis suppurativa (HS)

```flow
Chronic follicular occlusion in apocrine areas: AXILLAE, GROIN,
 under breasts, buttocks
 -> recurrent painful NODULES, ABSCESSES, SINUS TRACTS, double-headed comedones,
    rope-like SCARS
 -> risks: SMOKING, OBESITY, female, family history; linked to Crohn
 -> treat: stop smoking, weight loss, topical clindamycin,
    oral tetracyclines (12 weeks), clindamycin + rifampicin,
    ADALIMUMAB for moderate-severe, surgery for sinuses
```

> Key point: recurrent painful nodules, sinuses and scars in the armpits and groin with sterile cultures = hidradenitis suppurativa.', '{"0": "MRSA boils grow S. aureus and do not form chronic sinus tracts in flexures.\n\n**Would be correct if** swabs grew MRSA from recurrent boils with no sinus tracts.", "2": "Metastatic Crohn of the skin is rare and usually with gut disease.\n\n**Would be correct if** she had diarrhoea, weight loss and perianal fistulae with granulomas on biopsy.", "3": "Scrofula is cervical lymph node TB with draining sinuses in the neck.\n\n**Would be correct if** she had painless cold swellings in the neck draining caseous pus.", "4": "Acanthosis nigricans is velvety pigmentation without nodules or abscesses.\n\n**Would be correct if** she had dark velvety neck skin with no abscesses."}'),
  ('MED-0435', 'Medicine', 'Dermatology', 'Actinic keratosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old retired farmer has several rough, scaly, pink patches on his bald scalp and backs of his hands, easier to feel than to see. They are not indurated, ulcerated or tender. What is an appropriate treatment?', '["Topical 5-fluorouracil or cryotherapy, with sun protection", "Wide local excision with 2 cm margins of each lesion", "Radiotherapy", "Oral terbinafine", "Potent topical steroid"]', 0, 0, '## Actinic (solar) keratosis

```flow
Chronic sun exposure -> dysplastic keratinocytes (pre-malignant)
 -> rough, scaly, sandpaper patches on scalp, face, ears, hands
 -> small risk of SQUAMOUS CELL CARCINOMA (per lesion)
 -> RED FLAGS for SCC: induration, tenderness, rapid growth, ulceration
    -> biopsy/excision
 -> treat: sun protection, CRYOTHERAPY (few lesions),
    field therapy: 5-FLUOROURACIL, imiquimod, diclofenac gel,
    photodynamic therapy
```

> Key point: actinic keratoses are pre-malignant and treated with cryotherapy or topical 5-fluorouracil; thick or tender lesions need biopsy for SCC.', '{"1": "Wide excision is for invasive melanoma or SCC, not flat keratoses.\n\n**Would be correct if** one lesion had become an indurated, tender, growing nodule confirmed as SCC (with smaller margins for SCC).", "2": "Radiotherapy is for skin cancers in patients unfit for surgery.\n\n**Would be correct if** he had a large BCC near the eye and was unfit for surgery.", "3": "Terbinafine treats dermatophyte infection.\n\n**Would be correct if** scrapings showed fungal hyphae.", "4": "Steroids do not remove dysplastic cells.\n\n**Would be correct if** he had itchy coin-shaped discoid eczema on the backs of his hands."}'),
  ('MED-0436', 'Medicine', 'Dermatology', 'Hereditary angioedema', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old woman has recurrent episodes of non-itchy swelling of the lips, hands and bowel wall (colicky abdominal pain) lasting 2 to 3 days, without urticaria. Antihistamines and adrenaline have not helped. Her father has similar episodes. C4 is low during and between attacks. What is the diagnosis?', '["Chronic spontaneous urticaria", "ACE inhibitor angioedema", "Anaphylaxis to food", "Hereditary angioedema from C1 esterase inhibitor deficiency", "Idiopathic histaminergic angioedema"]', 3, 3, '## Angioedema: histamine or bradykinin?

| | HISTAMINE (allergic) | BRADYKININ |
|---|---|---|
| Urticaria | YES | NO |
| Itch | Yes | No |
| Onset | Minutes | Hours, lasts 2 to 5 days |
| Response | Antihistamine, steroid, ADRENALINE | NO response |
| Causes | Allergy, idiopathic | HEREDITARY (C1-INH), ACE inhibitors, acquired (lymphoma) |

```flow
HAE: autosomal dominant, low C1-INH level or function
 -> LOW C4 (also between attacks) = screening test
 -> triggers: trauma, dental work, oestrogen (COCP), stress
 -> acute: C1-INH concentrate, ICATIBANT (bradykinin B2 blocker)
 -> prophylaxis before procedures; lanadelumab long-term
```

> Key point: recurrent swelling without urticaria, unresponsive to adrenaline, with low C4 and family history = hereditary angioedema.', '{"0": "Chronic urticaria has itchy wheals and responds to antihistamines.\n\n**Would be correct if** she had daily itchy wheals for over 6 weeks responding to cetirizine.", "1": "She is not taking an ACE inhibitor, and C4 is normal in ACE inhibitor angioedema.\n\n**Would be correct if** a hypertensive man on ramipril had tongue swelling without urticaria.", "2": "Anaphylaxis is rapid, with urticaria or wheeze, and responds to adrenaline.\n\n**Would be correct if** she had wheeze, hives and hypotension minutes after eating peanuts.", "4": "Histaminergic angioedema responds to antihistamines and has normal C4.\n\n**Would be correct if** her swelling settled with high-dose antihistamines and complement was normal."}'),
  ('MED-0437', 'Medicine', 'Dermatology', 'Porphyria cutanea tarda', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man with chronic hepatitis C who drinks alcohol has fragile skin, blisters and erosions on the backs of his hands after minor knocks, healing with scars and milia. He also has increased facial hair. Urine is reddish-brown and fluoresces under Wood''s lamp. What is the diagnosis and first-line treatment?', '["Bullous pemphigoid; potent topical steroid", "Acute intermittent porphyria; IV haem arginate", "Porphyria cutanea tarda; venesection (or low-dose hydroxychloroquine) and stop alcohol", "Epidermolysis bullosa acquisita; plasma exchange", "Phototoxic drug reaction; stop doxycycline"]', 2, 2, '## Porphyria cutanea tarda (PCT)

```flow
UROPORPHYRINOGEN DECARBOXYLASE deficiency (commonest porphyria)
 -> triggers: ALCOHOL, HEPATITIS C, IRON OVERLOAD (HFE), oestrogens, HIV
 -> photosensitive skin FRAGILITY, BLISTERS on backs of hands, scars, MILIA,
    HYPERTRICHOSIS
 -> NO acute neurovisceral attacks
 -> urine uroporphyrins (pink fluorescence)
 -> treat: stop triggers, VENESECTION (remove iron),
    low-dose hydroxychloroquine, treat hepatitis C
```

Acute intermittent porphyria: abdominal pain, neuropathy, psychiatric features, NO skin signs.

> Key point: blistering fragile skin on sun-exposed hands with hepatitis C or alcohol = porphyria cutanea tarda; treat with venesection and remove triggers.', '{"0": "Pemphigoid causes tense itchy blisters on the trunk and limbs in the elderly, not fragility with milia.\n\n**Would be correct if** an 80-year-old had tense blisters with linear IgG at the basement membrane.", "1": "AIP causes acute attacks of pain and neuropathy, without skin lesions.\n\n**Would be correct if** a young woman had abdominal pain, confusion and hyponatraemia after starting the pill.", "3": "EBA is rare, with blisters at trauma sites and type VII collagen antibodies.\n\n**Would be correct if** immunofluorescence showed antibodies to type VII collagen on the dermal side.", "4": "Phototoxic reactions look like sunburn and he is not on doxycycline.\n\n**Would be correct if** he had exaggerated sunburn on exposed skin after starting doxycycline."}'),
  ('MED-0438', 'Medicine', 'Dermatology', 'Pellagra', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old man on isoniazid for TB, who drinks heavily and eats a maize-based diet, has a dark scaly rash on his sun-exposed forearms and a band around his neck, diarrhoea and memory problems. Which vitamin is deficient?', '["Niacin (vitamin B3)", "Thiamine (vitamin B1)", "Vitamin C", "Riboflavin (vitamin B2)", "Pyridoxine (vitamin B6) only"]', 0, 0, '## Pellagra (niacin deficiency)

```flow
Causes: maize diet (bound niacin, low tryptophan), ALCOHOL,
 ISONIAZID (uses B6 needed for niacin synthesis), CARCINOID syndrome
 (tryptophan diverted to serotonin), Hartnup disease
 -> 4 Ds: DERMATITIS (photosensitive, CASAL NECKLACE),
          DIARRHOEA, DEMENTIA, DEATH
 -> treat: nicotinamide + other B vitamins
```

| Vitamin | Deficiency |
|---|---|
| B1 thiamine | Wernicke, beriberi |
| B2 riboflavin | Angular stomatitis, cheilosis |
| B3 niacin | PELLAGRA |
| B6 pyridoxine | Neuropathy, sideroblastic anaemia |
| C | Scurvy (gum bleeding, perifollicular haemorrhage) |

> Key point: photosensitive dermatitis with a Casal necklace, diarrhoea and dementia = pellagra from niacin deficiency.', '{"1": "Thiamine deficiency causes Wernicke encephalopathy and beriberi, not photosensitive dermatitis.\n\n**Would be correct if** he had ophthalmoplegia, ataxia and confusion.", "2": "Vitamin C deficiency causes scurvy with bleeding gums and corkscrew hairs.\n\n**Would be correct if** he had swollen bleeding gums and perifollicular haemorrhages.", "3": "Riboflavin deficiency causes angular stomatitis and a sore red tongue.\n\n**Would be correct if** he had cracks at the corners of the mouth with no photosensitive rash.", "4": "Isoniazid does cause B6 deficiency (neuropathy), but this rash pattern is pellagra from secondary niacin lack.\n\n**Would be correct if** he had burning feet and numbness on isoniazid without rash or diarrhoea."}'),
  ('MED-0439', 'Medicine', 'Dermatology', 'Neurofibromatosis type 1', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 12-year-old boy has seven cafe-au-lait macules over 5 mm, freckling in both armpits and several soft skin nodules. Slit lamp examination shows Lisch nodules. His mother has similar skin findings. Which complication needs regular monitoring in childhood?', '["Bilateral vestibular schwannomas", "Cardiac rhabdomyoma", "Renal angiomyolipoma", "Optic pathway glioma (vision checks) and hypertension", "Retinal haemangioblastoma"]', 3, 3, '## Neurocutaneous syndromes

| | NF1 | NF2 | Tuberous sclerosis | Von Hippel-Lindau |
|---|---|---|---|---|
| Chromosome | 17 (neurofibromin) | 22 (merlin) | TSC1 9 / TSC2 16 | 3 |
| Skin | CAFE-AU-LAIT, axillary freckling, neurofibromas | Few | Ash-leaf, shagreen, angiofibromas | - |
| Key tumours | OPTIC GLIOMA, plexiform neurofibroma, MPNST, phaeochromocytoma | BILATERAL VESTIBULAR schwannomas, meningiomas | Cardiac RHABDOMYOMA, renal ANGIOMYOLIPOMA, SEGA | Haemangioblastoma, RCC, phaeo |
| Eye | LISCH nodules | Cataracts | Retinal hamartoma | Retinal haemangioblastoma |

NF1 also: scoliosis, learning difficulty, HYPERTENSION (renal artery stenosis, phaeochromocytoma).

> Key point: NF1 children need yearly eye checks for optic pathway glioma and BP monitoring.', '{"0": "Bilateral vestibular schwannomas define NF2.\n\n**Would be correct if** a young adult had bilateral hearing loss with few cafe-au-lait spots and juvenile cataract.", "1": "Cardiac rhabdomyomas occur in tuberous sclerosis.\n\n**Would be correct if** a baby had ash-leaf macules, infantile spasms and a heart tumour on antenatal scan.", "2": "Angiomyolipomas are typical of tuberous sclerosis.\n\n**Would be correct if** an adult had facial angiofibromas and fat-containing renal masses.", "4": "Retinal haemangioblastoma occurs in von Hippel-Lindau disease.\n\n**Would be correct if** he had cerebellar haemangioblastoma and renal cysts with a VHL mutation."}'),
  ('MED-0440', 'Medicine', 'Dermatology', 'Necrobiosis lipoidica', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old woman with type 1 diabetes has shiny, yellow-brown, waxy plaques with visible blood vessels and a violet edge on both shins. One has ulcerated after a knock. What is the diagnosis?', '["Pretibial myxoedema", "Erythema nodosum", "Diabetic dermopathy only", "Venous eczema", "Necrobiosis lipoidica"]', 0, 4, '## Shin lesions

| Condition | Appearance | Association |
|---|---|---|
| NECROBIOSIS LIPOIDICA | Shiny, YELLOW, atrophic plaques, TELANGIECTASIA, violaceous edge, may ulcerate | DIABETES (often type 1) |
| Pretibial myxoedema | Raised, orange-peel, non-pitting plaques | GRAVES disease |
| Erythema nodosum | Tender red NODULES, bruise-like | Strep, sarcoid, TB, IBD, pregnancy, drugs |
| Diabetic dermopathy | Small brown atrophic scars | Diabetes |
| Venous eczema | Gaiter area scaling, pigmentation | Varicose veins |

Necrobiosis treatment: potent topical or intralesional steroid at the active edge, protect from trauma; glucose control does not clearly change it.

> Key point: yellow, waxy, telangiectatic shin plaques in a diabetic = necrobiosis lipoidica.', '{"0": "Pretibial myxoedema is raised orange-peel thickening in Graves disease.\n\n**Would be correct if** she had Graves eye disease with raised non-pitting shin plaques.", "1": "Erythema nodosum causes tender red nodules, not waxy atrophic plaques.\n\n**Would be correct if** she had painful red shin nodules after a sore throat or with sarcoidosis.", "2": "Diabetic dermopathy causes small brown scars, not large yellow plaques that ulcerate.\n\n**Would be correct if** she had small round brown atrophic shin spots.", "3": "Venous eczema is scaly and itchy around the ankles with varicose veins.\n\n**Would be correct if** she had varicose veins with itchy scaling around the medial ankle."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0421' AND 'MED-0440';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 440) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 440);
