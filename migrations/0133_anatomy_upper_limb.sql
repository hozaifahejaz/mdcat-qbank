-- PGET Paper I and FCPS Part 1: Anatomy, Upper limb, 20 questions (ANA-0001 to ANA-0020).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0001', 'Anatomy', 'Upper limb', 'Brachial plexus: upper trunk', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 24-year-old man is thrown from his motorbike and lands on the side of his head and shoulder, forcing them apart. Next day his right arm hangs by his side, rotated inwards, with the elbow straight and the forearm pronated. He cannot lift the arm sideways or bend the elbow. The skin over the outer arm and forearm is numb. Which part of the brachial plexus is damaged?', '["Lower trunk (C8 and T1)", "Upper trunk (C5 and C6)", "Posterior cord", "Lateral cord", "Middle trunk (C7)"]', 1, 1, 'This is **Erb''s palsy**: the upper trunk (C5, C6 roots) is stretched when the head and shoulder are forced apart.

## Why the arm takes this position
| Muscles lost (C5, C6) | Action lost | So the arm is held in |
|---|---|---|
| Deltoid, supraspinatus | Abduction | Adduction |
| Infraspinatus, teres minor | Lateral rotation | Medial rotation |
| Biceps, brachialis, brachioradialis | Elbow flexion | Extension |
| Biceps, supinator | Supination | Pronation |

This is the **waiter''s tip** position. Sensation is lost over the C5 and C6 dermatomes: the outer arm and forearm.

```flow
Arm pulled away from the neck, or neck bent away from the shoulder
? Which roots take the strain? | Angle between head and shoulder widened: C5, C6 (upper trunk, Erb) | Arm pulled up above the head: C8, T1 (lower trunk, Klumpke)
```

