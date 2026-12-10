-- PGET Paper II and FCPS Part 1: Medicine, Neurology, 20 questions (MED-0341 to MED-0360).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0341', 'Medicine', 'Neurology', 'Anticoagulant-associated intracerebral haemorrhage', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 74-year-old man on warfarin for AF has sudden left hemiparesis and drowsiness. CT shows a right basal ganglia haemorrhage. INR is 3.4 and BP 196/104 mmHg. What is the most important immediate treatment?', '["IV alteplase", "Reverse warfarin with prothrombin complex concentrate and IV vitamin K, and lower systolic BP towards 140", "Aspirin 300 mg", "Fresh frozen plasma alone and wait for the INR", "Continue warfarin and give mannitol"]', 1, 1, '## Intracerebral haemorrhage (ICH)

```flow
CT: haemorrhage -> NO thrombolysis, NO antiplatelets
 -> on WARFARIN -> PROTHROMBIN COMPLEX CONCENTRATE + IV VITAMIN K 5 to 10 mg
 -> on dabigatran -> idarucizumab; on apixaban/rivaroxaban -> andexanet or PCC
 -> BP: if systolic 150 to 220, lower to about 140 within 1 h (avoid over 70 drop)
 -> neurosurgical referral: cerebellar haematoma over 3 cm, hydrocephalus
```

Hypertensive ICH sites: basal ganglia (putamen), thalamus, pons, cerebellum (Charcot-Bouchard microaneurysms). Lobar ICH in the elderly: amyloid angiopathy.

