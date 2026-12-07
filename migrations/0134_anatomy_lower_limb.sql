-- PGET Paper I and FCPS Part 1: Anatomy, Lower limb, 20 questions (ANA-0021 to ANA-0040).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0021', 'Anatomy', 'Lower limb', 'Common peroneal nerve', 'easy', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 30-year-old man has a below-knee plaster cast for a tibial fracture. The cast presses on the outer side of his leg just below the knee. A week later he trips because his foot drops when he walks, and the skin on the outer leg and the top of his foot is numb. He can still turn the sole of his foot inwards and stand on tiptoe. Which nerve is injured?', '["Tibial nerve in the popliteal fossa", "Sciatic nerve in the buttock", "Deep peroneal nerve in the anterior compartment", "L5 nerve root", "Common peroneal (fibular) nerve at the neck of the fibula"]', 0, 4, 'The **common peroneal (fibular) nerve** winds round the **neck of the fibula**, just under the skin. A tight cast, a fracture of the fibular neck or crossing the legs for long periods can compress it here.

## What it supplies
| Branch | Muscles | Action lost | Skin numb |
|---|---|---|---|
| **Deep peroneal** | Anterior compartment (tibialis anterior, toe extensors) | **Dorsiflexion**: foot drop | First web space |
| **Superficial peroneal** | Lateral compartment (peroneus longus and brevis) | **Eversion** | Lateral leg and most of the dorsum |

Inversion (tibialis posterior) and plantarflexion (calf) are supplied by the **tibial nerve**, so they are spared. The patient walks with a **high-stepping gait** to clear the dropped foot.

## Foot drop: where is the lesion?
```flow
Foot drop
? Is inversion also weak? | No: common peroneal nerve at the fibular neck | Yes: L5 root or sciatic nerve
? Is there back pain, or weak hip abduction? | Yes: L5 root | No: sciatic nerve
```

