-- PGET Paper II and FCPS Part 1: Medicine, Dermatology, 20 questions (MED-0181 to MED-0200).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0181', 'Medicine', 'Dermatology', 'Malignant melanoma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old fair-skinned woman has a mole on her calf that has grown over 4 months. It is 9 mm, asymmetrical, with irregular borders and several shades of brown and black, and it itches. What is the correct next step?', '["Shave biopsy of the surface", "Cryotherapy", "Reassure and review in 1 year", "Topical imiquimod", "Urgent referral for complete excision biopsy with a 2 mm margin"]', 0, 4, '## Suspicious pigmented lesion

| ABCDE | Weighted 7-point checklist |
|---|---|
| Asymmetry | MAJOR: change in size, irregular shape, irregular colour |
| Border irregular | Minor: diameter 7 mm+, inflammation, oozing, change in sensation (itch) |
| Colour variation | |
| Diameter over 6 mm | |
| Evolving | |

```flow
Suspected melanoma -> URGENT dermatology referral (2-week pathway)
   -> EXCISION BIOPSY: whole lesion with 2 mm margin (full thickness)
      (NOT shave or punch of part: Breslow thickness must be measured)
   -> BRESLOW THICKNESS (most important prognostic factor)
      guides wide local excision margins (1 cm for under 1 mm;
      2 cm for over 2 mm) and sentinel node biopsy
   -> advanced: BRAF inhibitors + MEK inhibitors, immunotherapy
      (pembrolizumab, nivolumab, ipilimumab)
```