> Key point: warfarin-related ICH needs immediate reversal with PCC plus IV vitamin K, with careful BP lowering.', '{"0": "Thrombolysis in a haemorrhage would be catastrophic.\n\n**Would be correct if** CT showed no bleed in an ischaemic stroke within 4.5 hours, with INR 1.7 or less.", "2": "Antiplatelets worsen bleeding.\n\n**Would be correct if** this were an ischaemic stroke with haemorrhage excluded and no thrombolysis given.", "3": "FFP is slower, needs large volumes and is less effective than PCC.\n\n**Would be correct if** PCC were unavailable.", "4": "Continuing warfarin lets the haematoma expand.\n\n**Would be correct if** the question were about a mechanical valve patient with a minor nosebleed and INR in range."}'),
  ('MED-0342', 'Medicine', 'Neurology', 'Carotid endarterectomy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 66-year-old man had 20 minutes of right arm weakness and expressive dysphasia 3 days ago, now fully resolved. Carotid Doppler shows 75% stenosis of the left internal carotid artery (NASCET) and 30% on the right. He is fit for surgery. What is the best management in addition to medical therapy?', '["Right carotid endarterectomy", "Endarterectomy only if a second TIA occurs", "Warfarin instead of antiplatelets", "No surgery; stenosis under 80% is managed medically", "Left carotid endarterectomy within 2 weeks"]', 0, 4, '## Carotid stenosis after TIA or minor stroke

```flow
Symptomatic carotid stenosis (territory matches symptoms)
 -> 50 to 99% (NASCET) -> CAROTID ENDARTERECTOMY within 2 WEEKS
    (benefit falls quickly with delay)
 -> under 50% -> best medical therapy
 -> occluded (100%) -> no surgery
Best medical therapy: clopidogrel, high-intensity statin, BP control, stop smoking
```

Left carotid territory: right-sided weakness and language (dominant hemisphere).

> Key point: symptomatic 50 to 99% carotid stenosis should have endarterectomy within 2 weeks.', '{"0": "The right carotid is not the symptomatic side and is only 30% narrowed.\n\n**Would be correct if** he had LEFT arm weakness with a 75% RIGHT stenosis.", "1": "Waiting risks a disabling stroke, which is highest in the first days.\n\n**Would be correct if** he had an ASYMPTOMATIC stenosis being watched.", "2": "Warfarin is for cardioembolic sources such as AF, not carotid atheroma.\n\n**Would be correct if** his TIA were caused by AF.", "3": "The surgical threshold for symptomatic disease is 50%, not 80%.\n\n**Would be correct if** his stenosis were under 50%."}'),
  ('MED-0343', 'Medicine', 'Neurology', 'Chronic subdural haematoma', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'An 81-year-old man with alcohol use disorder on apixaban has 3 weeks of fluctuating confusion, headache and mild left-sided weakness. His family remember a minor fall a month ago. What is the most likely CT finding?', '["Biconvex (lens-shaped) hyperdense collection limited by sutures", "Blood in the basal cisterns", "Ring-enhancing lesion", "Normal CT with enlarged ventricles", "Crescent-shaped hypodense collection over the right hemisphere"]', 0, 4, '## Subdural versus extradural

| | Subdural | Extradural |
|---|---|---|
| Vessel | Bridging VEINS | Middle meningeal ARTERY |
| Shape | CRESCENT, crosses sutures | BICONVEX (lens), limited by sutures |
| Typical | Elderly, alcohol, anticoagulants, minor fall | Young, temporal fracture, lucid interval |
| Chronic | Weeks: fluctuating confusion, HYPODENSE | Acute, rapid deterioration |

```flow
Chronic SDH -> reverse anticoagulation
 -> symptomatic/large -> burr-hole drainage
 -> small, mild -> observe
```

> Key point: fluctuating confusion weeks after a minor fall in an older anticoagulated patient = chronic subdural haematoma (crescent, hypodense).', '{"0": "A biconvex collection is an extradural haematoma, usually acute after a skull fracture.\n\n**Would be correct if** a young man had a temporal blow, a lucid interval then rapid decline.", "1": "Blood in the basal cisterns suggests subarachnoid haemorrhage.\n\n**Would be correct if** he had a sudden thunderclap headache.", "2": "Ring-enhancing lesions suggest abscess, toxoplasma or tumour.\n\n**Would be correct if** he had HIV with focal signs and fever.", "3": "Enlarged ventricles with a normal brain suggest normal pressure hydrocephalus.\n\n**Would be correct if** he had gait apraxia, urinary incontinence and dementia."}'),
  ('MED-0344', 'Medicine', 'Neurology', 'Stroke secondary prevention', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 64-year-old woman has recovered well from an ischaemic stroke in the left middle cerebral artery territory. She is in sinus rhythm on 24-hour ECG, carotid Doppler shows less than 30% stenosis, and she was given aspirin 300 mg for 2 weeks. What long-term antithrombotic is recommended?', '["Aspirin plus clopidogrel lifelong", "Warfarin", "No antithrombotic", "Clopidogrel 75 mg daily", "Apixaban"]', 3, 3, '## After an ischaemic stroke (non-cardioembolic)

```flow
Acute: aspirin 300 mg for 2 weeks (after excluding bleed / 24 h after lysis)
 -> long-term: CLOPIDOGREL 75 mg
    (alternative: aspirin + modified-release dipyridamole)
 -> high-intensity statin (atorvastatin 20 to 80 mg)
 -> BP target under 130/80
 -> AF -> anticoagulate (DOAC), usually from day 2 to 14 depending on size
Minor stroke/high-risk TIA: aspirin + clopidogrel for 21 days only
```

> Key point: after a non-cardioembolic ischaemic stroke, long-term clopidogrel monotherapy is recommended.', '{"0": "Long-term dual antiplatelets increase bleeding without extra benefit.\n\n**Would be correct if** she had a minor stroke or high-risk TIA, for the first 21 days only.", "1": "Warfarin is not better than antiplatelets in sinus rhythm and bleeds more.\n\n**Would be correct if** she had AF with a contraindication to DOACs, or a mechanical heart valve.", "2": "She needs antithrombotic therapy to prevent recurrence.\n\n**Would be correct if** she had a haemorrhagic stroke.", "4": "DOACs are for cardioembolic strokes such as AF.\n\n**Would be correct if** monitoring had found paroxysmal AF."}'),
  ('MED-0345', 'Medicine', 'Neurology', 'Cauda equina syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 42-year-old man with known lumbar disc disease has 1 day of worsening bilateral sciatica, numbness around the anus and perineum, and difficulty starting urination. Post-void bladder scan shows 600 mL. Anal tone is reduced. What is the next step?', '["Physiotherapy and analgesia; review in 6 weeks", "Outpatient MRI within 2 weeks", "Emergency MRI of the lumbosacral spine and urgent spinal surgical referral", "Lumbar puncture", "Epidural steroid injection"]', 2, 2, '## Cauda equina syndrome

```flow
Central lumbar disc prolapse (L4/5, L5/S1), tumour, abscess, haematoma
 -> RED FLAGS: bilateral sciatica, SADDLE ANAESTHESIA,
    URINARY RETENTION (painless) or incontinence, faecal incontinence,
    reduced anal tone, sexual dysfunction
 -> EMERGENCY MRI (same day)
 -> URGENT SURGICAL DECOMPRESSION (ideally within 48 h, earlier is better)
```

Delay to surgery after retention starts worsens long-term bladder outcome.

> Key point: saddle anaesthesia with urinary retention and bilateral sciatica is cauda equina syndrome: emergency MRI and decompression.', '{"0": "Conservative care risks permanent bladder, bowel and sexual dysfunction.\n\n**Would be correct if** he had simple unilateral sciatica without red flags.", "1": "Two weeks is far too late.\n\n**Would be correct if** he had persistent radicular pain after 6 weeks of conservative care, with no red flags.", "3": "LP has no role and is hazardous here.\n\n**Would be correct if** he had suspected meningitis or Guillain-Barre syndrome.", "4": "Epidural injection is for radicular pain without compression emergencies.\n\n**Would be correct if** he had persistent unilateral radicular pain without neurological deficit."}'),
  ('MED-0346', 'Medicine', 'Neurology', 'First unprovoked seizure', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old man who drives for work had a witnessed generalised tonic-clonic seizure lasting 2 minutes, with tongue biting. He has fully recovered, examination is normal and blood glucose, sodium and calcium are normal. There is no alcohol or drug history. What is the best advice and plan?', '["Refer to a first-seizure clinic for EEG and MRI, and stop driving until cleared", "Start sodium valproate today and continue driving", "No investigation needed after a single seizure", "Lumbar puncture today", "Admit for prolonged video-EEG telemetry"]', 0, 0, '## First seizure

```flow
Exclude provoked causes: glucose, Na, Ca, alcohol/drug withdrawal,
 head injury, infection
 -> ECG (exclude cardiac syncope, long QT)
 -> specialist review within 2 weeks: EEG, MRI brain
 -> treatment usually NOT started after a single seizure
    unless high recurrence risk (structural lesion, epileptiform EEG)
 -> DRIVING: stop and inform the licensing authority
    (UK Group 1: 6 months after first unprovoked seizure;
     Group 2 commercial: 5 years off medication)
```

> Key point: after a first unprovoked seizure, arrange specialist assessment with EEG and MRI and stop driving.', '{"1": "Valproate is usually not started after one seizure and is avoided in many groups; he must not drive.\n\n**Would be correct if** he had recurrent generalised seizures and was a man not planning to father children (valproate now also restricted in men).", "2": "A first seizure needs EEG and MRI to look for a cause and estimate recurrence risk.\n\n**Would be correct if** the event were simple vasovagal syncope with a typical trigger and normal ECG.", "3": "LP is only for suspected infection or SAH.\n\n**Would be correct if** he had fever, neck stiffness or confusion persisting after the seizure.", "4": "Video telemetry is a specialist test for frequent events of uncertain nature, not a first step after one clear seizure.\n\n**Would be correct if** he had frequent attacks and it was unclear whether they were epileptic or dissociative (non-epileptic) seizures."}'),
  ('MED-0347', 'Medicine', 'Neurology', 'Childhood absence epilepsy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 7-year-old girl has many brief daily episodes where she stares blankly for 5 to 10 seconds, then carries on as normal. Her teacher thinks she daydreams. Hyperventilation in clinic provokes an episode, and EEG shows 3 Hz spike-and-wave discharges. What is the first-line drug?', '["Carbamazepine", "Ethosuximide", "Phenytoin", "Gabapentin", "Vigabatrin"]', 1, 1, '## Antiepileptic choice by seizure type

| Seizure type | First-line | Avoid |
|---|---|---|
| ABSENCE | ETHOSUXIMIDE (or valproate) | CARBAMAZEPINE, phenytoin, gabapentin |
| Generalised tonic-clonic | Valproate (males), lamotrigine/levetiracetam (females) | - |
| Myoclonic (JME) | Valproate / levetiracetam | Carbamazepine, lamotrigine may worsen |
| FOCAL | Lamotrigine or levetiracetam (carbamazepine) | - |
| Infantile spasms | Steroids, vigabatrin | - |

3 Hz spike-and-wave, provoked by hyperventilation, most children grow out of it.

> Key point: childhood absence epilepsy is treated with ethosuximide; carbamazepine makes absences worse.', '{"0": "Carbamazepine (sodium-channel blocker) worsens absence and myoclonic seizures.\n\n**Would be correct if** she had focal seizures.", "2": "Phenytoin worsens absences and has a narrow therapeutic range.\n\n**Would be correct if** she were in status epilepticus after benzodiazepines (or fosphenytoin).", "3": "Gabapentin can worsen generalised seizures and is used mainly for neuropathic pain.\n\n**Would be correct if** an adult had painful diabetic neuropathy.", "4": "Vigabatrin is for infantile spasms (especially tuberous sclerosis) and can worsen absences.\n\n**Would be correct if** an infant had clusters of flexor spasms with hypsarrhythmia."}'),
  ('MED-0348', 'Medicine', 'Neurology', 'Juvenile myoclonic epilepsy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 17-year-old girl has jerks of her arms in the morning, often dropping her teacup, and had a tonic-clonic seizure after a late night out. EEG shows generalised polyspike-and-wave discharges. She is sexually active and does not plan pregnancy soon. What is the best drug?', '["Levetiracetam", "Sodium valproate", "Carbamazepine", "Phenytoin", "Ethosuximide alone"]', 0, 0, '## Juvenile myoclonic epilepsy (JME)

```flow
Teenager -> MORNING MYOCLONIC JERKS (drops things)
 -> + generalised tonic-clonic seizures (sleep deprivation, alcohol)
 -> +/- absences
 -> EEG: generalised polyspike and wave, photosensitivity
 -> lifelong treatment usually needed
 -> valproate is most effective BUT teratogenic (neural tube, IQ, autism)
    -> girls/women who could become pregnant: LEVETIRACETAM (or lamotrigine)
 -> avoid carbamazepine, phenytoin (worsen myoclonus)
```

> Key point: JME in a girl of childbearing potential is treated with levetiracetam rather than valproate.', '{"1": "Valproate is highly teratogenic and must not be used in females of childbearing potential unless nothing else works, under a pregnancy prevention programme.\n\n**Would be correct if** the patient were a boy whose JME was not controlled by levetiracetam (with specialist consent).", "2": "Carbamazepine worsens myoclonic and absence seizures.\n\n**Would be correct if** she had focal epilepsy.", "3": "Phenytoin worsens myoclonic seizures and is teratogenic.\n\n**Would be correct if** she needed second-line treatment in convulsive status epilepticus.", "4": "Ethosuximide controls absences only, not myoclonic or tonic-clonic seizures.\n\n**Would be correct if** she had childhood absence epilepsy alone."}'),
  ('MED-0349', 'Medicine', 'Neurology', 'Focal epilepsy first-line drug', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old woman has recurrent episodes of a rising epigastric sensation, a smell of burning rubber and lip-smacking, followed by confusion. MRI shows left hippocampal sclerosis. She is on the combined oral contraceptive pill. Which drug is most appropriate first-line?', '["Ethosuximide", "Sodium valproate", "Lamotrigine (with contraception reviewed)", "Vigabatrin", "Phenobarbital"]', 2, 2, '## Focal (temporal lobe) epilepsy

```flow
Aura: rising epigastric sensation, deja vu, olfactory/gustatory hallucinations
 -> impaired awareness, automatisms (lip-smacking, fumbling)
 -> MRI: mesial temporal (hippocampal) sclerosis
 -> first-line: LAMOTRIGINE or LEVETIRACETAM
 -> drug-resistant -> epilepsy surgery (temporal lobectomy)
```

Interactions: the combined pill LOWERS lamotrigine levels; enzyme inducers (carbamazepine, phenytoin, topiramate) make the pill fail. An IUD or depot is often advised.

> Key point: focal epilepsy is treated first with lamotrigine or levetiracetam; check contraceptive interactions.', '{"0": "Ethosuximide treats absence seizures only.\n\n**Would be correct if** a child had typical absences with 3 Hz spike-and-wave.", "1": "Valproate is less effective for focal seizures and teratogenic in women of childbearing potential.\n\n**Would be correct if** a man had generalised epilepsy not controlled by other drugs.", "3": "Vigabatrin causes visual field loss and is for infantile spasms.\n\n**Would be correct if** an infant with tuberous sclerosis had infantile spasms.", "4": "Phenobarbital is sedating and an enzyme inducer; used where resources are limited.\n\n**Would be correct if** she were in status epilepticus not responding to first- and second-line drugs, or no other drug were available."}'),
  ('MED-0350', 'Medicine', 'Neurology', 'Trigeminal neuralgia', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old woman has sudden electric-shock pains in the right cheek and jaw lasting seconds, triggered by chewing, brushing her teeth and cold wind. Between attacks she is pain-free, and neurological examination is normal. What is the first-line treatment?', '["Amitriptyline", "Prednisolone", "Carbamazepine", "Sumatriptan", "High-flow oxygen"]', 2, 2, '## Trigeminal neuralgia

```flow
Over 50, usually V2/V3, UNILATERAL
 -> paroxysms of electric-shock pain, seconds to 2 min
 -> triggers: touch, chewing, talking, wind
 -> usually vascular compression of the nerve root (superior cerebellar artery)
 -> FIRST-LINE: CARBAMAZEPINE
 -> refer if: under 40, sensory loss, bilateral, deafness, optic neuritis
    (think MS, tumour) -> MRI
 -> refractory: microvascular decompression, ablation
```

> Key point: carbamazepine is first-line for trigeminal neuralgia; atypical features need MRI.', '{"0": "Amitriptyline helps chronic neuropathic pain but not the brief paroxysms of trigeminal neuralgia.\n\n**Would be correct if** she had postherpetic neuralgia or painful diabetic neuropathy.", "1": "Steroids are not used for trigeminal neuralgia.\n\n**Would be correct if** she had giant cell arteritis with jaw claudication and high ESR.", "3": "Triptans treat migraine and cluster attacks.\n\n**Would be correct if** she had throbbing unilateral headaches lasting hours with nausea and photophobia.", "4": "Oxygen is used for acute cluster headache.\n\n**Would be correct if** a man had nightly 45-minute orbital pain with tearing and a red eye."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0351', 'Medicine', 'Neurology', 'Lambert-Eaton myasthenic syndrome', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old smoker has 3 months of proximal leg weakness and a dry mouth. Reflexes are reduced but become brisker after 10 seconds of sustained contraction. Ptosis is mild. Nerve conduction shows a small compound muscle action potential that increases markedly after brief exercise. Which antibody is most likely?', '["Antibodies against presynaptic P/Q-type voltage-gated calcium channels", "Antibodies against the acetylcholine receptor", "Anti-MuSK antibodies", "Anti-GQ1b antibodies", "Anti-Hu antibodies"]', 0, 0, '## Myasthenia gravis versus Lambert-Eaton

| | Myasthenia gravis | LEMS |
|---|---|---|
| Target | Postsynaptic ACh RECEPTOR | PRESYNAPTIC voltage-gated CALCIUM channel |
| Weakness | Ocular, bulbar; fatigues with use | PROXIMAL LEGS; improves briefly with use |
| Reflexes | Normal | REDUCED, potentiate after exercise |
| Autonomic | No | Dry mouth, constipation, impotence |
| EMG | Decrement on repetitive stimulation | INCREMENT after exercise/high-rate stimulation |
| Associations | Thymoma | SMALL CELL LUNG CANCER (about 50%) |

Treat the cancer; 3,4-diaminopyridine (amifampridine).

> Key point: proximal weakness, autonomic symptoms and post-exercise facilitation in a smoker = LEMS; look for small cell lung cancer.', '{"1": "AChR antibodies cause myasthenia gravis, with fatigable ocular weakness and normal reflexes.\n\n**Would be correct if** she had fatigable ptosis and diplopia worse in the evening with decrement on EMG.", "2": "Anti-MuSK antibodies cause seronegative-for-AChR myasthenia with bulbar involvement.\n\n**Would be correct if** she had prominent bulbar and neck weakness with negative AChR antibodies.", "3": "Anti-GQ1b is the antibody of Miller Fisher syndrome.\n\n**Would be correct if** she had ophthalmoplegia, ataxia and areflexia after an infection.", "4": "Anti-Hu causes paraneoplastic sensory neuronopathy or encephalomyelitis with small cell cancer.\n\n**Would be correct if** she had severe sensory ataxia and loss of joint position sense."}'),
  ('MED-0352', 'Medicine', 'Neurology', 'Common peroneal (fibular) nerve palsy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man woke after sitting cross-legged for hours at a long religious gathering with a right foot drop. He cannot dorsiflex or evert the foot, and has numbness over the dorsum of the foot. Inversion and ankle jerk are normal. Where is the lesion?', '["Common peroneal nerve at the neck of the fibula", "L5 nerve root", "Sciatic nerve in the buttock", "Tibial nerve", "Femoral nerve"]', 0, 0, '## Foot drop: where is the lesion?

| Lesion | Dorsiflexion | Eversion | INVERSION | Ankle jerk |
|---|---|---|---|---|
| COMMON PERONEAL (fibular neck) | Weak | Weak | NORMAL (tibial) | Normal |
| L5 ROOT | Weak | Weak | WEAK (tibialis posterior) | Normal |
| Sciatic | Weak | Weak | Weak | Reduced; hamstrings weak |

Causes of peroneal palsy: crossed legs, tight plaster casts, fibular fracture, weight loss, prolonged squatting or kneeling.

> Key point: foot drop with weak eversion but normal inversion = common peroneal nerve palsy at the fibular neck.', '{"1": "An L5 root lesion also weakens inversion (tibialis posterior) and often causes back pain.\n\n**Would be correct if** he had back pain with weak dorsiflexion, eversion AND inversion.", "2": "A sciatic lesion also weakens hamstrings and plantar flexion, and may reduce the ankle jerk.\n\n**Would be correct if** he had an IM injection in the buttock or a posterior hip dislocation.", "3": "The tibial nerve supplies plantar flexion and inversion, which are normal.\n\n**Would be correct if** he could not stand on tiptoe and had sole numbness.", "4": "The femoral nerve supplies knee extension and the front of the thigh.\n\n**Would be correct if** he had weak knee extension with a lost knee jerk."}'),
  ('MED-0353', 'Medicine', 'Neurology', 'Myotonic dystrophy', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old man cannot let go of a handshake quickly. He has frontal balding, bilateral ptosis, wasting of the temporalis and sternocleidomastoid muscles, and early cataracts. His ECG shows first-degree heart block. His father had similar features but milder, and his son is more severely affected. What is the genetic basis?', '["Dystrophin deletion on the X chromosome", "SMN1 deletion", "CTG trinucleotide repeat expansion in DMPK (autosomal dominant, with anticipation)", "CAG repeat in the huntingtin gene", "Mitochondrial DNA mutation"]', 2, 2, '## Myotonic dystrophy type 1

```flow
CTG repeat in DMPK (chromosome 19), autosomal DOMINANT
 -> ANTICIPATION (worse, earlier in later generations; maternal -> congenital form)
 -> MYOTONIA (slow relaxation: grip, percussion)
 -> DISTAL weakness, facial weakness, ptosis, temporal wasting ("hatchet face")
 -> frontal balding, CATARACTS, testicular atrophy, diabetes
 -> CARDIAC conduction block (sudden death) -> yearly ECG, pacemaker
```

> Key point: myotonia, ptosis, frontal balding, cataracts and heart block with anticipation = myotonic dystrophy (CTG repeat).', '{"0": "Dystrophin defects cause Duchenne/Becker, X-linked, with proximal weakness and no myotonia.\n\n**Would be correct if** a boy had a Gowers sign, calf pseudohypertrophy and very high CK.", "1": "SMN1 deletion causes spinal muscular atrophy, with floppy weakness and no myotonia.\n\n**Would be correct if** an infant had profound hypotonia, tongue fasciculations and areflexia.", "3": "CAG repeats in huntingtin cause Huntington disease (chorea, dementia).\n\n**Would be correct if** he had chorea, psychiatric change and a family history of dementia.", "4": "Mitochondrial disorders are maternally inherited, without myotonia.\n\n**Would be correct if** he had ptosis, ophthalmoplegia and ragged red fibres passed down through his mother."}'),
  ('MED-0354', 'Medicine', 'Neurology', 'Essential tremor', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 52-year-old teacher has a bilateral tremor of both hands when holding a cup or writing, present for years and worse with stress. A small amount of alcohol improves it. Her father had the same. There is no rigidity or bradykinesia, and the tremor disappears at rest. What is the first-line treatment?', '["Levodopa", "Haloperidol", "Ropinirole", "Propranolol", "Benzhexol (trihexyphenidyl)"]', 3, 3, '## Essential versus parkinsonian tremor

| | Essential tremor | Parkinson disease |
|---|---|---|
| Type | POSTURAL/ACTION | REST (pill-rolling) |
| Side | Bilateral, symmetric | Asymmetric |
| Head/voice | Often | Rare (jaw) |
| Alcohol | IMPROVES | No effect |
| Family history | Often (AD) | Usually sporadic |
| Other signs | None | Rigidity, bradykinesia |

First-line: PROPRANOLOL or PRIMIDONE; refractory: deep brain stimulation (thalamus).

> Key point: a bilateral action tremor that improves with alcohol and runs in families is essential tremor; treat with propranolol or primidone.', '{"0": "Levodopa treats Parkinson disease, not essential tremor.\n\n**Would be correct if** she had asymmetric rest tremor, rigidity and bradykinesia.", "1": "Haloperidol causes, rather than treats, tremor and parkinsonism.\n\n**Would be correct if** she had acute psychosis or Huntington chorea needing control.", "2": "Dopamine agonists treat Parkinson disease and restless legs.\n\n**Would be correct if** she had restless legs syndrome not controlled by iron.", "4": "Anticholinergics help rest tremor in young Parkinson patients and cause confusion.\n\n**Would be correct if** a young patient had tremor-dominant Parkinson disease or acute dystonia from an antipsychotic."}'),
  ('MED-0355', 'Medicine', 'Neurology', 'Drug-induced parkinsonism', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old woman developed slowness, shuffling gait and bilateral symmetrical rigidity over 6 weeks. She was started on metoclopramide for nausea 2 months ago and has been taking prochlorperazine for dizziness. There is no tremor at rest. What is the best first step?', '["Start levodopa-carbidopa", "Start rasagiline", "DaT scan immediately and start a dopamine agonist", "Stop metoclopramide and prochlorperazine and review in a few weeks", "Add haloperidol for agitation"]', 3, 3, '## Drug-induced parkinsonism

```flow
Dopamine D2 blockers: antipsychotics, METOCLOPRAMIDE, PROCHLORPERAZINE,
 also valproate, calcium channel blockers (flunarizine, cinnarizine)
 -> SYMMETRICAL bradykinesia and rigidity, little rest tremor
 -> STOP the drug -> improves over weeks to months
 -> DaT scan NORMAL (presynaptic neurons intact) if diagnosis unclear
Nausea alternative without D2 blockade at the brain: domperidone
```

> Key point: symmetrical parkinsonism after dopamine blockers improves when the culprit drug is stopped.', '{"0": "Levodopa is not first-line here; the cause is reversible.\n\n**Would be correct if** she had idiopathic Parkinson disease affecting her daily life.", "1": "MAO-B inhibitors are for idiopathic Parkinson disease.\n\n**Would be correct if** she had early idiopathic Parkinson disease with mild symptoms.", "2": "Stopping the drugs comes first; a DaT scan is for uncertain cases.\n\n**Would be correct if** symptoms persisted months after stopping the drugs, raising the question of underlying Parkinson disease.", "4": "Haloperidol is another D2 blocker and would worsen the parkinsonism.\n\n**Would be correct if** she had delirium with dangerous agitation and no parkinsonism (short-term, lowest dose)."}'),
  ('MED-0356', 'Medicine', 'Neurology', 'Alzheimer disease treatment', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 76-year-old woman has 2 years of gradually worsening memory for recent events, getting lost in familiar places and repeating questions. MMSE is 20/30. Bloods (B12, thyroid, calcium) are normal and MRI shows bilateral hippocampal atrophy. ECG shows sinus rhythm at 72/min. What is the first-line drug?', '["Memantine as first-line monotherapy", "Donepezil", "Risperidone", "Levodopa", "Diazepam at night"]', 1, 1, '## Alzheimer disease

```flow
Insidious memory loss (episodic) -> language, visuospatial, executive
 -> MRI: medial temporal / hippocampal atrophy
 -> exclude reversible causes (B12, thyroid, depression, NPH, subdural)
 -> MILD to MODERATE (MMSE 10 to 26): ACETYLCHOLINESTERASE INHIBITOR
    (donepezil, rivastigmine, galantamine)
 -> MODERATE (AChEI not tolerated) or SEVERE: MEMANTINE (NMDA antagonist)
 -> AChEI side effects: bradycardia, heart block, GI upset, vivid dreams
```

> Key point: mild to moderate Alzheimer disease is treated first with an acetylcholinesterase inhibitor such as donepezil.', '{"0": "Memantine is for severe disease or when AChE inhibitors are not tolerated.\n\n**Would be correct if** her MMSE were 8, or she had heart block preventing AChE inhibitor use.", "2": "Antipsychotics raise stroke and death risk in dementia and do not treat memory loss.\n\n**Would be correct if** she had severe distressing psychosis or aggression with risk of harm, after non-drug measures failed (short course).", "3": "Levodopa treats Parkinson disease, not memory loss.\n\n**Would be correct if** she had idiopathic Parkinson disease with motor disability.", "4": "Benzodiazepines worsen confusion and falls in dementia.\n\n**Would be correct if** she had alcohol withdrawal needing a short reducing regimen."}'),
  ('MED-0357', 'Medicine', 'Neurology', 'Dementia with Lewy bodies', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 72-year-old man has fluctuating confusion, vivid visual hallucinations of small animals, and acts out his dreams at night. On examination he has mild symmetrical rigidity and bradykinesia. He becomes agitated in hospital. Which drug must be avoided?', '["Rivastigmine", "Haloperidol", "Donepezil", "Paracetamol", "Melatonin"]', 1, 1, '## Dementia with Lewy bodies (DLB)

```flow
Cortical alpha-synuclein (Lewy bodies)
 -> core features: FLUCTUATING cognition, VISUAL HALLUCINATIONS,
    REM SLEEP BEHAVIOUR DISORDER, PARKINSONISM
 -> dementia BEFORE or within 1 year of parkinsonism
    (later = Parkinson disease dementia)
 -> DaT scan reduced uptake
 -> treat: AChE inhibitors (rivastigmine, donepezil)
 -> AVOID TYPICAL ANTIPSYCHOTICS: severe sensitivity reactions,
    rigidity, falls, neuroleptic malignant syndrome, death
```

> Key point: patients with Lewy body dementia can react catastrophically to antipsychotics such as haloperidol.', '{"0": "Rivastigmine is a recommended treatment for DLB and may reduce hallucinations.\n\n**Would be correct if** the question asked which drug to avoid in a patient with complete heart block (AChE inhibitors cause bradycardia).", "2": "Donepezil is helpful in DLB.\n\n**Would be correct if** he had severe bradycardia or sick sinus syndrome without a pacemaker.", "3": "Paracetamol is safe and treats pain, which often drives agitation.\n\n**Would be correct if** he had severe liver failure, where dose limits apply.", "4": "Melatonin is used for REM sleep behaviour disorder and is safe.\n\n**Would be correct if** the question were about an interaction with fluvoxamine, which raises melatonin levels."}'),
  ('MED-0358', 'Medicine', 'Neurology', 'Restless legs syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman has an urge to move her legs with crawling sensations in the evening and at night, relieved by walking. Sleep is disturbed. Examination is normal. Ferritin is 28 micrograms/L, Hb 118 g/L, kidney function normal. What is the first step in treatment?', '["Start haloperidol", "Start levodopa at high dose", "Nerve conduction studies before any treatment", "Start metoclopramide", "Oral iron supplementation to raise ferritin above 75 micrograms/L"]', 0, 4, '## Restless legs syndrome (Willis-Ekbom)

```flow
URGE to move legs, unpleasant sensations
 -> worse at REST and in the EVENING/NIGHT
 -> RELIEVED by movement
 -> causes: IRON DEFICIENCY (brain iron), pregnancy, CKD,
    neuropathy, drugs (antihistamines, SSRIs, antipsychotics, metoclopramide)
 -> check FERRITIN: replace iron if under 75
 -> sleep hygiene, avoid caffeine/alcohol
 -> persistent: alpha-2-delta ligand (gabapentin, pregabalin) first;
    dopamine agonists (augmentation risk)
```

> Key point: restless legs with ferritin under 75 should first be treated with iron.', '{"0": "Dopamine-blocking antipsychotics worsen restless legs.\n\n**Would be correct if** she had acute psychosis needing urgent control.", "1": "Levodopa often causes augmentation (earlier, worse symptoms) and is not first-line.\n\n**Would be correct if** she had idiopathic Parkinson disease.", "2": "RLS is a clinical diagnosis; nerve studies are only for suspected neuropathy.\n\n**Would be correct if** she had numbness, reduced reflexes and burning feet suggesting neuropathy.", "3": "Metoclopramide is a dopamine blocker that worsens RLS.\n\n**Would be correct if** she had nausea from gastroparesis without RLS."}'),
  ('MED-0359', 'Medicine', 'Neurology', 'Chronic inflammatory demyelinating polyneuropathy', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man has 4 months of progressive, symmetrical weakness of both proximal and distal limb muscles with tingling in the hands and feet. Reflexes are absent. Nerve conduction shows demyelination with conduction block, and CSF protein is 1.4 g/L with normal cell count. What is the diagnosis and first-line treatment?', '["Guillain-Barre syndrome; supportive care only", "Motor neurone disease; riluzole", "Diabetic neuropathy; tight glucose control", "Charcot-Marie-Tooth disease; genetic counselling only", "CIDP; treat with corticosteroids or IV immunoglobulin"]', 0, 4, '## GBS versus CIDP

| | Guillain-Barre (AIDP) | CIDP |
|---|---|---|
| Time to nadir | Under 4 weeks | OVER 8 WEEKS (progressive or relapsing) |
| Trigger | Infection (Campylobacter) often | Rarely |
| Steroids | NOT effective | EFFECTIVE |
| Treatment | IVIG or plasma exchange | STEROIDS, IVIG, plasma exchange |

Both: areflexia, raised CSF protein with normal cells (albuminocytological dissociation), demyelinating nerve studies.

> Key point: a demyelinating neuropathy progressing for more than 8 weeks is CIDP, which, unlike GBS, responds to steroids.', '{"0": "GBS peaks within 4 weeks; his illness has progressed for 4 months.\n\n**Would be correct if** weakness had ascended over 10 days after diarrhoea (with IVIG if unable to walk).", "1": "MND causes pure motor weakness with upper and lower motor neurone signs and normal CSF.\n\n**Would be correct if** he had fasciculations, brisk reflexes and no sensory symptoms.", "2": "Diabetic neuropathy is length-dependent and axonal, without conduction block or proximal weakness.\n\n**Would be correct if** he had long-standing diabetes with stocking-glove sensory loss.", "3": "CMT is inherited, slowly progressive over years, with pes cavus.\n\n**Would be correct if** he had high-arched feet, distal wasting since childhood and an affected parent."}'),
  ('MED-0360', 'Medicine', 'Neurology', 'Painful third nerve palsy', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 45-year-old woman has sudden severe headache behind the left eye and double vision. The left eye is ''down and out'' with complete ptosis and a fixed dilated pupil. What is the most urgent concern?', '["Diabetic microvascular third nerve palsy", "Myasthenia gravis", "Horner syndrome", "Posterior communicating artery aneurysm compressing the third nerve", "Sixth nerve palsy from raised intracranial pressure"]', 3, 3, '## Third nerve palsy: is the pupil involved?

```flow
Third nerve: parasympathetic pupil fibres run on the OUTSIDE (superficial)
 -> COMPRESSION (aneurysm, uncal herniation) -> PUPIL DILATED early
    -> posterior communicating artery ANEURYSM -> urgent CT/MR angiography
 -> MICROVASCULAR (diabetes, hypertension) -> inner fibres infarct
    -> PUPIL SPARED, painful or painless, recovers in months
```

Signs: ptosis, eye down and out (unopposed lateral rectus and superior oblique), dilated pupil if compressive.

> Key point: a painful third nerve palsy with a dilated pupil is a posterior communicating artery aneurysm until proven otherwise.', '{"0": "Microvascular palsies usually spare the pupil.\n\n**Would be correct if** a diabetic had a pupil-sparing third nerve palsy.", "1": "Myasthenia never affects the pupil.\n\n**Would be correct if** she had variable ptosis and diplopia with a normal pupil, worse in the evening.", "2": "Horner syndrome causes a SMALL pupil with partial ptosis and normal eye movements.\n\n**Would be correct if** she had miosis, mild ptosis and anhidrosis after a carotid dissection.", "4": "A sixth nerve palsy causes failure of abduction only, without ptosis or pupil change.\n\n**Would be correct if** she had horizontal diplopia and an eye that could not move outward with papilloedema."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0341' AND 'MED-0360';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 360) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 360);