> Foot drop with **normal inversion** = common peroneal nerve at the fibular neck.', '{"0": "The tibial nerve supplies the calf and the sole. Its injury causes **weak plantarflexion** and a **numb sole**, not foot drop.\n\n**Would be correct if** he could not stand on tiptoe and his **sole** was numb.", "1": "A sciatic nerve injury weakens all muscles below the knee, including **tibialis posterior** (inversion) and the calf, plus the hamstrings.\n\n**Would be correct if** he also had weak knee flexion and could not invert the foot or stand on tiptoe, for example after a **posterior hip dislocation**.", "2": "An isolated deep peroneal lesion causes foot drop but numbs only the **first web space**. Eversion and the skin of the outer leg are spared.\n\n**Would be correct if** the numbness were limited to the **skin between the big and second toes** and eversion were normal.", "3": "An L5 root lesion also weakens **tibialis posterior** (inversion) and gluteus medius (hip abduction), and usually comes with **back pain** radiating down the leg.\n\n**Would be correct if** the foot drop came with weak inversion and back pain after an **L4/L5 disc prolapse**."}'),
  ('ANA-0022', 'Anatomy', 'Lower limb', 'Superior gluteal nerve: Trendelenburg sign', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'After a hip operation through a lateral approach, a 55-year-old woman walks with a waddle. When she stands on her right leg alone, the left side of her pelvis drops. Which nerve is injured?', '["Left superior gluteal nerve", "Right superior gluteal nerve", "Right inferior gluteal nerve", "Right femoral nerve", "Right obturator nerve"]', 1, 1, '**Gluteus medius and minimus** (supplied by the **superior gluteal nerve**, L4 to S1) keep the pelvis level when the opposite foot is off the ground.

## Reading the Trendelenburg test
- Stand on the **right** leg: the **right** gluteus medius must hold the pelvis up on the **left**.
- If the left side **drops**, the **right** abductors (or right superior gluteal nerve, or right hip) have failed.

```flow
Patient stands on one leg
? Does the pelvis drop on the side of the lifted leg? | Yes: weak abductors on the standing side (superior gluteal nerve) | No: normal; the pelvis rises slightly
```

| Nerve | Muscle | Sign |
|---|---|---|
| **Superior gluteal** | Gluteus medius and minimus | **Trendelenburg** sign, waddling gait |
| Inferior gluteal | Gluteus maximus | Hard to climb stairs or rise from a chair |

> The pelvis drops on the **sound** side; the lesion is on the **standing** side.', '{"0": "The left superior gluteal nerve holds the pelvis level when she stands on her **left** leg. Her left pelvis drops while she stands on the **right**, so the right side has failed.\n\n**Would be correct if** her **right** pelvis dropped when she stood on her **left** leg.", "2": "The inferior gluteal nerve supplies gluteus maximus, the main **extensor** of the hip. Its loss makes climbing stairs and rising from a chair hard, but does not cause a Trendelenburg sign.\n\n**Would be correct if** she had difficulty **climbing stairs or standing up from sitting**, with a flat buttock.", "3": "The femoral nerve supplies quadriceps and iliopsoas. Its injury weakens **knee extension** and hip flexion, and the knee buckles.\n\n**Would be correct if** her **knee gave way** and the knee jerk was lost.", "4": "The obturator nerve supplies the **adductors**. Its loss causes weak adduction and a swinging (circumducting) gait, not a pelvic drop.\n\n**Would be correct if** she could not **press her knees together** after pelvic surgery."}'),
  ('ANA-0023', 'Anatomy', 'Lower limb', 'Fracture of the neck of the femur', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 78-year-old woman trips over a rug. Her right leg is shortened and externally rotated, and X-ray shows a displaced intracapsular fracture of the femoral neck. The orthopaedic surgeon recommends replacing the femoral head rather than fixing it. Damage to which artery makes the femoral head likely to die?', '["Artery of the ligament of the head (from the obturator artery)", "Medial circumflex femoral artery", "Lateral circumflex femoral artery", "Superior gluteal artery", "First perforating artery"]', 1, 1, 'The femoral head gets most of its blood from **retinacular arteries**, mainly from the **medial circumflex femoral artery**. They run up along the **neck**, inside the capsule, to reach the head.

A **displaced intracapsular** fracture tears these vessels, so the head is at high risk of **avascular necrosis** and non-union. That is why the head is usually **replaced** (hemiarthroplasty) in older patients.

## Blood supply of the femoral head
| Source | Share in adults |
|---|---|
| **Medial circumflex femoral** (retinacular branches) | **Main supply** |
| Lateral circumflex femoral | Small, mainly the front of the neck |
| Artery of the ligament of the head (obturator) | **Small**; important mainly in children |

## Intracapsular vs extracapsular
| Fracture | Blood supply | Usual treatment |
|---|---|---|
| **Intracapsular, displaced** | **Cut off** | Replace the head |
| Extracapsular (intertrochanteric) | Preserved | Fix with a screw and plate |

> Displaced intracapsular neck fracture = torn retinacular branches of the medial circumflex femoral artery.', '{"0": "The artery of the ligament of the head is small and supplies only a little of the head in adults. It cannot keep the head alive on its own.\n\n**Would be correct if** the question asked about a **young child**, in whom this artery matters more.", "2": "The lateral circumflex femoral artery supplies mainly the front of the neck and the muscles of the thigh. It is a minor source for the head.\n\n**Would be correct if** the question asked which artery gives the **descending branch** used for the anterolateral thigh flap.", "3": "The superior gluteal artery supplies the gluteus medius and minimus. It is not part of the blood supply of the femoral head.\n\n**Would be correct if** the question asked which artery runs with the nerve to the **hip abductors** above piriformis.", "4": "The first perforating artery joins the **cruciate anastomosis** behind the femur. It does not supply the femoral head.\n\n**Would be correct if** the question asked which arteries keep the thigh alive after the **femoral artery is tied off** above the profunda."}'),
  ('ANA-0024', 'Anatomy', 'Lower limb', 'Posterior dislocation of the hip', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 32-year-old driver''s knee strikes the dashboard in a head-on collision. His left leg is shortened, flexed, adducted and turned inwards. He cannot lift his foot, and the outer leg and sole are numb. Which nerve is most likely injured?', '["Femoral nerve", "Sciatic nerve", "Obturator nerve", "Superior gluteal nerve", "Lateral cutaneous nerve of the thigh"]', 1, 1, 'This is a **posterior dislocation of the hip**, the commonest type (about 90%). The force travels along the femur from the knee and drives the head **backwards** out of the acetabulum.

- The leg lies **shortened, flexed, adducted and medially rotated**.
- The femoral head pushes into the **sciatic nerve** behind the hip.

## Hip dislocations
| Type | Leg position | Nerve at risk |
|---|---|---|
| **Posterior** (dashboard injury) | Short, flexed, **adducted, medially rotated** | **Sciatic** |
| Anterior | Abducted, **laterally rotated** | Femoral (rarely) |

## Shortened leg after trauma
| Condition | Rotation |
|---|---|
| Fracture of the femoral neck | **Lateral** (external) |
| Posterior hip dislocation | **Medial** (internal) |

> Dashboard injury, leg turned **in**: posterior dislocation, check the **sciatic nerve**.', '{"0": "The femoral nerve lies **in front** of the hip, in the femoral triangle. A posterior dislocation moves the head away from it.\n\n**Would be correct if** he had an **anterior** dislocation with the leg turned outwards and weak knee extension.", "2": "The obturator nerve runs through the obturator foramen to the adductors. It is not usually injured in a posterior dislocation and does not cause foot drop.\n\n**Would be correct if** he had weak **adduction** of the thigh after a pelvic fracture through the obturator foramen.", "3": "The superior gluteal nerve leaves the pelvis above piriformis to supply the hip abductors. Its loss gives a Trendelenburg gait, not foot drop or a numb sole.\n\n**Would be correct if** he walked with his **pelvis dropping** on the opposite side after recovery.", "4": "The lateral cutaneous nerve of the thigh is purely sensory to the outer thigh. Compression under the inguinal ligament causes **meralgia paraesthetica**.\n\n**Would be correct if** he had burning numbness on the **outer thigh** only, for example from a tight belt or after pregnancy."}'),
  ('ANA-0025', 'Anatomy', 'Lower limb', 'Anterior cruciate ligament', 'easy', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 21-year-old footballer twists his knee while changing direction with his foot planted. He hears a pop and the knee swells within an hour. With the knee bent at 90 degrees, the examiner can pull the tibia forward on the femur much more than on the other side. Which structure is torn?', '["Posterior cruciate ligament", "Medial collateral ligament", "Lateral collateral ligament", "Patellar ligament", "Anterior cruciate ligament"]', 0, 4, 'The **anterior cruciate ligament** runs from the front of the tibial plateau to the inner side of the **lateral femoral condyle**. It stops the **tibia sliding forwards** on the femur.

A positive **anterior drawer test** (or the more sensitive **Lachman test** at 20 to 30 degrees) shows it is torn. Rapid swelling within hours means blood in the joint (**haemarthrosis**), which in a twisting injury usually comes from the ACL.

## Knee ligaments and their tests
| Ligament | Stops | Test |
|---|---|---|
| **Anterior cruciate** | Tibia moving **forwards** | **Anterior drawer**, Lachman |
| Posterior cruciate | Tibia moving **backwards** | Posterior drawer, sag sign |
| Medial collateral | **Valgus** (knee opening on the inner side) | Valgus stress |
| Lateral collateral | **Varus** | Varus stress |

## Swelling after a knee injury
```flow
Knee swells after an injury
? How quickly? | Within hours: haemarthrosis (ACL tear, fracture) | Over a day or more: effusion (meniscus tear)
```

> **A**nterior drawer = **A**CL; **P**osterior drawer = **P**CL.', '{"0": "A torn posterior cruciate ligament lets the tibia slide **backwards**. It usually follows a blow to the front of the tibia with the knee bent (dashboard injury).\n\n**Would be correct if** the tibia **sagged backwards** with the knee bent, or the **posterior** drawer test were positive.", "1": "A torn medial collateral ligament lets the knee open on the **inner side** when pushed into valgus. It does not cause a forward drawer.\n\n**Would be correct if** the knee opened on the inner side when the examiner pushed the leg **outwards**, after a blow to the outer side of the knee.", "2": "A torn lateral collateral ligament lets the knee open on the **outer side** in varus.\n\n**Would be correct if** the knee opened on the **outer** side when the examiner pushed the leg inwards.", "3": "Rupture of the patellar ligament stops **active knee extension**; the patella rides high.\n\n**Would be correct if** he could not **straighten the knee** or do a straight leg raise, with a gap below the patella."}'),
  ('ANA-0026', 'Anatomy', 'Lower limb', 'Femoral hernia', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 70-year-old woman has a painful, tense lump in her right groin and has been vomiting for a day. The lump lies below the inguinal ligament and lateral to the pubic tubercle. At operation, the neck of the sac is tightly gripped at the femoral ring. Which structure forms the medial boundary of the femoral ring and often has to be cut to free the bowel?', '["Lacunar ligament", "Femoral vein", "Inguinal ligament", "Pectineal ligament", "Conjoint tendon"]', 0, 0, 'A **femoral hernia** passes through the **femoral ring** into the femoral canal, the medial part of the femoral sheath. It is commoner in **women** and is the groin hernia **most likely to strangulate**, because the ring is small and its edges are rigid.

## Boundaries of the femoral ring
| Side | Structure |
|---|---|
| Front | Inguinal ligament |
| Back | Pectineal ligament (on the pectineal line) |
| **Medial** | **Lacunar ligament** (sharp, crescent-shaped) |
| Lateral | Femoral vein |

To relieve a strangulated femoral hernia, the surgeon may cut the **lacunar ligament**, taking care of an abnormal obturator artery (**corona mortis**) that may run on it.

## Telling groin hernias apart
| Hernia | Neck relative to the pubic tubercle |
|---|---|
| **Femoral** | **Below and lateral** |
| Inguinal | Above and medial |

> Femoral hernia: below and lateral to the pubic tubercle; the tight medial edge is the lacunar ligament.', '{"1": "The femoral vein forms the **lateral** boundary of the ring. Cutting it would cause serious bleeding.\n\n**Would be correct if** the question asked which structure lies immediately **lateral** to the femoral canal.", "2": "The inguinal ligament forms the **front** of the ring. It is not usually cut, and dividing it risks an inguinal hernia.\n\n**Would be correct if** the question asked which structure forms the **anterior** boundary of the femoral ring.", "3": "The pectineal ligament forms the **back** of the ring, lying on the pubic bone. It is used to anchor the repair, not cut.\n\n**Would be correct if** the question asked which ligament the surgeon **stitches** the inguinal ligament to in a femoral hernia repair.", "4": "The conjoint tendon strengthens the back wall of the **inguinal** canal, behind the superficial ring, above the inguinal ligament.\n\n**Would be correct if** the question asked which structure is weak in a **direct inguinal hernia**."}'),
  ('ANA-0027', 'Anatomy', 'Lower limb', 'Femoral triangle', 'easy', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A doctor in the emergency department needs to put a large cannula into the femoral vein of a shocked patient. She feels the femoral pulse just below the midpoint of the inguinal ligament. Where should she insert the needle?', '["About 1 cm lateral to the femoral pulse", "About 1 cm medial to the femoral pulse", "Directly over the femoral pulse", "At the pubic tubercle", "At the anterior superior iliac spine"]', 1, 1, 'In the femoral triangle, from **lateral to medial**, lie the structures remembered as **NAVY**:

| Order (lateral to medial) | Structure |
|---|---|
| **N** | Femoral **N**erve (outside the femoral sheath) |
| **A** | Femoral **A**rtery |
| **V** | Femoral **V**ein |
| (empty space) | Femoral canal, with lymphatics |
| **Y** | **Y**-fronts (the midline) |

So the **vein lies just medial to the artery**. The needle goes in about 1 cm medial to the pulse, just below the inguinal ligament.

## Landmarks
- **Mid-inguinal point** (halfway between the anterior superior iliac spine and the pubic symphysis): the femoral **artery**.
- **Midpoint of the inguinal ligament** (halfway between the anterior superior iliac spine and the pubic tubercle): the **deep inguinal ring**.

> Nerve, artery, vein, empty, Y-fronts: the vein is **medial** to the pulse.', '{"0": "Lateral to the femoral artery lies the **femoral nerve**, not the vein. A needle there risks hitting the nerve.\n\n**Would be correct if** the doctor wanted to give a **femoral nerve block** for a fractured femur.", "2": "Directly over the pulse is the **femoral artery**.\n\n**Would be correct if** she wanted an **arterial blood gas** sample or arterial access for angiography.", "3": "The pubic tubercle is a bony landmark, medial to the femoral vessels. It is used to tell inguinal from femoral hernias.\n\n**Would be correct if** the question asked where the **superficial inguinal ring** lies (just above and lateral to the pubic tubercle).", "4": "The anterior superior iliac spine marks the lateral end of the inguinal ligament, far lateral to the vessels.\n\n**Would be correct if** the question asked where the **lateral cutaneous nerve of the thigh** leaves the abdomen (just medial to this spine)."}'),
  ('ANA-0028', 'Anatomy', 'Lower limb', 'Great saphenous vein and saphenous nerve', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A child with severe dehydration has a venous cut-down performed just in front of the medial malleolus. Afterwards, the skin along the inner side of the foot is numb. Which nerve was damaged?', '["Sural nerve", "Superficial peroneal nerve", "Medial plantar nerve", "Deep peroneal nerve", "Saphenous nerve"]', 0, 4, 'The **great saphenous vein** lies just **in front of the medial malleolus**, a reliable place for a cut-down. The **saphenous nerve** (the end branch of the **femoral nerve**) runs right beside it and supplies the skin of the medial leg and the **medial side of the foot**.

## Skin nerves around the ankle
| Nerve | Lies with | Supplies |
|---|---|---|
| **Saphenous** (femoral) | **Great saphenous vein**, front of medial malleolus | **Medial leg and foot** |
| Sural (tibial) | Small saphenous vein, behind the lateral malleolus | Lateral foot and little toe |
| Superficial peroneal | Front of the ankle | Most of the dorsum of the foot |
| Deep peroneal | Front of the ankle, deep | First web space only |

> Vein in front of the medial malleolus, nerve beside it: saphenous.', '{"0": "The sural nerve runs with the **small** saphenous vein behind the **lateral** malleolus and supplies the **outer** side of the foot.\n\n**Would be correct if** the cut-down or a **sural nerve biopsy** were behind the lateral malleolus and the **outer** foot were numb.", "1": "The superficial peroneal nerve supplies most of the **dorsum** of the foot. It runs at the front of the ankle, not beside the medial malleolus.\n\n**Would be correct if** the **top of the foot** were numb after an injury to the front of the lower leg.", "2": "The medial plantar nerve supplies the skin of the **medial sole**. It runs behind the medial malleolus in the tarsal tunnel, not in front of it.\n\n**Would be correct if** the **sole** were numb after injury **behind** the medial malleolus (tarsal tunnel).", "3": "The deep peroneal nerve supplies only the skin of the **first web space**.\n\n**Would be correct if** the numbness were confined to the skin **between the big and second toes**."}'),
  ('ANA-0029', 'Anatomy', 'Lower limb', 'Anterior compartment syndrome', 'hard', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 25-year-old man has a closed fracture of the tibial shaft. Twelve hours later he has severe pain in the front of his leg, much worse when the examiner bends his toes downwards. The skin between his big and second toes is numb. The dorsalis pedis pulse is still felt. What is the most appropriate next step?', '["Urgent fasciotomy of the leg compartments", "Elevate the leg and review in the morning", "Arrange a Doppler scan of the leg arteries before deciding", "Give stronger painkillers and reassure him", "Apply a firm bandage to reduce swelling"]', 0, 0, 'This is **compartment syndrome** of the **anterior compartment**. Swelling inside the tight fascial compartment raises the pressure until the muscles and nerves lose their blood supply, even while the large artery still pulsates.

## Clues in this patient
| Finding | Meaning |
|---|---|
| Pain **out of proportion** to the injury | Ischaemic muscle |
| Pain on **passive stretch** (toes bent down stretches the toe extensors) | The earliest and most reliable sign |
| Numb **first web space** | **Deep peroneal nerve** inside the anterior compartment |
| Pulse present | Does **not** rule it out |

## Management
```flow
Fracture with severe pain on passive stretch
? Compartment syndrome suspected? | Yes: release casts and dressings, then urgent fasciotomy of all four compartments | No: keep checking
```

Delay of more than about 6 hours can cause permanent muscle death and contracture.

> A palpable pulse does not exclude compartment syndrome. Pain on passive stretch = fasciotomy.', '{"1": "Waiting allows the muscles to die within hours. Elevating the leg above the heart can even **lower** the blood flow to the compartment.\n\n**Would be correct if** he had only mild pain that settled with simple painkillers and **no** pain on passive stretch.", "2": "Compartment syndrome is a **clinical** diagnosis. Delaying for a scan wastes time, and a normal Doppler (large arteries open) does not rule it out.\n\n**Would be correct if** the leg were cold and **pulseless** after a knee dislocation, raising concern about a **popliteal artery** injury.", "3": "Escalating painkiller needs are themselves a warning sign. Masking the pain delays the diagnosis.\n\n**Would be correct if** this were ordinary fracture pain with **no** passive stretch pain and no numbness.", "4": "A tight bandage **raises** the compartment pressure further.\n\n**Would be correct if** the question asked about first aid for a simple **ankle sprain** (compression bandage), not a suspected compartment syndrome."}'),
  ('ANA-0030', 'Anatomy', 'Lower limb', 'Lower limb reflexes and roots', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 40-year-old labourer has back pain radiating down the back of his right leg into the sole and the outer side of the foot. He finds it hard to stand on tiptoe on the right, and the right ankle jerk is absent. The knee jerk is normal. Which nerve root is most likely compressed?', '["L4", "L5", "S1", "L3", "S3"]', 2, 2, 'This is an **S1 radiculopathy**, usually from an **L5/S1 disc prolapse**.

## Lower limb roots
| Root | Weak movement | Numb area | Reflex lost |
|---|---|---|---|
| L3 | Knee extension, hip adduction | Front of the thigh, medial knee | Knee jerk (partly) |
| **L4** | Knee extension, foot inversion | **Medial leg** and medial ankle | **Knee jerk** |
| **L5** | **Big toe extension**, foot dorsiflexion, hip abduction | Outer leg, **dorsum of the foot** | None reliable |
| **S1** | **Plantarflexion** (tiptoe), foot eversion | **Sole and lateral foot** | **Ankle jerk** |

## Reflex roots
- Knee jerk: **L3, L4** (femoral nerve)
- Ankle jerk: **S1, S2** (tibial nerve)

> S1: can''t stand on tiptoe, numb sole and outer foot, ankle jerk gone.', '{"0": "L4 weakens knee extension and numbs the **medial leg**, with a reduced **knee jerk**. His knee jerk is normal.\n\n**Would be correct if** he had numbness over the **medial shin** and a reduced knee jerk.", "1": "L5 weakens **big toe extension** and dorsiflexion and numbs the **dorsum** of the foot; the ankle jerk is usually normal.\n\n**Would be correct if** he could not lift his **big toe** against resistance and the top of his foot was numb.", "3": "L3 supplies the front of the thigh and helps the knee jerk. It does not affect the ankle jerk or the sole.\n\n**Would be correct if** he had numbness over the **front of the thigh** and weak hip flexion and knee extension.", "4": "S3 supplies the skin of the **buttock and perineum** and helps bladder and bowel control. It has no limb muscles or limb reflex.\n\n**Would be correct if** the question asked about **saddle anaesthesia**, as in cauda equina syndrome."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0031', 'Anatomy', 'Lower limb', 'Achilles tendon rupture', 'easy', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 42-year-old man playing squash feels as if someone kicked the back of his heel. He can walk, but cannot stand on tiptoe on that side. Lying face down, squeezing his calf does not make the foot point downwards. Which structure is torn?', '["Plantaris tendon", "Tibialis posterior tendon", "Peroneus longus tendon", "Tendo calcaneus (Achilles tendon)", "Plantar aponeurosis"]', 3, 3, 'The **tendo calcaneus** (Achilles tendon) is the shared tendon of **gastrocnemius and soleus** (triceps surae), inserting into the back of the calcaneus.

## Findings in a rupture
- A sudden "kick" at the back of the heel, often in racquet sports
- A palpable **gap** above the heel
- **Simmonds (Thompson) test**: squeezing the calf normally points the foot down; here it **does not**
- He may still walk and point the foot weakly, using the long toe flexors, tibialis posterior and the peronei, but **cannot stand on tiptoe** on that leg

## Plantarflexors
| Muscle | Nerve | Note |
|---|---|---|
| **Gastrocnemius, soleus** | **Tibial** | Main plantarflexors (Achilles tendon) |
| Plantaris | Tibial | Thin tendon, often used as a tendon graft |
| Tibialis posterior, toe flexors | Tibial | Weak helpers |
| Peroneus longus and brevis | Superficial peroneal | Weak helpers, mainly evert |

> Calf squeeze, no foot movement = Achilles tendon rupture.', '{"0": "Plantaris has a long, thin tendon that can tear (\"tennis leg\"), but it adds almost nothing to plantarflexion. The Simmonds test stays normal.\n\n**Would be correct if** the question asked which tendon is often **harvested as a graft** for tendon repair.", "1": "Tibialis posterior mainly **inverts** the foot and supports the medial arch. Its failure causes an acquired **flat foot**.\n\n**Would be correct if** a middle-aged woman''s medial arch **slowly collapsed** and she could not do a single-leg heel raise with the heel turning inwards.", "2": "Peroneus longus **everts** the foot and supports the arches. Its tendon runs behind the lateral malleolus.\n\n**Would be correct if** the patient had pain and snapping **behind the lateral malleolus** with weak eversion.", "4": "The plantar aponeurosis supports the arch. Inflammation at its attachment to the heel causes **plantar fasciitis**.\n\n**Would be correct if** he had sharp **heel pain on the first steps** in the morning."}'),
  ('ANA-0032', 'Anatomy', 'Lower limb', 'Ankle sprain', 'easy', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 19-year-old student goes over on her ankle while stepping off a kerb, with the sole of the foot turned inwards. She has swelling and tenderness just in front of and below the lateral malleolus. Which ligament is most likely torn?', '["Deltoid ligament", "Posterior talofibular ligament", "Anterior talofibular ligament", "Spring (plantar calcaneonavicular) ligament", "Anterior tibiofibular ligament"]', 2, 2, 'Most ankle sprains are **inversion** injuries. They stretch the **lateral collateral ligament**, which has three bands:

| Band | Torn |
|---|---|
| **Anterior talofibular** | **First and most often** |
| Calcaneofibular | In more severe sprains |
| Posterior talofibular | Rarely; it is the strongest |

The anterior talofibular ligament runs from the front of the lateral malleolus to the neck of the talus, so tenderness **just in front of** the lateral malleolus points to it.

## Inversion vs eversion
| Force | Structure injured |
|---|---|
| **Inversion** | **Lateral ligament** (anterior talofibular first), or avulsion of the lateral malleolus |
| Eversion | **Deltoid ligament**, or avulsion of the medial malleolus (Pott''s fracture) |

> Inversion sprain = anterior talofibular ligament, the weakest band of the lateral ligament.', '{"0": "The deltoid (medial) ligament is very strong and is injured by **eversion**, not inversion.\n\n**Would be correct if** her foot had been forced **outwards** and the tenderness were below the **medial** malleolus.", "1": "The posterior talofibular ligament is the **strongest** band of the lateral ligament and is torn only in severe injuries or dislocation.\n\n**Would be correct if** the question asked which lateral band is torn **last**, in a complete dislocation of the ankle.", "3": "The spring ligament supports the head of the talus and the **medial longitudinal arch**. It is not injured in a simple inversion sprain.\n\n**Would be correct if** the question asked which ligament gives way in **flat foot**.", "4": "The anterior tibiofibular ligament is part of the **syndesmosis** between tibia and fibula. It is injured by **external rotation** (a \"high ankle sprain\"), with tenderness above the joint.\n\n**Would be correct if** the pain were **higher**, between tibia and fibula, and worse when the foot was turned outwards."}'),
  ('ANA-0033', 'Anatomy', 'Lower limb', 'Obturator nerve: referred knee pain', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 12-year-old overweight boy has had a limp and pain in his right knee for 3 weeks. Examination of the knee is normal, but internal rotation of the right hip is restricted and painful. X-ray shows a slipped upper femoral epiphysis. Which nerve explains why the hip disease is felt in the knee?', '["Sciatic nerve", "Lateral cutaneous nerve of the thigh", "Obturator nerve", "Genitofemoral nerve", "Superior gluteal nerve"]', 2, 2, '**Hilton''s law**: a nerve that supplies a joint also supplies the muscles that move it and the skin over them.

The **obturator nerve** (and the femoral nerve) supply **both the hip and the knee**. The brain cannot tell which joint the pain signal comes from, so hip disease is often felt as **knee pain**.

## Joints supplied by each nerve
| Nerve | Hip | Knee |
|---|---|---|
| **Obturator** | **Yes** | **Yes** (via its posterior division) |
| Femoral | Yes | Yes |
| Sciatic | Yes (posterior capsule) | Yes (via branches in the popliteal fossa) |

The obturator nerve is the classic answer for **knee pain from the hip** in children with Perthes'' disease, slipped upper femoral epiphysis or septic arthritis.

> Knee pain with a normal knee: examine the hip.', '{"0": "The sciatic nerve supplies the back of the hip capsule, and its branches reach the knee. But hip pain from it usually goes to the **buttock and back of the thigh**, not the front of the knee.\n\n**Would be correct if** the question asked which nerve causes pain shooting from the **buttock down the back of the leg** (sciatica).", "1": "The lateral cutaneous nerve of the thigh is **sensory** to the outer thigh only and does not supply the hip joint.\n\n**Would be correct if** the patient had burning numbness of the **outer thigh** (meralgia paraesthetica).", "3": "The genitofemoral nerve supplies the cremaster and the skin of the scrotum or labia and the upper front of the thigh.\n\n**Would be correct if** the question asked about the **cremasteric reflex**.", "4": "The superior gluteal nerve supplies gluteus medius, minimus and tensor fasciae latae. It does not carry sensation from the knee.\n\n**Would be correct if** he had a **Trendelenburg gait** from weak hip abductors."}'),
  ('ANA-0034', 'Anatomy', 'Lower limb', 'Popliteal artery', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 28-year-old motorcyclist has a dislocated knee, which is reduced in the emergency department. An hour later his foot is cold and pale and the foot pulses cannot be felt. Which artery has most likely been injured?', '["Femoral artery in the femoral triangle", "Profunda femoris artery", "Anterior tibial artery", "Popliteal artery", "Dorsalis pedis artery"]', 3, 3, 'The **popliteal artery** is **tethered** above (at the adductor hiatus) and below (at the soleal arch). It lies **deepest** in the popliteal fossa, right against the femur and the back of the knee capsule.

So a **knee dislocation** or a fracture of the lower femur can **stretch or tear** it, even if the knee is put back quickly.

## Popliteal fossa, superficial to deep
| Layer | Structure |
|---|---|
| Most superficial | **Tibial nerve** |
| Middle | Popliteal vein |
| **Deepest** | **Popliteal artery**, against the bone |

## After any knee dislocation
```flow
Knee dislocation, reduced
? Foot pulses and ankle-brachial pressure index normal? | Yes: still watch closely; arterial injury can appear later | No: urgent imaging and vascular repair
```

> Every knee dislocation is a popliteal artery injury until proved otherwise.', '{"0": "The femoral artery in the femoral triangle is far above the knee. It is injured by wounds in the **groin**.\n\n**Would be correct if** he had a **stab or gunshot wound in the groin** with bleeding.", "1": "The profunda femoris supplies the **thigh** muscles. Its loss would not make the foot cold.\n\n**Would be correct if** the question asked which artery gives the **perforating arteries** to the back of the thigh.", "2": "The anterior tibial artery begins below the knee. Loss of it alone does not usually make the whole foot cold, because the posterior tibial and peroneal arteries remain.\n\n**Would be correct if** the question asked which artery is compressed in **anterior compartment syndrome** of the leg.", "4": "The dorsalis pedis is the continuation of the anterior tibial artery on the foot. Losing it alone would not cause a cold, pale foot.\n\n**Would be correct if** the question asked where to **feel the pulse** on the top of the foot, lateral to the extensor hallucis longus tendon."}'),
  ('ANA-0035', 'Anatomy', 'Lower limb', 'Intramuscular injection in the buttock', 'easy', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A nurse is about to give an intramuscular injection into the buttock of an adult. To avoid injuring a major nerve, in which part of the buttock should the needle go?', '["Lower inner quadrant", "Lower outer quadrant", "Upper outer quadrant", "Upper inner quadrant", "Centre of the buttock"]', 2, 2, 'The **sciatic nerve** leaves the pelvis through the greater sciatic foramen, usually **below piriformis**, and runs down through the **lower and inner** parts of the buttock, midway between the greater trochanter and the ischial tuberosity.

The **upper outer quadrant** lies well away from it. There the needle enters gluteus medius (and gluteus maximus).

## Safer still: the ventrogluteal site
- Place the palm on the **greater trochanter**, the index finger on the **anterior superior iliac spine**, and spread the middle finger along the iliac crest.
- Inject into the triangle between the fingers: gluteus medius and minimus, away from the sciatic nerve and the large gluteal vessels.

| Site in the buttock | Risk |
|---|---|
| **Upper outer quadrant** | **Safe** |
| Lower inner and centre | **Sciatic nerve** |
| Upper inner | Superior gluteal vessels and nerve |

> Upper outer quadrant keeps the needle away from the sciatic nerve.', '{"0": "The lower inner quadrant overlies the **sciatic nerve** and the inferior gluteal and pudendal vessels and nerves.\n\n**Would be correct if** the question asked where the **sciatic nerve** can be injured by a badly placed injection, causing foot drop.", "1": "The lower outer quadrant still lies close to the sciatic nerve as it runs down past the greater trochanter.\n\n**Would be correct if** the question asked where the sciatic nerve runs between the **greater trochanter and the ischial tuberosity**.", "3": "The upper inner quadrant is near the **superior gluteal vessels and nerve**, which leave above piriformis.\n\n**Would be correct if** the question asked where an injection might cause bleeding from the **superior gluteal artery**.", "4": "The centre of the buttock lies over the sciatic nerve''s path.\n\n**Would be correct if** the question asked which part of the buttock carries **the highest risk** of sciatic injury."}'),
  ('ANA-0036', 'Anatomy', 'Lower limb', 'Menisci of the knee', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 30-year-old hockey player twists his bent knee while bearing weight. The next day the knee is swollen, and since then it sometimes locks and he cannot fully straighten it until he wiggles it. There is tenderness along the inner joint line. Why is this structure injured more often than its partner on the other side of the knee?', '["The medial meniscus is firmly attached to the tibial (medial) collateral ligament and so cannot move away", "The medial meniscus has a better blood supply and swells more", "The medial meniscus is attached to the popliteus tendon, which pulls it backwards", "The medial meniscus is circular and smaller", "The medial meniscus carries no weight and is thin"]', 0, 0, '**Locking**, delayed swelling (an effusion the next day) and **joint line tenderness** after a twisting injury suggest a **meniscal tear**.

The **medial meniscus** is torn more often because it is **fixed to the deep part of the medial collateral ligament** and the capsule. It cannot slide out of the way when the femur twists on the tibia, so it gets trapped and split.

## Medial vs lateral meniscus
| Feature | Medial | Lateral |
|---|---|---|
| Shape | **C-shaped**, larger | Nearly **circular**, smaller |
| Attachment to collateral ligament | **Yes** (medial collateral) | **No** (separated by the popliteus tendon) |
| Mobility | **Less** | More (popliteus pulls it back) |
| Torn | **More often** | Less often |

## Locking vs giving way
- **Locking** (can''t fully straighten): a torn piece of meniscus caught in the joint
- **Giving way**: ligament instability, typically an ACL tear

> The medial meniscus is torn more because it is **tied to the medial collateral ligament**.', '{"1": "The menisci are largely **avascular**; only the outer third (red zone) has a blood supply. That is why most tears heal poorly, not why the medial one tears more.\n\n**Would be correct if** the question asked why tears in the **outer rim** of a meniscus heal better than tears in the inner part.", "2": "This describes the **lateral** meniscus: popliteus pulls it backwards out of harm''s way during knee flexion, which **protects** it.\n\n**Would be correct if** the question asked why the **lateral** meniscus is injured less often.", "3": "It is the **lateral** meniscus that is nearly circular and smaller. The medial is C-shaped and larger.\n\n**Would be correct if** the question asked which meniscus is **nearly circular**, or which is more commonly **discoid**.", "4": "Both menisci carry a large share of the body weight across the knee and spread the load.\n\n**Would be correct if** the question asked about a structure in the knee that bears no load, such as the **infrapatellar fat pad**."}'),
  ('ANA-0037', 'Anatomy', 'Lower limb', 'Pott''s fracture', 'hard', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 45-year-old man''s foot is forced violently outwards when he falls into a ditch. X-ray shows a fracture of the lower fibula and an avulsion of the tip of the medial malleolus, with the talus shifted laterally. What is the mechanism and the structure that pulled off the medial malleolus?', '["Inversion, with the deltoid ligament pulling off the medial malleolus", "Eversion, with the anterior talofibular ligament pulling off the medial malleolus", "Inversion, with the calcaneofibular ligament pulling off the medial malleolus", "Axial loading, with the tibialis posterior tendon pulling off the medial malleolus", "Eversion, with the deltoid ligament pulling off the medial malleolus"]', 0, 4, 'This is **Pott''s fracture** (a bimalleolar fracture): forced **eversion** (and external rotation) of the foot.

## What happens, step by step
```flow
Foot forced outwards (eversion)
The strong deltoid ligament holds, and pulls off the tip of the medial malleolus (or the ligament tears)
The talus shifts laterally and pushes on the fibula
The lower fibula breaks
```

## Ankle ligaments and the forces that injure them
| Force | Medial side | Lateral side |
|---|---|---|
| **Eversion** | **Deltoid ligament** tears or **avulses the medial malleolus** | Fibula breaks from the push of the talus |
| Inversion | Medial malleolus may break from the push of the talus | Lateral ligament tears or **avulses the lateral malleolus** |

> The deltoid ligament is so strong that it often **pulls the bone off** before it tears.', '{"0": "Inversion stretches the **lateral** side. On the medial side, the talus would push against the malleolus, not the deltoid ligament pull on it.\n\n**Would be correct if** the X-ray showed the lateral malleolus **pulled off** and a **vertical** medial malleolus fracture from the talus pushing on it.", "1": "The anterior talofibular ligament is on the **lateral** side, attached to the fibula. It cannot pull off the medial malleolus.\n\n**Would be correct if** the question asked which ligament is torn in the commonest **inversion sprain**.", "2": "The calcaneofibular ligament is lateral and is injured by inversion. It has no attachment to the medial malleolus.\n\n**Would be correct if** the question asked which ligament tears **second**, after the anterior talofibular, in a severe inversion sprain.", "3": "Axial loading (a fall from height on the heels) causes **calcaneus** and pilon (lower tibia) fractures, often with spinal fractures. Tibialis posterior does not attach to the medial malleolus; its tendon runs behind it.\n\n**Would be correct if** he had fallen from a height onto his heels and the X-ray showed a **crushed calcaneus**."}'),
  ('ANA-0038', 'Anatomy', 'Lower limb', 'Femoral nerve', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'After a complicated hernia repair, a 50-year-old man finds that his right knee gives way when he walks, and he cannot climb stairs. The right knee jerk is absent, and the skin of the front of the thigh and the inner side of the leg is numb. Which nerve is damaged?', '["Obturator nerve", "Sciatic nerve", "Lateral cutaneous nerve of the thigh", "Femoral nerve", "Ilioinguinal nerve"]', 3, 3, 'The **femoral nerve** (L2, L3, L4) enters the thigh **lateral to the femoral artery**, under the inguinal ligament, where groin surgery or a haematoma can damage it.

## What is lost
| Part | Supplies | Loss |
|---|---|---|
| Motor | **Quadriceps** (knee extension), iliacus and sartorius | **Knee gives way**, cannot climb stairs, weak hip flexion |
| Reflex | Knee jerk (L3, L4) | **Absent knee jerk** |
| Sensory | Anterior cutaneous nerves of the thigh | Numb **front of thigh** |
| Sensory | **Saphenous nerve** | Numb **medial leg and foot** |

## Lower limb nerves in one look
| Nerve | Main loss |
|---|---|
| **Femoral** | **Knee extension**, knee jerk |
| Obturator | Hip adduction |
| Sciatic | Knee flexion and everything below the knee |
| Common peroneal | Foot drop, eversion |
| Tibial | Plantarflexion, numb sole |

> Knee buckles, knee jerk gone, numb front of thigh and inner leg = femoral nerve.', '{"0": "The obturator nerve supplies the **adductors** and a patch of skin on the inner thigh. It does not affect knee extension or the knee jerk.\n\n**Would be correct if** he could not press his knees together and had numbness on the **inner thigh** only.", "1": "The sciatic nerve supplies the **hamstrings** and everything below the knee. Its injury causes foot drop and weak knee flexion; the knee jerk is normal.\n\n**Would be correct if** he had **foot drop** and a numb sole after a posterior hip dislocation.", "2": "The lateral cutaneous nerve of the thigh is purely sensory to the **outer thigh**. It causes no weakness and no loss of reflexes.\n\n**Would be correct if** he had burning numbness of the **outer thigh** only (meralgia paraesthetica).", "4": "The ilioinguinal nerve is often injured in hernia repair, but it is sensory to the **groin, the root of the penis and the front of the scrotum**, and has no role in the thigh muscles.\n\n**Would be correct if** he had numbness or burning pain in the **groin and scrotum** after the operation."}'),
  ('ANA-0039', 'Anatomy', 'Lower limb', 'Tarsal tunnel syndrome', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A 50-year-old overweight woman with flat feet has burning pain and tingling in the sole of her left foot, worse after standing and at night. Tapping just behind and below the medial malleolus reproduces the tingling in her sole. Which nerve is compressed?', '["Deep peroneal nerve", "Sural nerve", "Saphenous nerve", "Tibial nerve", "Superficial peroneal nerve"]', 3, 3, 'This is **tarsal tunnel syndrome**: compression of the **tibial nerve** (or its medial and lateral plantar branches) as it passes **behind the medial malleolus** under the flexor retinaculum.

## Contents of the tarsal tunnel, front to back ("Tom, Dick And Very Nervous Harry")
| | Structure |
|---|---|
| **T** | **T**ibialis posterior tendon |
| **D** | Flexor **D**igitorum longus tendon |
| **A**, **V** | Posterior tibial **A**rtery and **V**eins |
| **N** | Tibial **N**erve |
| **H** | Flexor **H**allucis longus tendon |

## Compare with carpal tunnel syndrome
| | Carpal tunnel | Tarsal tunnel |
|---|---|---|
| Nerve | Median | **Tibial** |
| Where | Under the flexor retinaculum of the wrist | Under the flexor retinaculum **behind the medial malleolus** |
| Symptoms | Lateral fingers | **Sole** of the foot |

> Burning sole + Tinel''s sign behind the medial malleolus = tibial nerve in the tarsal tunnel.', '{"0": "The deep peroneal nerve runs at the **front** of the ankle and supplies only the first web space on the dorsum.\n\n**Would be correct if** she had numbness **between the big and second toes** from tight shoe straps (anterior tarsal tunnel syndrome).", "1": "The sural nerve passes behind the **lateral** malleolus and supplies the **outer** side of the foot.\n\n**Would be correct if** the numbness were along the **lateral border of the foot** and the little toe.", "2": "The saphenous nerve passes **in front of** the medial malleolus and supplies the skin of the **medial side** of the foot, not the sole.\n\n**Would be correct if** the **inner side of the foot** were numb after a cut-down on the great saphenous vein.", "4": "The superficial peroneal nerve supplies the skin of most of the **dorsum** of the foot.\n\n**Would be correct if** the **top** of her foot were numb."}'),
  ('ANA-0040', 'Anatomy', 'Lower limb', 'Great saphenous vein as a bypass graft', 'moderate', 'BRS Gross Anatomy Ch. 3; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 2 (lower limb)', 'A cardiac surgeon removes a length of the great saphenous vein from the leg to use as a coronary artery bypass graft. Before stitching it in place, he turns it end to end so that its original lower end is joined to the aorta. Why?', '["So that its valves do not block blood flowing from the aorta to the heart", "Because the lower end is wider and fits the aorta better", "So that the saphenous nerve stays attached to the graft", "To match the direction of the vein''s smooth muscle spiral", "Because the lower end has thicker walls that resist arterial pressure"]', 0, 0, 'Veins of the lower limb have **valves** that let blood flow only **upwards**, towards the heart.

In a coronary bypass, blood must flow **from the aorta down to the coronary artery**. If the vein were used in its natural direction, its valves would **close against** this flow. So the graft is **reversed**: its original lower end goes to the aorta, and blood flows in the direction the valves allow.

## The great saphenous vein
| Feature | Detail |
|---|---|
| Starts | Medial end of the dorsal venous arch, **in front of the medial malleolus** |
| Ends | Femoral vein, through the **saphenous opening** about 3 to 4 cm below and lateral to the pubic tubercle |
| Runs with | **Saphenous nerve** below the knee (may be injured when the vein is harvested) |
| Valves | About 10 to 20 |

> Reverse the vein graft, or remove its valves, because valves allow flow in one direction only.', '{"1": "The two ends differ only a little in width, and fitting the graft is not the reason it is reversed.\n\n**Would be correct if** the question asked why surgeons sometimes prefer the **upper** part of the vein for a large artery (it is wider).", "2": "The saphenous nerve is **left behind** in the leg. Damage to it during harvesting causes numbness of the medial leg and foot.\n\n**Would be correct if** the question asked why patients may have a **numb inner leg** after vein harvesting.", "3": "The muscle layer of the vein does not decide the direction of the graft.\n\n**Would be correct if** the question asked about the **media** of a vein compared with an artery (thinner and less muscular), not the graft direction.", "4": "Venous walls are thin all along the vein; the graft thickens over time under arterial pressure (\"arterialisation\"), whichever way round it is used.\n\n**Would be correct if** the question asked how a vein graft **adapts** to arterial pressure after surgery."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Lower limb'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0021' AND 'ANA-0040';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 40) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 40);