> Key point: a suspicious mole needs urgent complete excision biopsy with a 2 mm margin so Breslow thickness can be measured.', '{"0": "A shave biopsy can cut through the tumour and prevent accurate Breslow thickness.\n\n**Would be correct if** the lesion were a benign-looking raised seborrhoeic keratosis or intradermal naevus removed for cosmesis.", "1": "Destroying the lesion leaves no tissue for diagnosis or staging.\n\n**Would be correct if** this were an actinic keratosis or viral wart.", "2": "Delay risks progression of a possibly invasive melanoma.\n\n**Would be correct if** the mole were small, symmetrical, uniform and unchanged.", "3": "Imiquimod is for superficial BCC, actinic keratoses and lentigo maligna in selected cases, not invasive melanoma.\n\n**Would be correct if** this were a superficial basal cell carcinoma on the trunk."}'),
  ('MED-0182', 'Medicine', 'Dermatology', 'Basal cell carcinoma', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old farmer has a slowly growing, pearly, rolled-edge nodule with telangiectasia and a central ulcer near his nasolabial fold for 18 months. It has never spread elsewhere. What is the best treatment?', '["Chemotherapy", "Observation, since BCC never needs treatment", "Surgical excision (Mohs micrographic surgery for this high-risk facial site)", "Oral antibiotics", "Cryotherapy for a nodular facial lesion"]', 2, 2, '## Skin cancers

| | BCC | SCC | Melanoma |
|---|---|---|---|
| Look | PEARLY, rolled edge, telangiectasia, central ulcer (rodent ulcer) | Keratotic, ulcerated, crusted, grows over weeks | Pigmented, ABCDE |
| Spread | Local invasion; METASTASIS VERY RARE | Can metastasise (lips, ears, immunosuppressed) | High metastatic risk |
| Precursor | None | ACTINIC keratosis, Bowen | Naevi |

```flow
BCC
   => SURGICAL EXCISION with 4 mm margin
   => MOHS surgery: high-risk FACE sites (nose, eyes, lips),
      recurrent, ill-defined (tissue-sparing, highest cure)
   => superficial BCC: imiquimod, 5-FU, PDT, curettage
   => advanced: vismodegib (Hedgehog inhibitor)
```

> Key point: basal cell carcinoma is locally invasive but rarely metastasises; treat by excision, with Mohs surgery for high-risk facial sites.', '{"0": "BCC is treated locally; chemotherapy is not used.\n\n**Would be correct if** this were a locally advanced or metastatic BCC not suitable for surgery (vismodegib).", "1": "Untreated BCC slowly destroys local tissue, including around the eye and nose.\n\n**Would be correct if** a very frail elderly patient had a small, asymptomatic superficial BCC on the trunk and chose watchful waiting.", "3": "This is a tumour, not an infection.\n\n**Would be correct if** the lesion were impetigo with honey-coloured crusts.", "4": "Cryotherapy is for small superficial low-risk lesions, not nodular facial BCC near the nose.\n\n**Would be correct if** it were a small superficial BCC on the trunk."}'),
  ('MED-0183', 'Medicine', 'Dermatology', 'Psoriasis topical treatment', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man has well-demarcated red plaques with silvery scale on his elbows, knees and lower back covering about 4% of his body surface. He has nail pitting. What is the first-line topical treatment?', '["Oral methotrexate", "A potent topical corticosteroid plus a vitamin D analogue (e.g. calcipotriol)", "Oral prednisolone", "Topical antifungal", "Oral isotretinoin"]', 1, 1, '## Plaque psoriasis: step-up

```flow
Mild to moderate (limited BSA)
   => TOPICAL: potent CORTICOSTEROID once daily + VITAMIN D ANALOGUE
      (calcipotriol) once daily (or combined product) for up to 4 weeks
      -> then vitamin D alone twice daily
      -> then coal tar / dithranol
   => scalp: potent steroid shampoo/lotion
   => face, flexures: mild steroid or calcineurin inhibitor (tacrolimus)
Moderate to severe (PASI over 10, BSA over 10%, special sites)
   => PHOTOTHERAPY (narrowband UVB)
   => SYSTEMIC: METHOTREXATE, ciclosporin, acitretin
   => BIOLOGICS: anti-TNF, anti-IL-17, anti-IL-23
```

| Triggers | |
|---|---|
| Drugs | LITHIUM, BETA-BLOCKERS, antimalarials, NSAIDs |
| Steroid WITHDRAWAL | Pustular flare |
| Strep throat | GUTTATE psoriasis (children) |

> Key point: limited plaque psoriasis is treated with a potent topical steroid plus a vitamin D analogue.', '{"0": "Systemic therapy is for moderate to severe or extensive disease after topical treatment fails.\n\n**Would be correct if** he had extensive disease (BSA over 10%) with psoriatic arthritis.", "2": "Systemic steroids can trigger severe pustular psoriasis on withdrawal.\n\n**Would be correct if** this were a different condition such as severe contact dermatitis.", "3": "Psoriasis is not a fungal infection.\n\n**Would be correct if** he had tinea corporis with an annular scaly plaque and positive skin scrapings.", "4": "Isotretinoin treats acne; the retinoid used for psoriasis is acitretin.\n\n**Would be correct if** he had severe nodulocystic acne."}'),
  ('MED-0184', 'Medicine', 'Dermatology', 'Atopic eczema', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 3-year-old child has itchy, dry, red patches in the elbow and knee creases that flare in winter. There is no weeping, crusting or vesicles. What is the mainstay of management?', '["Oral antibiotics for 2 weeks", "Liberal regular emollients, with a mild topical corticosteroid for flares", "Oral prednisolone", "Potent topical steroid to the face daily for months", "Strict elimination of milk, eggs and wheat without testing"]', 1, 1, '## Atopic eczema

```flow
Itchy, dry skin; FLEXURES in children (face in infants);
   atopic family history (asthma, hay fever); filaggrin mutations
   => EMOLLIENTS: large amounts, often, continue even when clear;
      soap substitutes
   => FLARES: topical steroid by severity and site
      mild (hydrocortisone 1%) -> moderate (clobetasone) ->
      potent (betamethasone) for short periods; face: mild only
   => calcineurin inhibitors (tacrolimus) for face/eyelids
   => severe: phototherapy, ciclosporin, methotrexate, dupilumab
COMPLICATIONS:
   bacterial infection (S. aureus): weeping, crusts -> flucloxacillin
   ECZEMA HERPETICUM (HSV): painful punched-out erosions, fever
      -> URGENT ACICLOVIR
```

> Key point: emollients used liberally are the basis of eczema care, with topical steroids matched to severity for flares.', '{"0": "There are no signs of infection; antibiotics are not needed.\n\n**Would be correct if** the eczema were weeping with golden crusts from secondary S. aureus infection.", "2": "Systemic steroids cause rebound flares and are rarely used.\n\n**Would be correct if** used very briefly in a severe adult flare under specialist care, which is uncommon.", "3": "Potent steroids on the face cause skin atrophy, telangiectasia and perioral dermatitis.\n\n**Would be correct if** a potent steroid were used for a SHORT period on a thick lichenified plaque on the limbs.", "4": "Unnecessary diets risk malnutrition; food allergy should be tested before exclusions.\n\n**Would be correct if** a specific food caused immediate reactions (urticaria, vomiting) with positive specific IgE."}'),
  ('MED-0185', 'Medicine', 'Dermatology', 'Isotretinoin for acne', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 19-year-old woman has severe nodulocystic acne with scarring that has not responded to 3 months of oral doxycycline with a topical retinoid and benzoyl peroxide. Isotretinoin is planned. What is the most important precaution?', '["Pregnancy prevention programme: effective contraception and negative pregnancy tests before, during and after treatment", "Take it with doxycycline to increase efficacy", "Check vitamin A levels and give vitamin A supplements", "No monitoring is needed", "Stop all topical emollients and lip balms"]', 0, 0, '## Acne ladder

```flow
Mild (comedones): TOPICAL RETINOID (adapalene) +/- BENZOYL PEROXIDE
Moderate (papules/pustules): + topical clindamycin
   or ORAL TETRACYCLINE (doxycycline, lymecycline) up to 3 months
   + topical retinoid/BPO (avoid antibiotic monotherapy: resistance)
   women: combined pill (co-cyprindiol) as alternative
Severe (nodules, cysts, SCARRING) or failed treatment:
   => ORAL ISOTRETINOIN (specialist)
```

| Isotretinoin | |
|---|---|
| TERATOGENIC | Pregnancy Prevention Programme; contraception from 1 month before to 1 month after |
| Mucocutaneous dryness | Emollients, lip balm |
| Lipids, LFTs | Check before and during |
| Mood changes | Ask about depression and suicidal thoughts |
| Avoid | Tetracyclines (benign intracranial hypertension), vitamin A |

> Key point: isotretinoin is highly teratogenic and requires a pregnancy prevention programme; it must not be combined with tetracyclines.', '{"1": "Tetracyclines with isotretinoin raise the risk of benign intracranial hypertension.\n\n**Would be correct if** she had moderate inflammatory acne treated with doxycycline plus a topical retinoid (without isotretinoin).", "2": "Isotretinoin is a vitamin A derivative; extra vitamin A causes toxicity.\n\n**Would be correct if** a child had measles, where vitamin A reduces complications.", "3": "Lipids, liver tests, mood and pregnancy all need monitoring.\n\n**Would be correct if** she were using only a topical retinoid for mild comedonal acne.", "4": "Emollients and lip balm are needed because isotretinoin causes severe dryness.\n\n**Would be correct if** the question were about acne-prone skin where heavy oily cosmetics block pores, without isotretinoin."}'),
  ('MED-0186', 'Medicine', 'Dermatology', 'Eczema herpeticum', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 5-year-old with atopic eczema develops a rapidly spreading, painful rash on the face and neck over 2 days, with clusters of monomorphic punched-out erosions and some vesicles. She has a fever and is miserable. What is the most appropriate treatment?', '["Increase the topical steroid potency", "Oral flucloxacillin alone", "Urgent aciclovir (IV if unwell or near the eyes) and same-day specialist review", "Emollients alone", "Topical fusidic acid"]', 2, 2, '## Eczema herpeticum (Kaposi varicelliform eruption)

```flow
HSV-1 infection spreading over eczematous skin
   -> clusters of MONOMORPHIC PUNCHED-OUT EROSIONS, vesicles,
      painful, FEVER, malaise; may follow a cold sore contact
   -> dangerous: viraemia, keratitis (eyes), encephalitis
   => SYSTEMIC ACICLOVIR urgently (IV if unwell/extensive/periocular)
   => same-day dermatology; OPHTHALMOLOGY if near the eye
   => treat secondary bacterial infection if present
   => avoid potent steroids on affected areas until controlled
```

> Key point: punched-out erosions with fever on eczematous skin is eczema herpeticum, a dermatological emergency treated with urgent aciclovir.', '{"0": "Stronger steroids can worsen viral spread.\n\n**Would be correct if** this were an ordinary eczema flare without infection on the limbs.", "1": "Flucloxacillin treats S. aureus, which may coexist, but does not treat HSV.\n\n**Would be correct if** this were bacterially infected eczema with golden crusts and no punched-out erosions.", "3": "Emollients alone leave a spreading viral infection untreated.\n\n**Would be correct if** her eczema were quiet and needed only maintenance care.", "4": "Topical antibiotics do nothing for HSV.\n\n**Would be correct if** she had a small localised patch of impetigo."}'),
  ('MED-0187', 'Medicine', 'Dermatology', 'Chronic urticaria', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old woman has had itchy wheals on different parts of her body almost daily for 3 months. Each wheal lasts under 24 hours and leaves no mark. There is no angioedema of the tongue or throat, no fever, and no clear trigger. What is the first-line treatment?', '["A non-sedating second-generation H1 antihistamine daily (e.g. cetirizine), increased up to four times the dose if needed", "Oral prednisolone for 3 months", "Adrenaline auto-injector as the main treatment", "Extensive allergy testing for all foods", "Topical steroid cream"]', 0, 0, '## Urticaria

```flow
Wheals (lasting under 24 h, no bruising) +/- angioedema
   ACUTE under 6 weeks: infection, drugs, food (IgE)
   CHRONIC over 6 weeks: usually SPONTANEOUS (autoimmune),
      or inducible (cold, pressure, dermographism, cholinergic)
   => non-sedating H1 antihistamine DAILY (cetirizine, fexofenadine,
      loratadine)
   => up to 4x licensed dose
   => add OMALIZUMAB (anti-IgE) if refractory -> ciclosporin
   => short steroid course only for severe flares
   => avoid NSAIDs, aspirin, codeine (can worsen)
Wheals lasting over 24 h, painful, bruising -> URTICARIAL VASCULITIS (biopsy)
Angioedema WITHOUT wheals -> ACE inhibitor or C1 esterase inhibitor deficiency
```

> Key point: chronic spontaneous urticaria is treated with daily non-sedating antihistamines, up-dosed to four times, then omalizumab.', '{"1": "Long-term steroids have serious side-effects and cause rebound.\n\n**Would be correct if** a severe acute flare needed a short 3 to 5 day course.", "2": "There is no anaphylaxis.\n\n**Would be correct if** she had had anaphylaxis with throat swelling and hypotension from a known allergen.", "3": "Chronic spontaneous urticaria is rarely caused by food allergy; testing gives false positives.\n\n**Would be correct if** wheals appeared within minutes of eating a specific food each time.", "4": "Topical steroids do not help widespread urticaria.\n\n**Would be correct if** she had a localised patch of eczema or contact dermatitis."}'),
  ('MED-0188', 'Medicine', 'Dermatology', 'Stevens-Johnson syndrome / TEN', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man started carbamazepine 2 weeks ago. He now has fever, sore eyes, painful mouth ulcers, and dusky red target-like macules on his trunk with blistering and skin detachment over 20% of his body. Nikolsky sign is positive. What is the most important first step?', '["Continue carbamazepine and add an antihistamine", "Topical steroid cream to the blisters", "Switch to phenytoin and discharge", "Stop carbamazepine immediately and transfer to a burns/ICU unit for supportive care", "Oral amoxicillin"]', 3, 3, '## Severe cutaneous adverse reactions

| | SJS | SJS/TEN overlap | TEN |
|---|---|---|---|
| Detachment | Under 10% | 10 to 30% | Over 30% |

```flow
Drug 4 days to 8 weeks before (ALLOPURINOL, CARBAMAZEPINE, lamotrigine,
   phenytoin, sulfonamides/co-trimoxazole, nevirapine, NSAIDs)
   -> fever, flu-like prodrome -> painful dusky macules, blisters,
      MUCOSAL erosions (2+ sites), Nikolsky positive
   => STOP THE CULPRIT DRUG IMMEDIATELY (biggest effect on survival)
   => BURNS/ICU: fluids, warmth, wound care, nutrition, analgesia,
      eye care (ophthalmology daily), infection surveillance
   => SCORTEN predicts mortality; ciclosporin/IVIG sometimes used
   => never re-challenge; avoid related drugs (cross-reactivity:
      carbamazepine, phenytoin, oxcarbazepine)
   Prevention: HLA-B*15:02 testing before carbamazepine in
   South/South-East Asian ancestry
```

> Key point: in SJS/TEN, stop the culprit drug immediately and manage in a burns or ICU unit; aromatic anticonvulsants cross-react.', '{"0": "Continuing the culprit drug increases death.\n\n**Would be correct if** this were mild acute urticaria from a non-essential trigger, not SJS.", "1": "Topical steroids do not treat SJS/TEN; the priority is stopping the drug and supportive care.\n\n**Would be correct if** he had a localised allergic contact dermatitis.", "2": "Phenytoin cross-reacts with carbamazepine, and he needs intensive care.\n\n**Would be correct if** he needed a new anticonvulsant after recovery, choosing a structurally unrelated drug such as levetiracetam.", "4": "This is not an infection, and penicillins can themselves cause severe drug reactions.\n\n**Would be correct if** he had streptococcal pharyngitis without any rash."}'),
  ('MED-0189', 'Medicine', 'Dermatology', 'Bullous pemphigoid versus pemphigus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 82-year-old woman has itchy, large, TENSE blisters on her thighs and abdomen on an urticarial red base. The mouth is not involved and Nikolsky sign is negative. Biopsy shows a subepidermal split with linear IgG and C3 along the basement membrane. What is the first-line treatment?', '["Immediate IV aciclovir", "Stop all medicines and transfer to a burns unit", "Very potent topical corticosteroid (clobetasol) to the affected areas, or oral doxycycline for milder disease", "Oral antifungal", "No treatment, as it always resolves within days"]', 2, 2, '## Blistering diseases

| | Bullous pemphigoid | Pemphigus vulgaris |
|---|---|---|
| Age | ELDERLY | Middle age |
| Blisters | TENSE, itchy | FLACCID, erosions |
| Mouth | Rare | ALMOST ALWAYS (often first) |
| Nikolsky | Negative | POSITIVE |
| Split | SUBEPIDERMAL | Intraepidermal (suprabasal, acantholysis) |
| Target | BP180, BP230 (hemidesmosomes) | DESMOGLEIN 3 (+/- 1) |
| IF | LINEAR at basement membrane | "Chicken-wire" intercellular |
| Treatment | CLOBETASOL topical, doxycycline, oral steroid | Oral STEROIDS + RITUXIMAB |

Drugs can trigger BP: gliptins (DPP-4 inhibitors), diuretics.

> Key point: bullous pemphigoid (elderly, tense blisters, no mouth involvement, linear IgG) is treated with very potent topical steroids; pemphigus needs systemic steroids and rituximab.', '{"0": "This is autoimmune, not viral.\n\n**Would be correct if** she had disseminated herpes zoster or eczema herpeticum.", "1": "This is not SJS/TEN: there is no mucosal involvement, the skin is not peeling off and Nikolsky is negative.\n\n**Would be correct if** she had painful dusky skin detachment with mucosal erosions after a new drug.", "3": "Not a fungal infection.\n\n**Would be correct if** she had tinea corporis with an annular scaly patch.", "4": "BP is chronic and relapsing, and untreated can be fatal in the elderly through infection.\n\n**Would be correct if** this were a single friction blister."}'),
  ('MED-0190', 'Medicine', 'Dermatology', 'Scabies', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 20-year-old student has an intensely itchy rash for 3 weeks, worse at night. There are burrows in the finger webs and papules on the wrists, axillae and genitals. His roommate is also itchy. What is the correct treatment?', '["Oral antihistamine only", "Topical steroid cream", "Malathion 0.5% aqueous lotion as first choice", "Oral flucloxacillin", "Permethrin 5% cream to the whole body from the neck down, repeated after 7 days, and treat all close contacts at the same time"]', 0, 4, '## Scabies

```flow
Sarcoptes scabiei mite burrows in the stratum corneum
   -> delayed hypersensitivity: ITCH 3 to 6 weeks after first infection
      (1 to 3 days on reinfection), worse at NIGHT
   -> BURROWS: finger webs, wrists, elbows, axillae, genitals,
      nipples; infants: palms, soles, face
   => PERMETHRIN 5% cream: whole body (neck down; include scalp and
      face in infants/elderly), leave 8 to 12 h, REPEAT after 7 days
   => alternative: oral IVERMECTIN (crusted scabies: both)
   => treat ALL HOUSEHOLD/close contacts at the SAME TIME
   => wash bedding/clothes at 50 °C or seal in a bag for 3 days
   => itch may persist up to 4 to 6 weeks after cure
CRUSTED (Norwegian) scabies: immunosuppressed, thousands of mites,
   very contagious -> ivermectin + permethrin, isolation
```

> Key point: scabies is treated with permethrin from the neck down, repeated after a week, with all close contacts treated at the same time.', '{"0": "Antihistamines help itch but do not kill mites.\n\n**Would be correct if** added for itch that persists in the weeks after successful treatment.", "1": "Steroids may mask and worsen scabies (scabies incognito).\n\n**Would be correct if** he had atopic eczema without burrows.", "2": "Malathion works but is second-line, as permethrin is more effective and better tolerated.\n\n**Would be correct if** he were allergic to permethrin (or chrysanthemums); malathion is then used the same way, repeated after 7 days, with contacts treated.", "3": "Antibiotics treat secondary bacterial infection, not the mites.\n\n**Would be correct if** the scabies lesions became impetiginised with pustules and crusts, given alongside permethrin."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0191', 'Medicine', 'Dermatology', 'Tinea capitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 7-year-old boy has a round scaly patch of hair loss on his scalp with broken hairs, and a tender occipital lymph node. Wood''s lamp shows no fluorescence. Scrapings grow Trichophyton tonsurans. What is the correct treatment?', '["Oral terbinafine (or griseofulvin), with an antifungal shampoo to reduce spread", "Topical clotrimazole cream alone", "Topical corticosteroid", "Oral flucloxacillin", "Minoxidil lotion"]', 0, 0, '## Dermatophyte (tinea) infections

| Site | Treatment |
|---|---|
| Body, groin, feet (limited) | TOPICAL azole or terbinafine |
| SCALP (capitis) | ORAL: TERBINAFINE (Trichophyton) or GRISEOFULVIN (Microsporum) + ketoconazole/selenium shampoo |
| Nails (onychomycosis) | Oral terbinafine 6 weeks (fingers) to 12 weeks (toes); confirm first |

```flow
Tinea capitis: children; scaly alopecia, black dots (broken hairs),
   KERION (boggy inflamed mass: inflammatory reaction, not abscess)
   Wood''s lamp: Microsporum fluoresces GREEN; Trichophyton (commonest
   now) does NOT
   -> scrapings/hair plucks for microscopy and culture
   => ORAL antifungal (topicals do not reach the hair follicle)
   => kerion: do NOT incise; oral antifungal
   => screen family members; shampoo for contacts
```

> Key point: tinea capitis needs oral antifungal treatment (terbinafine for Trichophyton), because topical agents do not penetrate the hair follicle.', '{"1": "Topical creams cannot reach fungi within the hair shaft and follicle.\n\n**Would be correct if** this were limited tinea corporis on the trunk or tinea pedis.", "2": "Steroids worsen fungal infection (tinea incognito).\n\n**Would be correct if** this were seborrhoeic dermatitis or psoriasis of the scalp.", "3": "This is fungal; a kerion may look like an abscess but is not bacterial.\n\n**Would be correct if** he had a true bacterial scalp abscess or folliculitis with pus and S. aureus.", "4": "Minoxidil treats androgenetic alopecia, not infection.\n\n**Would be correct if** an adult had male-pattern hair loss."}'),
  ('MED-0192', 'Medicine', 'Dermatology', 'Erythema nodosum', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old woman has tender, red, raised nodules on both shins for 2 weeks, with ankle arthralgia and fever. She has no rash elsewhere. Which investigation is most likely to reveal the cause?', '["Skin scraping for fungi", "Patch testing", "Nerve conduction studies", "Echocardiogram", "Chest X-ray (sarcoidosis, TB) along with throat swab/ASO titre"]', 0, 4, '## Erythema nodosum

```flow
Septal PANNICULITIS: tender red nodules on SHINS, heal like bruises
   without ulceration or scarring (over 6 to 8 weeks)
   CAUSES:
      Infection: STREPTOCOCCUS (commonest), TB, EBV, Yersinia,
                 Mycoplasma, leprosy
      SARCOIDOSIS (Lofgren: EN + bilateral hilar lymphadenopathy
                 + fever + arthritis: good prognosis)
      IBD (Crohn, UC)
      Drugs: oral contraceptive, sulfonamides, penicillins
      Pregnancy; Behcet
      Idiopathic (about 40%)
   -> CHEST X-RAY, ASO/throat swab, FBC, CRP, IGRA if TB risk
   => treat cause; rest, elevation, NSAIDs
```

> Key point: erythema nodosum is a reaction to an underlying cause; a chest X-ray (sarcoidosis, TB) and streptococcal tests are key investigations.', '{"0": "Erythema nodosum is not fungal and has no scale.\n\n**Would be correct if** she had an annular scaly lesion of tinea corporis.", "1": "Patch testing is for allergic contact dermatitis.\n\n**Would be correct if** she had itchy eczema at a site of contact with nickel or cosmetics.", "2": "Nerve studies are not relevant to a panniculitis.\n\n**Would be correct if** she had numb hypopigmented patches with thickened nerves (leprosy, though skin biopsy/slit-skin smear is key).", "3": "Echo is not a first-line test here.\n\n**Would be correct if** she had painful finger-pulp nodules (Osler nodes), splinters and a new murmur suggesting endocarditis."}'),
  ('MED-0193', 'Medicine', 'Dermatology', 'Dermatitis herpetiformis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man has intensely itchy grouped vesicles and excoriated papules on his elbows, knees and buttocks. Skin biopsy of uninvolved skin shows granular IgA deposits in the dermal papillae. What is the associated condition and long-term treatment?', '["Crohn disease; mesalazine", "Type 1 diabetes; insulin", "Coeliac disease; lifelong gluten-free diet (dapsone for rapid itch control)", "Hepatitis C; antivirals", "Lupus; hydroxychloroquine"]', 2, 2, '## Dermatitis herpetiformis

```flow
Cutaneous form of COELIAC DISEASE (gluten sensitivity)
   anti-epidermal (TG3) and anti-tTG antibodies
   -> very itchy grouped VESICLES on EXTENSOR surfaces:
      elbows, knees, buttocks, scalp; usually excoriated
   -> biopsy of PERILESIONAL skin: GRANULAR IgA in dermal papillae
   -> most have villous atrophy on duodenal biopsy (often silent)
   => LIFELONG GLUTEN-FREE DIET (treats skin and gut, lowers lymphoma risk)
   => DAPSONE: rapid relief of itch within days
      (check G6PD first: haemolysis; methaemoglobinaemia)
```

> Key point: dermatitis herpetiformis (itchy extensor vesicles, granular IgA in dermal papillae) is the skin form of coeliac disease, treated with a gluten-free diet and dapsone.', '{"0": "Crohn disease skin associations are erythema nodosum and pyoderma gangrenosum, not DH.\n\n**Would be correct if** he had chronic diarrhoea with terminal ileitis and erythema nodosum.", "1": "Type 1 diabetes is linked to coeliac disease but is not the cause of DH.\n\n**Would be correct if** he had polyuria, weight loss and ketones.", "3": "Hepatitis C is associated with lichen planus, porphyria cutanea tarda and cryoglobulinaemia.\n\n**Would be correct if** he had blisters on sun-exposed hands with fragile skin and dark urine (porphyria cutanea tarda).", "4": "Lupus skin disease is a photosensitive rash, not grouped itchy vesicles with granular IgA.\n\n**Would be correct if** he had a malar rash, arthritis and anti-dsDNA."}'),
  ('MED-0194', 'Medicine', 'Dermatology', 'Impetigo', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 4-year-old girl has honey-coloured crusted lesions around her nose and mouth for 3 days. She is well with no fever. There are only three small lesions. What is the first-line treatment?', '["IV flucloxacillin", "Topical steroid", "Oral aciclovir", "No treatment; she can share towels", "Hydrogen peroxide 1% cream (or topical fusidic acid if unsuitable), with hygiene advice"]', 0, 4, '## Impetigo

```flow
S. aureus (commonest) or Group A Strep; children; contagious
   NON-BULLOUS: golden "honey-coloured" crusts around nose/mouth
   BULLOUS: S. aureus exfoliative toxin -> flaccid blisters
   => LOCALISED, not unwell: HYDROGEN PEROXIDE 1% cream
      (reduces antibiotic resistance); topical fusidic acid or mupirocin
      if unsuitable
   => WIDESPREAD or bullous or unwell: ORAL FLUCLOXACILLIN
      (clarithromycin if penicillin-allergic)
   => school exclusion until lesions crusted/healed or 48 h after
      starting antibiotics; no sharing towels
   Complication: post-streptococcal glomerulonephritis
```

> Key point: localised impetigo in a well child is treated topically (hydrogen peroxide 1%), with oral flucloxacillin for widespread disease.', '{"0": "IV antibiotics are excessive for localised impetigo in a well child.\n\n**Would be correct if** she had extensive bullous impetigo or staphylococcal scalded skin syndrome and was systemically unwell.", "1": "Steroids worsen bacterial infection.\n\n**Would be correct if** this were perioral eczema without infection.", "2": "Aciclovir treats HSV (grouped vesicles), not bacterial impetigo.\n\n**Would be correct if** she had a primary herpetic gingivostomatitis or cold sores.", "3": "Impetigo is contagious; sharing towels spreads it.\n\n**Would be correct if** this were a non-contagious condition such as milia."}'),
  ('MED-0195', 'Medicine', 'Dermatology', 'Leprosy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man from rural Sindh has 3 hypopigmented skin patches on his arm and back with loss of sensation to touch and temperature, and a thickened, palpable ulnar nerve at the elbow. Slit-skin smear is negative. Using the WHO classification, what treatment is recommended?', '["Dapsone alone for 2 years", "Topical steroid cream to the patches", "Oral isoniazid for 6 months", "Multidrug therapy with rifampicin, dapsone and clofazimine for 6 months (paucibacillary)", "No treatment is needed because the smear is negative"]', 3, 3, '## Leprosy (Hansen disease)

```flow
Mycobacterium leprae: grows in COOL areas (skin, peripheral nerves)
   -> ANAESTHETIC hypopigmented/red patches
   -> THICKENED NERVES (ulnar, common peroneal, great auricular)
   -> neuropathy -> injuries, ulcers, deformity (claw hand, foot drop)
   Spectrum: TUBERCULOID (good cell immunity, few lesions) ->
             LEPROMATOUS (poor immunity, many bacilli, leonine facies)
WHO classification:
   PAUCIBACILLARY: 1 to 5 lesions, smear negative
   MULTIBACILLARY: over 5 lesions, nerve involvement or smear positive
   => WHO 2018: SAME 3 drugs for both:
      RIFAMPICIN + DAPSONE + CLOFAZIMINE
      PB: 6 months | MB: 12 months
   => reactions (type 1 reversal, type 2 ENL): PREDNISOLONE,
      thalidomide for ENL
   => nerve care, eye care, footwear; contacts: single-dose rifampicin
```

> Key point: leprosy is treated with multidrug therapy (rifampicin, dapsone, clofazimine): 6 months for paucibacillary and 12 months for multibacillary disease.', '{"0": "Dapsone monotherapy led to widespread resistance and is no longer used.\n\n**Would be correct if** he had dermatitis herpetiformis needing itch control.", "1": "This is an infection; steroids alone do not treat it.\n\n**Would be correct if** he developed a type 1 reversal reaction (painful, swollen patches and nerve pain), when oral prednisolone is given alongside MDT.", "2": "Isoniazid treats tuberculosis, not leprosy.\n\n**Would be correct if** he had latent TB infection.", "4": "Paucibacillary leprosy is often smear-negative; anaesthetic patches with a thickened nerve are diagnostic and need treatment.\n\n**Would be correct if** these were simple pityriasis alba patches with normal sensation in a child."}'),
  ('MED-0196', 'Medicine', 'Dermatology', 'Squamous cell carcinoma of skin', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old kidney transplant recipient on tacrolimus and azathioprine has a rapidly growing, tender, keratotic, crusted nodule on the back of his hand over 6 weeks. He has many rough scaly patches on his scalp and hands. What is the most likely diagnosis?', '["Basal cell carcinoma", "Cutaneous squamous cell carcinoma", "Seborrhoeic keratosis", "Viral wart", "Psoriasis"]', 1, 1, '## Cutaneous SCC

```flow
Risk: SUN (UV), age, fair skin, IMMUNOSUPPRESSION (transplant: 65 to 100x),
   actinic keratoses, Bowen disease (SCC in situ), HPV, chronic
   ulcers/scars (MARJOLIN ulcer), arsenic, radiation
   -> keratotic, crusted, ulcerated, TENDER nodule GROWING over WEEKS
   -> can METASTASISE (lip, ear, over 2 cm, poorly differentiated,
      perineural invasion, immunosuppressed)
   => urgent referral; SURGICAL EXCISION with 4 to 6 mm margin
   => radiotherapy if surgery unsuitable; cemiplimab for advanced
   => transplant patients: sun protection, skin surveillance,
      consider switching to sirolimus; acitretin chemoprevention
Precursor ACTINIC KERATOSES: 5-FU cream, imiquimod, cryotherapy, PDT
```

> Key point: a rapidly growing, tender keratotic nodule in a sun-damaged, immunosuppressed patient is cutaneous SCC; excise urgently.', '{"0": "BCC is slow-growing over months to years, pearly with telangiectasia, and is the commonest skin cancer in the general population, but SCC dominates after transplantation.\n\n**Would be correct if** he had a slowly enlarging pearly nodule with rolled edges near the nose over 2 years.", "2": "Seborrhoeic keratoses are ''stuck-on'', waxy, warty lesions that do not grow rapidly or become tender.\n\n**Would be correct if** he had multiple brown, greasy, stuck-on plaques on his back.", "3": "Warts are common in transplant patients but do not ulcerate and grow quickly over weeks.\n\n**Would be correct if** he had small rough papules with black dots (thrombosed capillaries) on his fingers.", "4": "Psoriasis gives symmetrical plaques, not a single rapidly growing nodule.\n\n**Would be correct if** he had silvery-scaled plaques on extensor surfaces."}'),
  ('MED-0197', 'Medicine', 'Dermatology', 'Rosacea', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman has 2 years of facial flushing triggered by hot drinks and alcohol, persistent redness of the cheeks and nose, telangiectasia and small papules and pustules. There are no comedones. Which is the best treatment for the papules and pustules?', '["Topical ivermectin (or metronidazole/azelaic acid), with oral doxycycline if more severe", "Potent topical corticosteroid", "Benzoyl peroxide and a topical retinoid as for acne vulgaris", "Oral prednisolone", "Topical antifungal"]', 0, 0, '## Rosacea versus acne

| | Rosacea | Acne vulgaris |
|---|---|---|
| Age | 30 to 60 | Teenagers |
| COMEDONES | ABSENT | PRESENT |
| Flushing, telangiectasia | Yes | No |
| Triggers | Heat, alcohol, spicy food, sun | Hormones |

```flow
Rosacea
   => avoid triggers, sun protection, gentle skin care
   => persistent ERYTHEMA: topical BRIMONIDINE (vasoconstrictor)
   => PAPULES/PUSTULES: topical IVERMECTIN, METRONIDAZOLE or AZELAIC ACID
      -> moderate/severe: + oral DOXYCYCLINE (40 mg modified release)
   => TELANGIECTASIA: laser/IPL
   => RHINOPHYMA (men): surgery/laser
   => OCULAR rosacea: lid hygiene, doxycycline; ophthalmology if keratitis
   AVOID topical steroids: they cause and worsen rosacea
```

> Key point: papulopustular rosacea (no comedones) is treated with topical ivermectin, metronidazole or azelaic acid, plus doxycycline if severe; avoid topical steroids.', '{"1": "Topical steroids worsen rosacea and can cause steroid-induced rosacea.\n\n**Would be correct if** she had a short flare of facial seborrhoeic or contact dermatitis needing a mild steroid briefly.", "2": "These irritate rosacea skin and are designed for comedonal acne.\n\n**Would be correct if** a teenager had comedones with papules and pustules (acne vulgaris).", "3": "Systemic steroids do not treat rosacea and can trigger it.\n\n**Would be correct if** she had another steroid-responsive disease such as polymyalgia rheumatica.", "4": "Antifungals are for fungal infection; rosacea is not fungal.\n\n**Would be correct if** she had seborrhoeic dermatitis (Malassezia) with greasy scale in the nasolabial folds."}'),
  ('MED-0198', 'Medicine', 'Dermatology', 'Lichen planus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man has itchy, flat-topped, shiny, purple, polygonal papules on the flexor wrists with fine white lines on their surface. New lesions appear along scratch marks. He has a lacy white pattern on his buccal mucosa. Which test should be checked because of an association?', '["Anti-tTG antibodies", "Hepatitis C serology", "HLA-B27", "Serum urate", "Anti-dsDNA"]', 1, 1, '## Lichen planus: the 6 Ps

| | |
|---|---|
| Purple, Pruritic, Planar (flat-topped), Polygonal Papules and Plaques | |
| WICKHAM STRIAE | Fine white lines on surface |
| KOEBNER phenomenon | Lesions along scratches/trauma (also psoriasis, vitiligo, warts) |
| ORAL | Lacy white reticular buccal lesions; erosive form painful |
| Nails | Ridging, pterygium |
| Scalp | Scarring alopecia (lichen planopilaris) |

```flow
T-cell mediated attack on basal keratinocytes
   Associations: HEPATITIS C, drug-induced lichenoid eruptions
   (thiazides, beta-blockers, antimalarials, gold, ACE inhibitors)
   => POTENT topical steroid; oral: steroid mouthwash/gel
   => extensive: oral steroids, phototherapy, acitretin
   => usually resolves in 1 to 2 years (oral may persist);
      erosive oral LP: small SCC risk (monitor)
```

> Key point: lichen planus (purple, pruritic, polygonal papules with Wickham striae and oral lace pattern) is associated with hepatitis C.', '{"0": "Anti-tTG tests for coeliac disease, linked to dermatitis herpetiformis.\n\n**Would be correct if** he had itchy grouped vesicles on extensor surfaces with granular IgA in the dermal papillae.", "2": "HLA-B27 relates to spondyloarthritis and some uveitis.\n\n**Would be correct if** he had inflammatory back pain and sacroiliitis.", "3": "Urate is for gout.\n\n**Would be correct if** he had acute monoarthritis of the big toe or tophi.", "4": "Anti-dsDNA is for SLE; discoid lupus can look different with scarring and follicular plugging.\n\n**Would be correct if** he had a photosensitive malar rash, arthritis and nephritis."}'),
  ('MED-0199', 'Medicine', 'Dermatology', 'Pityriasis versicolor', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old man returns from a humid summer with multiple small, scaly, hypopigmented macules on his upper back and chest that do not tan. Scraping shows short hyphae and spores (''spaghetti and meatballs''). What is the first-line treatment?', '["Oral flucloxacillin", "Potent topical steroid", "Oral terbinafine", "Ketoconazole 2% shampoo applied to the affected skin", "Phototherapy for vitiligo"]', 3, 3, '## Pityriasis versicolor

```flow
Malassezia (yeast, normal skin flora) overgrowth: heat, humidity,
   sweating, oily skin, immunosuppression
   -> fine-scaled macules on TRUNK: HYPOpigmented (Malassezia makes azelaic
      acid, which inhibits melanocytes) or hyperpigmented/pink
   -> scale appears when skin is stretched ("evoked scale")
   -> Wood''s lamp: yellow-green; KOH: "SPAGHETTI AND MEATBALLS"
   => KETOCONAZOLE 2% SHAMPOO to affected skin for 5 minutes,
      daily for 5 days (or selenium sulfide)
   => extensive/resistant: ORAL ITRACONAZOLE or fluconazole
      (oral TERBINAFINE does NOT work for Malassezia)
   => pigment takes months to return; recurrence common
```

| White patches | Clue |
|---|---|
| Pityriasis versicolor | Fine scale, trunk, young adults |
| Vitiligo | Depigmented (milky), no scale, symmetrical, autoimmune |
| Pityriasis alba | Children, face, eczema |
| Leprosy | Anaesthetic, thickened nerves |

> Key point: pityriasis versicolor (Malassezia) is treated with ketoconazole shampoo; oral terbinafine does not work.', '{"0": "This is a yeast, not a bacterial infection.\n\n**Would be correct if** he had folliculitis or impetigo from S. aureus.", "1": "Steroids worsen fungal infection.\n\n**Would be correct if** he had eczema or psoriasis.", "2": "Oral terbinafine does not reach the skin surface in a way that clears Malassezia.\n\n**Would be correct if** he had dermatophyte onychomycosis or tinea capitis due to Trichophyton.", "4": "Vitiligo has complete depigmentation without scale and fungal elements.\n\n**Would be correct if** he had symmetrical milky-white patches on the hands and face with no scale."}'),
  ('MED-0200', 'Medicine', 'Dermatology', 'ACE inhibitor angioedema', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 60-year-old man who has taken lisinopril for 3 years develops swelling of his lips and tongue over 2 hours. There is no urticaria or itch, and no stridor. He has had no new food or drug. What is the most important action?', '["Continue lisinopril because he has tolerated it for years", "Switch to ramipril", "Give oral cetirizine and discharge, continuing lisinopril", "Stop the ACE inhibitor permanently and monitor the airway; antihistamines and steroids often do not work", "Check serum IgE to food allergens and continue lisinopril"]', 3, 3, '## Angioedema without urticaria

```flow
BRADYKININ-mediated (no histamine, NO URTICARIA, no itch):
   ACE INHIBITORS (block bradykinin breakdown): can occur after
      YEARS of treatment; commoner in Black patients
   HEREDITARY angioedema: C1 esterase inhibitor deficiency
      (low C4 between attacks), family history, abdominal attacks
   => AIRWAY first: senior anaesthetic help if stridor
   => STOP THE ACE INHIBITOR for good (all ACE inhibitors)
   => antihistamines, steroids, adrenaline: often INEFFECTIVE
      (adrenaline still given if anaphylaxis cannot be excluded)
   => severe: icatibant (bradykinin B2 antagonist), C1-INH concentrate,
      FFP
   => ARBs: small cross-risk, use with caution
HISTAMINE-mediated (with urticaria): allergy -> antihistamines, adrenaline
```

> Key point: ACE inhibitor angioedema is bradykinin-mediated, can occur after years of use, responds poorly to antihistamines and steroids, and requires stopping all ACE inhibitors.', '{"0": "ACE inhibitor angioedema can start after years and recurs, sometimes fatally.\n\n**Would be correct if** his lip swelling were from a dental abscess or trauma with no relation to the drug.", "1": "All ACE inhibitors share the same bradykinin effect.\n\n**Would be correct if** he needed to switch drugs because of an unrelated issue like dosing frequency, with no angioedema.", "2": "This is not histamine-driven, so antihistamines are unlikely to help, and continuing the drug risks a recurrence.\n\n**Would be correct if** he had acute allergic urticaria with itchy wheals after a food.", "4": "This is not IgE-mediated food allergy.\n\n**Would be correct if** swelling with urticaria followed a specific food within minutes."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0181' AND 'MED-0200';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 200) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 200);