> Head and shoulder forced apart = upper trunk = waiter''s tip. Arm yanked upwards = lower trunk = claw hand.', '{"0": "The lower trunk (C8, T1) supplies the small muscles of the hand. Its injury gives a **claw hand** and numbness on the inner forearm, with the shoulder and elbow working.\n\n**Would be correct if** the arm had been pulled forcefully **upwards** (grabbing a branch while falling, or a breech delivery with the arm above the head) and the patient had a claw hand, perhaps with Horner''s syndrome.", "2": "The posterior cord gives the axillary and radial nerves. Its injury causes weak abduction plus **wrist drop** and weak elbow extension. Elbow flexion (musculocutaneous, lateral cord) is spared.\n\n**Would be correct if** the patient had a **crutch palsy**: a badly fitted crutch pressing into the axilla, with wrist drop and weak shoulder abduction.", "3": "The lateral cord gives the musculocutaneous nerve and the lateral root of the median nerve. Its injury weakens elbow flexion and pronation but spares the deltoid and the lateral rotators.\n\n**Would be correct if** the patient had weak elbow flexion and forearm pronation, with numbness of the lateral forearm, but **normal shoulder abduction**.", "4": "An isolated C7 lesion mainly weakens the triceps and wrist extensors and numbs the **middle finger**. It does not paralyse abduction or elbow flexion.\n\n**Would be correct if** the patient had weak elbow extension, a reduced **triceps reflex** and numbness of the middle finger, as with a C6/C7 disc prolapse."}'),
  ('ANA-0002', 'Anatomy', 'Upper limb', 'Brachial plexus: lower trunk', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A newborn delivered by a difficult breech extraction, in which the arm was pulled up above the head, has a limp right hand. The fingers are clawed and the baby cannot grip. The right pupil is smaller than the left and the right upper eyelid droops. Which part of the brachial plexus has been injured?', '["Lower trunk (C8 and T1)", "Upper trunk (C5 and C6)", "Medial cord", "Ulnar nerve", "Posterior cord"]', 0, 0, 'This is **Klumpke''s palsy**: the lower trunk (C8, T1) is stretched when the arm is pulled upwards.

- **Claw hand and weak grip**: C8 and T1 supply the small muscles of the hand (interossei, lumbricals, thenar and hypothenar muscles) and the long finger flexors.
- **Small pupil and drooping eyelid** (Horner''s syndrome): the T1 root carries the preganglionic sympathetic fibres to the head. A tear close to the spinal cord damages them before they leave in the white ramus.

## Where is the lesion?
```flow
Claw hand with weak small hand muscles
? Is there Horner''s syndrome (small pupil, ptosis)? | Yes: T1 root or lower trunk, close to the spine | No: further out (medial cord, ulnar nerve)
```

| Lesion | Claw hand | Numb inner forearm | Horner''s |
|---|---|---|---|
| Lower trunk / T1 root | Yes | Yes | **Possible** |
| Medial cord | Yes | Yes | No |
| Ulnar nerve at the elbow | Ring and little fingers only | No | No |

> Horner''s syndrome with a weak hand puts the lesion at the **T1 root**, close to the spinal cord.', '{"1": "The upper trunk (C5, C6) is torn when the head and shoulder are forced apart. It paralyses the shoulder and elbow flexors and gives the **waiter''s tip** posture, not a claw hand.\n\n**Would be correct if** the baby''s arm hung **adducted and medially rotated** with the elbow extended after a shoulder dystocia.", "2": "The medial cord carries C8 and T1 fibres, so its injury also gives a claw hand. But it lies in the axilla, far beyond the point where the sympathetic fibres leave T1, so it **cannot cause Horner''s syndrome**.\n\n**Would be correct if** the hand signs were the same but the **pupils and eyelids were normal**, for example after a stab wound in the axilla.", "3": "In an ulnar nerve injury, clawing affects only the **ring and little fingers** and spares the thenar muscles and long finger flexors. It never causes Horner''s syndrome.\n\n**Would be correct if** an older child had clawing of the ring and little fingers after a fracture of the **medial epicondyle**.", "4": "The posterior cord supplies the extensors (radial nerve) and deltoid (axillary nerve). Its injury causes **wrist drop**, not clawing.\n\n**Would be correct if** the hand hung in **wrist drop** with weak shoulder abduction, as in crutch palsy."}'),
  ('ANA-0003', 'Anatomy', 'Upper limb', 'Long thoracic nerve', 'easy', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'Two weeks after a modified radical mastectomy with axillary clearance, a 48-year-old woman notices that her left shoulder blade sticks out when she pushes against a wall. She also has difficulty combing her hair because she cannot lift the arm above shoulder level. Which nerve was injured during the operation?', '["Thoracodorsal nerve", "Accessory nerve", "Long thoracic nerve", "Dorsal scapular nerve", "Axillary nerve"]', 2, 2, 'The **long thoracic nerve** (C5, C6, C7) runs down the **outer surface of serratus anterior**, on the medial wall of the axilla. It is exposed during axillary clearance.

## What serratus anterior does
| Action | Lost after the injury |
|---|---|
| Holds the medial border of the scapula against the chest wall | **Winged scapula**, seen best when pushing against a wall |
| Rotates the scapula upwards (with trapezius) | Cannot raise the arm **above the horizontal** |
| Protracts the scapula (punching, pushing) | Weak forward push |

The deltoid can lift the arm to about 90 degrees. Above that, the scapula itself must rotate, and that needs serratus anterior.

> Winged scapula after mastectomy = long thoracic nerve. Test it by asking the patient to push against a wall.', '{"0": "The thoracodorsal nerve supplies latissimus dorsi. Its injury weakens **extension, adduction and medial rotation** of the arm (climbing, swimming), without winging.\n\n**Would be correct if** she found it hard to **pull herself up** or to push down on her hands to rise from a chair after the operation.", "1": "The accessory nerve supplies trapezius. Its injury causes a **drooping shoulder** and weak shrugging, with mild lateral winging. It is not in the axilla, but in the **posterior triangle of the neck**.\n\n**Would be correct if** the patient had a **lymph node biopsy in the posterior triangle** and then could not shrug that shoulder.", "3": "The dorsal scapular nerve supplies the rhomboids and levator scapulae. Its injury causes only mild winging with weak **retraction** of the scapula. It is not at risk in axillary clearance.\n\n**Would be correct if** she could not **squeeze her shoulder blades together** after an injury near the middle scalene muscle in the neck.", "4": "The axillary nerve supplies deltoid and teres minor. Its injury weakens abduction from about 15 to 90 degrees and numbs the skin over the lower deltoid. It does **not** cause winging.\n\n**Would be correct if** the patient had a fracture of the **surgical neck** of the humerus or a shoulder dislocation with numb skin over the deltoid."}'),
  ('ANA-0004', 'Anatomy', 'Upper limb', 'Radial nerve in the spiral groove', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 35-year-old man has a fracture of the middle of the shaft of the humerus. He cannot extend his wrist or fingers, and the skin over the back of the first web space is numb. He can still straighten his elbow against resistance. Why is elbow extension preserved?', '["Triceps is supplied by the axillary nerve", "Triceps is supplied by the ulnar nerve", "The radial nerve lies in front of the humerus at mid-shaft level", "Only the deep branch of the radial nerve is injured", "The branches to triceps leave the radial nerve before it enters the spiral groove"]', 0, 4, 'The **radial nerve** (C5 to T1) winds round the back of the humerus in the **spiral (radial) groove** with the profunda brachii artery. A mid-shaft fracture injures it there.

Most of the branches to triceps leave the radial nerve **in the axilla and upper arm, before the groove**. So triceps is usually spared, and the patient can still extend the elbow.

## Level of radial nerve injury and what is lost
| Level | Triceps | Wrist drop | Numb first web space (dorsum) |
|---|---|---|---|
| Axilla (crutch palsy) | Weak | Yes | Yes |
| **Spiral groove (mid-shaft fracture)** | **Spared** | **Yes** | **Yes** |
| Posterior interosseous nerve (forearm) | Spared | No (finger drop only) | No |
| Superficial radial nerve (wrist) | Spared | No | Yes |

> Mid-shaft humerus fracture: wrist drop with **normal** elbow extension.', '{"0": "The axillary nerve supplies **deltoid and teres minor**, not triceps.\n\n**Would be correct if** the question asked which nerve supplies the muscles that **abduct and laterally rotate** the arm and is injured in a surgical neck fracture.", "1": "The ulnar nerve gives no branches in the arm. In the forearm it supplies **flexor carpi ulnaris** and the medial half of flexor digitorum profundus.\n\n**Would be correct if** the question asked which nerve supplies the muscle that **flexes and adducts the wrist** (flexor carpi ulnaris).", "2": "At mid-shaft the radial nerve lies **behind** the humerus, in the spiral groove. It comes to lie in front of the lateral epicondyle, between brachialis and brachioradialis, only lower down.\n\n**Would be correct if** the question asked where the radial nerve lies **just above the elbow**, where it divides into its superficial and deep branches.", "3": "The deep branch (posterior interosseous nerve) is purely motor and leaves the extensor carpi radialis longus working. Its injury causes **finger drop without wrist drop** and with **no numbness**. This patient has wrist drop and numb skin.\n\n**Would be correct if** the patient could extend the wrist (drifting to the radial side) but not the fingers, with normal sensation, after a fracture of the **radial head**."}'),
  ('ANA-0005', 'Anatomy', 'Upper limb', 'Ulnar nerve: Froment''s sign', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 30-year-old man fractured his left medial epicondyle 3 months ago. He is asked to hold a sheet of paper between his thumb and the side of his index finger while the examiner pulls it away. To keep his grip, he strongly bends the tip of his thumb. Weakness of which muscle explains this sign?', '["Flexor pollicis longus", "Opponens pollicis", "Abductor pollicis longus", "Extensor pollicis longus", "Adductor pollicis"]', 0, 4, 'This is **Froment''s sign**, a test for the **ulnar nerve**.

- Normally, **adductor pollicis** (deep branch of the ulnar nerve) clamps the thumb against the index finger with the thumb straight.
- When adductor pollicis is paralysed, the patient grips instead by bending the thumb''s interphalangeal joint with **flexor pollicis longus**, which is supplied by the **median nerve** (anterior interosseous branch) and still works.

## Thumb muscles and their nerves
| Muscle | Action | Nerve |
|---|---|---|
| **Adductor pollicis** | Pulls the thumb against the palm | **Ulnar (deep branch)** |
| Flexor pollicis longus | Bends the thumb tip | Median (anterior interosseous) |
| Opponens pollicis, abductor pollicis brevis | Opposition, abduction | Median (recurrent branch) |
| Abductor pollicis longus, extensors | Extend and abduct at the base | Radial (posterior interosseous) |

> In Froment''s sign, the weak muscle is adductor pollicis (ulnar). The bending thumb tip is flexor pollicis longus (median) **compensating**.', '{"0": "Flexor pollicis longus is the muscle that is **working** in Froment''s sign: it makes the thumb tip bend. It is supplied by the median nerve, which is intact.\n\n**Would be correct if** the question asked which muscle produces the **compensating flexion** of the thumb tip, or which muscle fails in an anterior interosseous nerve palsy (cannot make an \"OK\" sign).", "1": "Opponens pollicis is supplied by the **recurrent branch of the median nerve**. Its weakness causes loss of opposition, not Froment''s sign.\n\n**Would be correct if** the patient could not touch the tip of the thumb to the little finger and had a flat thenar eminence, as in **carpal tunnel syndrome**.", "2": "Abductor pollicis longus is supplied by the posterior interosseous nerve (radial). It abducts and extends the thumb at the wrist.\n\n**Would be correct if** the patient had pain over the **radial styloid** made worse by bending the thumb into the palm and the wrist to the ulnar side (Finkelstein test): **de Quervain''s tenosynovitis**.", "3": "Extensor pollicis longus straightens the thumb tip and is supplied by the radial nerve.\n\n**Would be correct if** the patient suddenly could not lift the thumb tip weeks after a **Colles'' fracture**, from rupture of this tendon round Lister''s tubercle."}'),
  ('ANA-0006', 'Anatomy', 'Upper limb', 'Scaphoid fracture', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 22-year-old cricketer falls on his outstretched hand. He has deep tenderness in the anatomical snuffbox, but the first wrist X-ray is reported as normal. He is not followed up. Eight months later the wrist is stiff and painful, and a new X-ray shows a dense, collapsed proximal part of the scaphoid. Why did this part of the bone die?', '["Its blood supply enters the bone at the distal end, so a fracture cuts off the proximal part", "The ulnar artery is torn in the fracture", "The median nerve is compressed, causing loss of trophic supply", "The lunate dislocates and presses on the scaphoid", "Infection entered the bone through the fracture (osteomyelitis)"]', 0, 0, 'The scaphoid is the **most commonly fractured carpal bone**, usually after a fall on the outstretched hand.

Its blood vessels (from the **radial artery**) enter mainly at the **distal end and waist**. Blood reaches the proximal pole by flowing **backwards** through the bone. A fracture across the waist cuts this route, so the **proximal fragment loses its blood supply** and can undergo **avascular necrosis**.

## Why it is easy to miss
- The fracture is often **not visible** on the first X-ray.
- So anyone with **snuffbox tenderness** after a fall is treated as having a scaphoid fracture (immobilised, with repeat X-ray or MRI) until proven otherwise.

```flow
Fall on outstretched hand, tender anatomical snuffbox
? First X-ray shows a fracture? | Yes: immobilise in a cast | No: still immobilise, repeat imaging (X-ray in 10 to 14 days, or MRI)
Missed fracture: risk of non-union and avascular necrosis of the proximal pole
```

> Scaphoid blood flows **distal to proximal**, so the **proximal** pole dies.', '{"1": "The ulnar artery runs on the **medial** side of the wrist, superficial to the flexor retinaculum, far from the scaphoid. The scaphoid is supplied by the radial artery.\n\n**Would be correct if** the patient had a fracture of the **hook of the hamate** or repeated hammering with the heel of the hand (hypothenar hammer syndrome).", "2": "Nerves do not keep bone alive. Avascular necrosis is caused by loss of **blood supply**, not nerve supply.\n\n**Would be correct if** the question asked about the cause of numb lateral three and a half fingers after a wrist injury, as in **acute carpal tunnel syndrome** after a lunate dislocation or Colles'' fracture.", "3": "Lunate dislocation pushes the lunate **forwards into the carpal tunnel**, where it compresses the median nerve. It does not cause necrosis of the scaphoid.\n\n**Would be correct if** the patient had a fall on the hand followed by **tingling in the median nerve fingers** and a lunate seen tilted forwards on a lateral X-ray.", "4": "This was a closed fracture with no fever, wound or discharge. The dense, collapsed bone fits **avascular necrosis**, not infection.\n\n**Would be correct if** the patient had an **open** fracture followed by fever, a red swollen wrist and pus, with bone destruction on X-ray."}'),
  ('ANA-0007', 'Anatomy', 'Upper limb', 'Fractures of the distal radius', 'easy', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 68-year-old woman with osteoporosis slips in her bathroom and lands on her outstretched hand with the wrist extended. Her wrist now has a deformity shaped like the back of a dinner fork when viewed from the side. X-ray shows a fracture of the distal radius about 2 cm above the wrist. In which direction is the distal fragment displaced?', '["Anteriorly (towards the palm)", "Dorsally (backwards) and radially", "There is no radius displacement; the shape comes from a scaphoid fracture", "Proximally into the shaft, with no tilt", "It is not displaced; the deformity is from dislocation of the ulna"]', 1, 1, 'This is **Colles'' fracture**: a fracture of the distal radius within about 2.5 cm of the wrist, after a fall on the outstretched hand with the wrist **extended**. It is most common in older women with **osteoporosis**.

## The classic deformity
- The distal fragment is pushed **dorsally (backwards)** and **radially**, and is tilted backwards.
- From the side, this gives the **dinner fork** deformity: a bump on the back of the wrist.
- The radius shortens, and the ulnar styloid is often broken off too.

## Fractures around the wrist
| Fracture | Mechanism | Distal fragment |
|---|---|---|
| **Colles''** | Fall on extended wrist | **Dorsal** and radial ("dinner fork") |
| Smith''s (reverse Colles'') | Fall on **flexed** wrist | **Anterior** ("garden spade") |
| Barton''s | Shearing at the wrist | Rim of the radius with wrist subluxation |
| Scaphoid | Fall on outstretched hand | Snuffbox tenderness, often no deformity |

> **C**olles'' = fall on the **c**ocked-back (extended) wrist, fragment goes **back**.', '{"0": "Anterior displacement of the distal fragment is **Smith''s fracture**, the reverse of Colles''. It gives a \"garden spade\" deformity.\n\n**Would be correct if** she had fallen onto the **back of a flexed wrist**.", "2": "A scaphoid fracture causes **snuffbox tenderness**, often with no visible deformity at all. The dinner fork shape comes from the displaced **radial** fragment.\n\n**Would be correct if** a young adult had fallen on the hand and had deep tenderness in the anatomical snuffbox with a **normal-looking** wrist.", "3": "Impaction does shorten the radius in Colles'' fracture, but the defining feature is the **dorsal** displacement and tilt that makes the dinner fork shape.\n\n**Would be correct if** the question described a **buckle (torus) fracture** in a child, where the bone is compressed without much angulation.", "4": "The deformity in Colles'' fracture comes from the displaced radial fragment. Dislocation of the distal ulna with a fracture of the radius shaft is a different injury.\n\n**Would be correct if** the X-ray showed a fracture of the **shaft of the radius** with dislocation of the distal radio-ulnar joint: **Galeazzi fracture**."}'),
  ('ANA-0008', 'Anatomy', 'Upper limb', 'Fracture of the clavicle', 'easy', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 19-year-old falls onto the point of his shoulder while playing football. He has a fracture at the junction of the middle and lateral parts of the clavicle. The medial fragment is displaced upwards. Which muscle pulls the medial fragment upwards?', '["Trapezius", "Sternocleidomastoid", "Pectoralis major", "Deltoid", "Subclavius"]', 1, 1, 'The clavicle most often breaks in its **middle third**, after a fall on the shoulder or on the outstretched hand.

## The forces on each fragment
| Fragment | Pulled by | Direction |
|---|---|---|
| **Medial** | **Sternocleidomastoid** (clavicular head) | **Upwards** |
| Lateral | Weight of the arm (trapezius cannot hold it) and deltoid | **Downwards** |
| Lateral | Pectoralis major | **Medially**, so the ends override |

So the patient supports the drooping arm with the other hand, and the medial end makes a bump under the skin.

## Structures at risk under the clavicle
- **Subclavian vessels**: protected by the subclavius muscle
- **Brachial plexus** (lower trunk): numbness on the inner arm and forearm

> Medial up (sternocleidomastoid), lateral down (gravity), and the two override (pectoralis major).', '{"0": "Trapezius attaches to the lateral third of the clavicle and the scapula. It is not strong enough to hold the lateral fragment up against the weight of the arm, and it does not pull the medial fragment.\n\n**Would be correct if** the question asked which muscle normally **elevates (shrugs) the shoulder**, and is weak after injury to the accessory nerve.", "2": "Pectoralis major pulls the **lateral** fragment **medially**, so the two ends overlap.\n\n**Would be correct if** the question asked why the broken ends **override** and the shoulder looks narrower.", "3": "Deltoid attaches to the **lateral** third of the clavicle and helps drag the lateral fragment down.\n\n**Would be correct if** the question asked which muscle, together with gravity, **depresses the lateral fragment**.", "4": "Subclavius lies under the clavicle. It **cushions** the subclavian vessels from the broken bone ends; it does not lift the medial fragment.\n\n**Would be correct if** the question asked which muscle **protects the subclavian vessels** in a clavicle fracture."}'),
  ('ANA-0009', 'Anatomy', 'Upper limb', 'Anterior interosseous nerve', 'hard', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 26-year-old man has a deep ache in the upper front of his forearm after weight training. He cannot make an "OK" sign: when he tries to make a circle with his thumb and index finger, the tips of both stay straight and the circle collapses into a pinch. Sensation in the hand is normal, and he can still oppose the thumb. Which nerve is affected?', '["Anterior interosseous nerve", "Median nerve in the carpal tunnel", "Median nerve at the elbow", "Posterior interosseous nerve", "Ulnar nerve at the elbow"]', 0, 0, 'The **anterior interosseous nerve** is a purely **motor** branch of the median nerve that leaves it just below the elbow.

## What it supplies
| Muscle | Action | Sign when lost |
|---|---|---|
| **Flexor pollicis longus** | Bends the thumb tip | Thumb tip stays straight |
| **Flexor digitorum profundus** (index and middle) | Bends the index fingertip | Index tip stays straight |
| Pronator quadratus | Pronation with the elbow bent | Weak pronation |

So the patient cannot make an "OK" sign; the circle becomes a flat pinch.

## Telling median nerve lesions apart
```flow
Weakness in the median nerve territory
? Is the skin of the lateral palm or fingers numb? | No: anterior interosseous nerve (pure motor) | Yes: main median nerve
? Main median nerve: are forearm muscles (pronator teres, finger flexors) weak? | Yes: lesion at or above the elbow | No: carpal tunnel at the wrist
```

> No numbness + failed "OK" sign = anterior interosseous nerve.', '{"1": "In carpal tunnel syndrome the main median nerve is compressed at the wrist: **numb lateral three and a half fingers** and weak **thenar** muscles (opposition). The long flexors in the forearm work normally.\n\n**Would be correct if** he had night-time tingling in the thumb, index and middle fingers, with weak opposition and normal \"OK\" sign.", "2": "A median nerve lesion at the elbow does weaken the long flexors, but it also causes **numbness** in the hand, weak opposition and weak **pronator teres**. This patient''s hand sensation and opposition are normal.\n\n**Would be correct if** he had the same weakness plus numbness over the lateral palm and fingers after a **supracondylar fracture**.", "3": "The posterior interosseous nerve is the motor branch of the **radial** nerve. Its loss prevents straightening of the fingers and thumb at the knuckles (finger drop), not flexion of the tips.\n\n**Would be correct if** he could not **extend** his fingers and thumb but could still extend the wrist, with normal sensation.", "4": "The ulnar nerve supplies the profundus to the **ring and little** fingers and most of the small hand muscles. It does not supply flexor pollicis longus.\n\n**Would be correct if** he had weak finger spreading, clawing of the ring and little fingers and numbness of the **little finger**."}'),
  ('ANA-0010', 'Anatomy', 'Upper limb', 'Posterior interosseous nerve', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 40-year-old man has a fracture-dislocation of the head of the radius. Afterwards he can extend his wrist, although the hand drifts towards the thumb side as he does so. He cannot straighten his fingers or thumb at the knuckles. Sensation over the whole hand is normal. Which nerve is injured?', '["Radial nerve in the spiral groove", "Posterior interosseous nerve", "Superficial branch of the radial nerve", "Ulnar nerve", "C7 nerve root"]', 1, 1, 'The **posterior interosseous nerve** (the deep branch of the radial nerve) winds round the neck of the radius **through supinator**, where a fracture or dislocation of the radial head can damage it.

## Why the wrist still extends, towards the thumb
- **Extensor carpi radialis longus** (and often brevis) is supplied **above** the injury, by the radial nerve or its deep branch before it enters supinator.
- **Extensor carpi ulnaris** is supplied by the posterior interosseous nerve and is lost.
- So the wrist extends but pulls **radially**.

## Radial nerve: level decides the picture
| Level | Wrist drop | Finger drop | Numbness |
|---|---|---|---|
| Spiral groove | Yes | Yes | Back of first web space |
| **Posterior interosseous nerve** | **No** (radial deviation) | **Yes** | **None** (pure motor) |
| Superficial radial nerve | No | No | Back of first web space only |

> Finger drop without wrist drop and without numbness = posterior interosseous nerve.', '{"0": "A radial nerve injury in the spiral groove causes full **wrist drop** and numbness over the back of the first web space. This patient extends his wrist and has normal sensation.\n\n**Would be correct if** he had a **mid-shaft fracture of the humerus** with wrist drop and a numb patch on the back of the hand.", "2": "The superficial branch is purely **sensory**. Its injury numbs the back of the thumb side of the hand but weakens no muscle.\n\n**Would be correct if** he had tingling over the back of the thumb and first web space after wearing **tight handcuffs or a watch strap**, with normal strength.", "3": "The ulnar nerve supplies flexors and small hand muscles, not the finger extensors.\n\n**Would be correct if** he had clawing of the ring and little fingers and could not spread his fingers.", "4": "A C7 root lesion weakens triceps and the wrist and finger extensors and numbs the **middle finger**, with a reduced triceps reflex.\n\n**Would be correct if** he had neck pain radiating down the arm, weak elbow extension and a **reduced triceps reflex**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('ANA-0011', 'Anatomy', 'Upper limb', 'Rotator cuff: supraspinatus', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 62-year-old house painter has had shoulder pain for months. He now cannot start lifting his right arm away from his side. If the examiner lifts the arm passively to about 30 degrees, he can then raise it the rest of the way himself. Which structure is most likely torn?', '["Supraspinatus tendon", "Infraspinatus tendon", "Subscapularis tendon", "Axillary nerve", "Long head of biceps tendon"]', 0, 0, 'This is a **tear of the supraspinatus tendon**, the most commonly torn part of the rotator cuff. Years of overhead work make it rub under the acromion.

## Who does which part of abduction
| Range | Main muscle | Nerve |
|---|---|---|
| **0 to 15 degrees** (starting) | **Supraspinatus** | Suprascapular |
| 15 to 90 degrees | Deltoid | Axillary |
| 90 to 180 degrees | Trapezius and serratus anterior rotate the scapula | Accessory, long thoracic |

Once the arm is lifted past the first part of the arc, deltoid has enough leverage to carry on. So a patient who **cannot start** abduction but **can continue** once helped has lost supraspinatus.

## The rotator cuff (SITS)
| Muscle | Action | Test |
|---|---|---|
| **S**upraspinatus | Starts abduction | Empty can test |
| **I**nfraspinatus | Lateral rotation | Resisted external rotation |
| **T**eres minor | Lateral rotation | Hornblower''s sign |
| **S**ubscapularis | Medial rotation | Lift-off test |

> Cannot **start** abduction = supraspinatus. Starts but **cannot continue** = deltoid (axillary nerve).', '{"1": "Infraspinatus laterally rotates the arm. A tear makes it hard to turn the forearm outwards against resistance, but abduction can still start.\n\n**Would be correct if** he had weak **external rotation** with the elbow at his side, and the arm drifted back inwards when placed in lateral rotation.", "2": "Subscapularis medially rotates the arm. A tear makes it hard to lift the hand off the small of the back (lift-off test).\n\n**Would be correct if** he could not **push his hand away from his lower back** after an anterior dislocation of the shoulder.", "3": "Axillary nerve injury paralyses deltoid. The patient can **start** abduction (supraspinatus works) but cannot carry it on to 90 degrees. This is the opposite pattern, and there would be numbness over the lower deltoid.\n\n**Would be correct if** he could start abduction but not continue it, after a **surgical neck fracture** or shoulder dislocation.", "4": "The long head of biceps runs in the bicipital groove. Its rupture causes a bulge in the lower arm (\"Popeye\" sign) with mild weakness of elbow flexion and supination, not loss of abduction.\n\n**Would be correct if** he felt a snap while lifting and then noticed a **bulge in the lower front of the arm** when bending the elbow."}'),
  ('ANA-0012', 'Anatomy', 'Upper limb', 'Dupuytren''s contracture', 'easy', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 60-year-old man with diabetes has noticed that, over several years, his right ring finger has been bending into his palm and he cannot straighten it. It is painless. There is a firm, cord-like thickening in the palm leading to the finger. Which structure is affected?', '["Flexor tendon sheath", "Ulnar nerve", "Forearm flexor muscles", "Palmar aponeurosis", "Extensor tendon at the base of the distal phalanx"]', 3, 3, 'This is **Dupuytren''s contracture**: thickening and shortening of the **palmar aponeurosis** (palmar fascia), which forms nodules and cords.

- It pulls the **ring** and **little** fingers into flexion at the metacarpophalangeal and proximal interphalangeal joints.
- It is **painless** and develops slowly.
- Risk factors: family history, men over 50, **diabetes**, alcohol use, smoking and epilepsy treatment.

## Bent fingers: how to tell the causes apart
| Condition | Structure | Key feature |
|---|---|---|
| **Dupuytren''s contracture** | **Palmar aponeurosis** | Palpable cord in the palm; cannot straighten passively |
| Trigger finger | Flexor tendon sheath (A1 pulley) | Finger catches and **clicks** |
| Ulnar claw hand | Ulnar nerve | Knuckles **hyperextended**, wasting of small muscles |
| Volkmann''s contracture | Ischaemic forearm flexor muscles | Follows an elbow injury; fingers extend when the wrist flexes |
| Mallet finger | Extensor tendon at the distal phalanx | Only the fingertip droops |

> A painless palmar cord pulling the ring finger down = palmar aponeurosis.', '{"0": "The flexor tendon sheath is involved in **trigger finger** (stenosing tenosynovitis). The finger locks in flexion and then snaps straight with a click; there is no cord in the palm.\n\n**Would be correct if** his finger **caught and clicked** as he straightened it, with a tender nodule at the base of the finger.", "1": "An ulnar nerve lesion causes a **claw hand**: the knuckles are hyperextended and the interphalangeal joints flexed, with wasting of the small hand muscles and numbness of the little finger. There is no palpable cord.\n\n**Would be correct if** he had clawing of the ring and little fingers with **numbness** and wasting of the interossei.", "2": "Ischaemic fibrosis of the forearm flexors (**Volkmann''s contracture**) follows a crush injury, a supracondylar fracture or a tight cast. The fingers straighten when the wrist is flexed.\n\n**Would be correct if** the deformity followed an **elbow fracture in childhood** and involved the whole hand.", "4": "Rupture or avulsion of the extensor tendon at the base of the distal phalanx causes a **mallet finger**: only the tip droops.\n\n**Would be correct if** the **fingertip** drooped after a ball hit the end of the straightened finger."}'),
  ('ANA-0013', 'Anatomy', 'Upper limb', 'Volkmann''s ischaemic contracture', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 7-year-old boy falls from a tree and sustains a displaced supracondylar fracture of the humerus. It is reduced and a tight above-elbow cast is applied. That night he has severe pain in the forearm, made much worse when the nurse straightens his fingers. If this is not treated, his wrist and fingers will become permanently flexed. Damage to which artery leads to this complication?', '["Profunda brachii artery", "Radial artery", "Ulnar artery", "Axillary artery", "Brachial artery"]', 0, 4, 'The **brachial artery** lies just in front of the lower end of the humerus. A displaced **supracondylar fracture** (common in children) can kink, spasm or compress it, and a tight cast makes things worse.

## The chain of events
```flow
Supracondylar fracture with a tight cast
Brachial artery compressed or in spasm
Forearm flexor muscles become ischaemic (compartment syndrome)
? Is it decompressed in time? | Yes: muscles recover | No: muscles die and are replaced by scar tissue
Scar tissue shortens: permanent flexion of wrist and fingers (Volkmann''s contracture)
```

## Early warning signs (the 5 Ps)
- **Pain** out of proportion, especially on **passive stretching** of the fingers (the earliest and most important sign)
- Pallor, paraesthesia, paralysis and pulselessness come **later**; a radial pulse may still be felt.

> Pain on passive finger extension after an elbow fracture is compartment syndrome until proven otherwise: split the cast and get help.', '{"0": "The profunda brachii artery runs with the radial nerve in the spiral groove at **mid-shaft**. It is not near the supracondylar region.\n\n**Would be correct if** the question asked which artery is at risk, with the radial nerve, in a **mid-shaft fracture** of the humerus.", "1": "The radial artery is a branch of the brachial artery in the forearm. It supplies the forearm and hand but is not the vessel injured by a supracondylar fracture.\n\n**Would be correct if** the question asked which artery is felt in the **anatomical snuffbox** or used for arterial blood gas sampling.", "2": "The ulnar artery is also a branch of the brachial, below the elbow. It is not injured at the supracondylar level.\n\n**Would be correct if** the question asked which artery is damaged in **hypothenar hammer syndrome** or a fracture of the hook of the hamate.", "3": "The axillary artery lies far above the elbow, in the axilla.\n\n**Would be correct if** the patient had an **anterior dislocation of the shoulder** in old age, or a crutch pressing into the axilla, with a cold arm."}'),
  ('ANA-0014', 'Anatomy', 'Upper limb', 'Anatomical snuffbox', 'easy', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A surgeon palpates the anatomical snuffbox on the back of the wrist while the patient extends the thumb. A pulse is felt in its floor. Which structure is this?', '["Cephalic vein", "Superficial branch of the radial nerve", "Radial artery", "Ulnar artery", "Princeps pollicis artery"]', 2, 2, 'The **anatomical snuffbox** is the hollow on the back of the wrist seen when the thumb is extended.

## Its walls and contents
| Part | Structure |
|---|---|
| Lateral (front) border | Abductor pollicis longus and extensor pollicis brevis tendons |
| Medial (back) border | Extensor pollicis longus tendon |
| Floor | **Scaphoid** and trapezium |
| Crossing the floor | **Radial artery** (its pulse can be felt here) |
| Roof | Skin, the start of the **cephalic vein**, superficial branch of the radial nerve |

## Why it matters
- Tenderness here after a fall suggests a **scaphoid fracture**.
- The radial artery here is used for the **snuffbox (distal radial) approach** in coronary angiography.

> The pulse in the floor of the snuffbox is the radial artery, lying on the scaphoid.', '{"0": "The cephalic vein begins over the snuffbox, in its **roof**. A vein has no pulse.\n\n**Would be correct if** the question asked which vein is seen **crossing the roof** of the snuffbox, often used for a cannula (the houseman''s vein).", "1": "The superficial branch of the radial nerve lies in the **roof** and supplies the skin over the back of the first web space. It does not pulsate.\n\n**Would be correct if** the question asked which nerve can be **felt rolling** over the extensor pollicis longus tendon, or is numbed by tight handcuffs.", "3": "The ulnar artery runs on the **medial** (little finger) side of the front of the wrist, not in the snuffbox.\n\n**Would be correct if** the question asked which artery is compressed in the **Allen test** on the medial side, or which runs through Guyon''s canal.", "4": "The princeps pollicis artery is a branch of the radial artery **in the palm**, after it has left the snuffbox and passed between the heads of the first dorsal interosseous. It supplies the thumb.\n\n**Would be correct if** the question asked which artery supplies the **two sides of the thumb**."}'),
  ('ANA-0015', 'Anatomy', 'Upper limb', 'Scapular anastomosis', 'hard', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'During surgery for a gunshot wound, the third part of the axillary artery has to be tied off proximal to the origin of the subscapular artery. The arm remains warm and well perfused afterwards. Which arteries carry blood around the block to keep the limb alive?', '["Anterior and posterior circumflex humeral arteries around the surgical neck", "Superior ulnar collateral artery joining the posterior ulnar recurrent artery", "Suprascapular artery joining the circumflex scapular artery around the scapula", "Lateral thoracic artery joining the thoracoacromial artery", "Deep palmar arch joining the superficial palmar arch"]', 2, 2, 'Around the scapula, branches of the **subclavian artery** link up with branches of the **axillary artery**. This is the **scapular anastomosis**.

## The route around a block
```flow
Subclavian artery, thyrocervical trunk
Suprascapular artery and dorsal scapular artery, around the scapula
Circumflex scapular artery
Subscapular artery
Third part of the axillary artery, beyond the tie, on to the arm
```

## Where a tie is safe
| Site of tie on the axillary artery | Collateral flow |
|---|---|
| **Before (proximal to) the subscapular artery** | **Yes**: blood reaches the subscapular artery backwards through the scapular anastomosis |
| Between the subscapular and the profunda brachii arteries | **No** good route: the limb is at risk |

> Ligate the axillary artery **above** the subscapular artery and the scapular anastomosis keeps the arm alive.', '{"0": "The circumflex humeral arteries link with each other around the surgical neck, but both arise from the **third part of the axillary artery** beyond the subscapular artery. They do not bridge a block from the subclavian side.\n\n**Would be correct if** the question asked which vessel runs with the **axillary nerve** through the quadrangular space and is at risk in a surgical neck fracture (the posterior circumflex humeral artery).", "1": "These vessels form the **anastomosis around the elbow**, linking the brachial artery with the ulnar artery.\n\n**Would be correct if** the brachial artery were tied off **below the profunda brachii** and the question asked how the forearm stays perfused.", "3": "Both arise from the axillary artery itself (lateral thoracic from the second part, thoracoacromial from the second part). They do not carry blood in from the subclavian artery.\n\n**Would be correct if** the question asked which arteries supply the **pectoral muscles** and the lateral part of the breast.", "4": "The palmar arches link the radial and ulnar arteries **in the hand**. They cannot help with a block in the axilla.\n\n**Would be correct if** the question asked why the hand stays perfused when the **radial artery** is used for a cannula or a coronary graft (checked with the Allen test)."}'),
  ('ANA-0016', 'Anatomy', 'Upper limb', 'Cubital fossa', 'easy', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A phlebotomist inserts a needle into the median cubital vein at the front of the elbow. The vein is separated from deeper structures by the bicipital aponeurosis. Which structure lies directly deep to the aponeurosis here and is protected by it?', '["Radial nerve", "Ulnar nerve", "Cephalic vein", "Brachial artery", "Tendon of brachioradialis"]', 3, 3, 'The **bicipital aponeurosis** is a sheet of tendon that runs from the biceps tendon medially into the deep fascia of the forearm. It lies between the **median cubital vein** (superficial) and the **brachial artery** and **median nerve** (deep).

## Contents of the cubital fossa, lateral to medial ("TAN")
| | Structure |
|---|---|
| **T** | Biceps **T**endon (most lateral) |
| **A** | Brachial **A**rtery (dividing into radial and ulnar arteries) |
| **N** | Median **N**erve (most medial) |

The radial nerve lies at the lateral edge, under brachioradialis. The ulnar nerve is **not** in the fossa: it passes behind the medial epicondyle.

> The aponeurosis stops the needle reaching the brachial artery beneath the vein.', '{"0": "The radial nerve lies at the **lateral** edge of the fossa, hidden under brachioradialis, not under the bicipital aponeurosis.\n\n**Would be correct if** the question asked which nerve lies **between brachialis and brachioradialis** in front of the lateral epicondyle.", "1": "The ulnar nerve passes **behind the medial epicondyle** (the funny bone), outside the cubital fossa.\n\n**Would be correct if** the question asked which nerve is injured by a fracture of the **medial epicondyle**.", "2": "The cephalic vein is a **superficial** vein on the lateral side, above the deep fascia. It is not protected by the aponeurosis.\n\n**Would be correct if** the question asked which superficial vein the median cubital vein **leaves** on the lateral side of the elbow.", "4": "Brachioradialis forms the **lateral border** of the cubital fossa; it lies nowhere near the aponeurosis.\n\n**Would be correct if** the question asked which muscle forms the **lateral boundary** of the cubital fossa (pronator teres forms the medial one)."}'),
  ('ANA-0017', 'Anatomy', 'Upper limb', 'Ulnar nerve: deep branch', 'hard', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 45-year-old golfer felt a sharp pain in the heel of his hand when his club struck the ground. X-ray shows a fracture of the hook of the hamate. A month later he has weak finger spreading and wasting between the metacarpals on the back of the hand, but sensation in the ring and little fingers is normal. Which nerve is affected?', '["Superficial branch of the ulnar nerve", "Ulnar nerve at the elbow", "Recurrent branch of the median nerve", "Deep branch of the ulnar nerve", "T1 nerve root"]', 3, 3, 'In the hand, the ulnar nerve divides beside the **pisiform** into:
- a **superficial branch**: mostly **sensory** to the little finger and half of the ring finger;
- a **deep branch**: **motor**, curving round the **hook of the hamate** to supply the hypothenar muscles, all the interossei, the medial two lumbricals and adductor pollicis.

A fracture of the hook of the hamate damages the **deep branch**, so the hand is weak but the skin feels normal.

## Ulnar nerve: level of injury
```flow
Weak small muscles of the hand
? Is sensation in the little finger lost? | No: deep (motor) branch at the hook of the hamate | Yes: ulnar nerve at Guyon''s canal or above
? Is the back of the medial hand numb, and is flexor carpi ulnaris weak? | Yes: lesion at or above the elbow | No: lesion at the wrist (Guyon''s canal)
```

> Hook of hamate fracture: motor loss, **normal** sensation = deep branch.', '{"0": "The superficial branch is mainly **sensory**. Its injury numbs the little finger and medial ring finger, with little or no weakness.\n\n**Would be correct if** he had **numbness of the little finger** with normal finger spreading.", "1": "A lesion at the elbow also weakens **flexor carpi ulnaris** and the medial half of flexor digitorum profundus, and numbs the **back** of the medial hand (dorsal branch) and the little finger.\n\n**Would be correct if** he had numbness of the little finger and the back of the medial hand after a **medial epicondyle fracture**.", "2": "The recurrent branch of the median nerve supplies the **thenar** muscles (abductor pollicis brevis, flexor pollicis brevis, opponens pollicis). Its loss weakens opposition, not finger spreading.\n\n**Would be correct if** he had a cut over the **thenar eminence** and could not oppose the thumb.", "4": "A T1 root lesion weakens all the small hand muscles, including the **thenar** muscles, and numbs the **medial forearm**; Horner''s syndrome may occur.\n\n**Would be correct if** he had wasting of all the small hand muscles with numbness of the **inner forearm**, as with a cervical rib or a Pancoast tumour."}'),
  ('ANA-0018', 'Anatomy', 'Upper limb', 'Thoracodorsal nerve', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'After axillary lymph node clearance for breast cancer, a 50-year-old woman notices she cannot push down on the arms of her chair to stand up, and her arm is weak when she pulls it backwards and inwards. There is no winging of the scapula. Which nerve was injured?', '["Long thoracic nerve", "Intercostobrachial nerve", "Thoracodorsal nerve", "Medial pectoral nerve", "Axillary nerve"]', 2, 2, 'The **thoracodorsal nerve** (C6, C7, C8, from the posterior cord) runs down the **posterior wall of the axilla** with the subscapular and thoracodorsal vessels to supply **latissimus dorsi**. It is at risk in axillary clearance.

## Latissimus dorsi
| Action | Daily task |
|---|---|
| **Extension** of the arm | Pulling backwards, rowing |
| **Adduction** | Pushing down on chair arms, climbing, swimming |
| **Medial rotation** | Hand behind the back |

## Nerves at risk in axillary clearance
| Nerve | Wall of axilla | Result |
|---|---|---|
| Long thoracic | Medial | **Winged scapula** |
| **Thoracodorsal** | Posterior | **Weak extension and adduction** (latissimus dorsi) |
| Intercostobrachial | Crosses the axilla | **Numb** inner upper arm (most common) |
| Medial and lateral pectoral | Anterior | Wasting of pectoral muscles |

> No winging, but weak pull-down and pull-back = thoracodorsal nerve.', '{"0": "Long thoracic nerve injury paralyses serratus anterior and causes **winging of the scapula** and difficulty raising the arm above the head. She has no winging.\n\n**Would be correct if** her **shoulder blade stuck out** when she pushed against a wall.", "1": "The intercostobrachial nerve is **sensory** (T2). It is often cut in axillary clearance, causing numbness of the inner upper arm, but it causes no weakness.\n\n**Would be correct if** she complained of a **numb patch on the inner side of her upper arm** and armpit.", "3": "The medial pectoral nerve supplies pectoralis minor and part of pectoralis major. Injury causes **wasting of the chest wall muscles** and weak adduction across the chest, not weak backward pulling.\n\n**Would be correct if** she had wasting of the **lower part of pectoralis major** after the operation.", "4": "Axillary nerve injury weakens **abduction** (deltoid) and numbs the skin over the lower deltoid. It is not usually at risk in axillary clearance.\n\n**Would be correct if** she could not **lift the arm sideways** beyond 15 degrees and had a numb patch over the deltoid."}'),
  ('ANA-0019', 'Anatomy', 'Upper limb', 'Carpal tunnel syndrome', 'moderate', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 38-year-old woman who works as a tailor in Faisalabad has had tingling and numbness in her right thumb, index and middle fingers for 3 months, worse at night. Examination shows weakness of thumb abduction. Sensation over the skin of the thenar eminence is normal. Why is the thenar skin spared?', '["It is supplied by the superficial branch of the radial nerve", "It is supplied by the lateral cutaneous nerve of the forearm", "Its sensory branch runs inside the carpal tunnel but deep to the tendons", "Its sensory branch leaves the median nerve before the carpal tunnel", "It is supplied by the recurrent (motor) branch of the median nerve"]', 3, 3, 'This is **carpal tunnel syndrome**: the median nerve is squeezed under the flexor retinaculum.

The skin over the thenar eminence is supplied by the **palmar cutaneous branch** of the median nerve. That branch leaves the main nerve in the forearm, a few centimetres above the wrist, and passes **over** the flexor retinaculum, not through the tunnel. So it escapes the compression, and the thenar skin keeps normal feeling.

## What passes through the carpal tunnel
| Through the tunnel | Over the tunnel (spared) |
|---|---|
| Median nerve (main trunk) | Palmar cutaneous branch of median nerve |
| 4 tendons of flexor digitorum superficialis | Ulnar nerve and artery (in Guyon''s canal) |
| 4 tendons of flexor digitorum profundus | Palmaris longus tendon |
| Tendon of flexor pollicis longus | |

```flow
Tingling in the thumb, index and middle fingers
? Is the skin of the thenar eminence numb too? | No: carpal tunnel syndrome (compression at the wrist) | Yes: think of a higher lesion (forearm, elbow or C6-C7 root)
```

> Normal thenar skin with numb fingers points to the **wrist**. Numb thenar skin points **above** the wrist.', '{"0": "The superficial branch of the radial nerve supplies the skin on the **back** of the hand over the first web space, not the front of the thenar eminence.\n\n**Would be correct if** the question asked which nerve supplies the **dorsum** of the first web space (the anatomical snuffbox area), which goes numb when a tight watch strap or handcuff presses on that nerve at the wrist.", "1": "The lateral cutaneous nerve of the forearm (from the musculocutaneous nerve) stops at the wrist on the lateral forearm. It does not reach the thenar eminence in the usual pattern.\n\n**Would be correct if** the numbness were on the **lateral side of the forearm**, as after injury near the elbow at a cubital fossa drip site.", "2": "If the branch ran inside the tunnel, it would be compressed too and the thenar skin would go numb. The fact that the skin is spared shows the branch is **outside** the tunnel.\n\n**Would be correct if** this described the **main median nerve**, which does run through the tunnel, superficial to the flexor tendons.", "4": "The recurrent branch is a **motor** branch. It supplies the thenar muscles (abductor pollicis brevis, flexor pollicis brevis, opponens pollicis), which is why thumb abduction is weak. It carries no skin sensation.\n\n**Would be correct if** the question asked which branch explains the **weak thumb abduction** and thenar wasting, or which nerve is at risk from a cut over the thenar eminence."}'),
  ('ANA-0020', 'Anatomy', 'Upper limb', 'Surgical neck of humerus', 'easy', 'BRS Gross Anatomy Ch. 2; Moore Clinically Oriented Anatomy; BD Chaurasia Vol. 1 (upper limb)', 'A 67-year-old woman falls on her outstretched arm. X-ray shows a fracture through the surgical neck of the humerus. Six weeks later she cannot lift her arm sideways beyond about 15 degrees, and there is a patch of numb skin over the lower part of the deltoid. Which nerve was injured?', '["Radial nerve", "Suprascapular nerve", "Musculocutaneous nerve", "Long thoracic nerve", "Axillary nerve"]', 0, 4, 'The **axillary nerve** (C5, C6) winds round the **surgical neck** of the humerus with the posterior circumflex humeral artery, after passing through the **quadrangular space**. A fracture here can injure it.

## What the axillary nerve does
| Part | Supplies | Loss after injury |
|---|---|---|
| Motor | Deltoid, teres minor | Weak abduction from about 15 to 90 degrees; flattened shoulder |
| Sensory (upper lateral cutaneous nerve of arm) | Skin over the lower deltoid ("regimental badge" area) | Numb patch there |

The first 15 degrees of abduction are started by **supraspinatus**, which is why she can still lift the arm a little.

## Fracture site and nerve at risk
| Humerus fracture | Nerve at risk |
|---|---|
| Surgical neck | **Axillary** |
| Mid-shaft (radial groove) | Radial |
| Supracondylar | Median (and brachial artery) |
| Medial epicondyle | Ulnar |

> Shoulder bone, shoulder nerve: surgical neck goes with axillary.', '{"0": "The radial nerve lies in the **radial groove** on the back of the mid-shaft, below the surgical neck. Its injury causes **wrist drop** and numbness on the back of the hand, not weak shoulder abduction.\n\n**Would be correct if** the fracture were through the **mid-shaft** of the humerus and she could not extend her wrist.", "1": "The suprascapular nerve supplies supraspinatus and infraspinatus. Injury makes it hard to **start** abduction (first 15 degrees) and weakens lateral rotation. It has no skin branch over the deltoid.\n\n**Would be correct if** she could not begin abduction at all, for example after a fracture of the **scapular notch** or a heavy pack strap over the shoulder.", "2": "The musculocutaneous nerve supplies biceps, brachialis and coracobrachialis, and the skin of the lateral forearm. Injury weakens **elbow flexion** and supination.\n\n**Would be correct if** she had weak elbow flexion with numbness on the **lateral forearm**.", "3": "The long thoracic nerve supplies serratus anterior. Injury causes a **winged scapula** and trouble raising the arm above the head, with no numb skin.\n\n**Would be correct if** her scapula stood out from the chest wall when she pushed against a wall, as can follow **mastectomy with axillary clearance**."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Anatomy', 'Upper limb'
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'ANA-0001' AND 'ANA-0020';

INSERT INTO question_counters (prefix, n) VALUES ('ANA', 20) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 20);
