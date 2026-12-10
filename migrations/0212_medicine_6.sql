-- PGET Paper II and FCPS Part 1: Medicine, Neurology, 20 questions (MED-0101 to MED-0120).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Medicine (pmed) and FCPS Part 1 Medicine (fmed, Applied medicine). mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0101', 'Medicine', 'Neurology', 'Acute ischaemic stroke thrombolysis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 67-year-old man develops sudden right arm and face weakness with expressive dysphasia. He was last seen well 2 hours ago. Blood pressure is 172/96 mmHg, glucose 6.8 mmol/L and non-contrast CT head shows no haemorrhage. CT angiography shows no large-vessel occlusion. He takes no anticoagulant. What is the most appropriate treatment?', '["Aspirin 300 mg and observe; thrombolysis is not indicated", "Lower blood pressure to under 140/90 mmHg before any treatment", "Intravenous thrombolysis with alteplase or tenecteplase", "Mechanical thrombectomy", "Therapeutic low-molecular-weight heparin"]', 2, 2, '## Acute ischaemic stroke: time is brain

```flow
Sudden focal deficit -> glucose check -> NON-CONTRAST CT (exclude bleed)
   + CT angiography (large-vessel occlusion?)
   -> within 4.5 h of last known well, no contraindication
      -> IV THROMBOLYSIS (alteplase 0.9 mg/kg or tenecteplase)
         BP must be under 185/110 before and under 180/105 for 24 h
   -> proximal LARGE-VESSEL occlusion (ICA, M1) within 6 h
      (up to 24 h if salvageable tissue on perfusion imaging)
      -> THROMBECTOMY (+ thrombolysis if eligible)
   -> no thrombolysis: aspirin 300 mg for 2 weeks (after CT; 24 h after lysis)
```

| Key contraindications to thrombolysis | |
|---|---|
| Haemorrhage on CT, recent major surgery/bleeding | |
| Therapeutic anticoagulation (INR over 1.7, recent DOAC) | |
| Platelets under 100, glucose under 2.7 | |
| BP over 185/110 not controlled | |

> Key point: within 4.5 hours of onset, with haemorrhage excluded and BP under 185/110, ischaemic stroke is treated with IV thrombolysis; thrombectomy is added for large-vessel occlusion.', '{"0": "He is within the 4.5-hour window with no contraindication, so withholding thrombolysis loses brain that could be saved.\n\n**Would be correct if** he had presented 8 hours after onset with no large-vessel occlusion, or had a contraindication such as a recent GI bleed.", "1": "Aggressive lowering reduces perfusion of the penumbra. For thrombolysis the target is under 185/110, which he already meets.\n\n**Would be correct if** this were acute intracerebral haemorrhage, where lowering systolic BP towards 140 within an hour is recommended.", "3": "Thrombectomy needs a proximal large-vessel occlusion on CT angiography; there is none.\n\n**Would be correct if** CT angiography had shown an M1 middle cerebral artery occlusion within 6 hours of onset.", "4": "Early anticoagulation in acute stroke increases haemorrhagic transformation without improving outcome.\n\n**Would be correct if** the question were about secondary prevention days later in a patient with atrial fibrillation (DOAC after a delay that depends on infarct size)."}'),
  ('MED-0102', 'Medicine', 'Neurology', 'Transient ischaemic attack', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 62-year-old woman had 20 minutes of left hand weakness and slurred speech yesterday, now fully resolved. Examination and CT head are normal. ECG shows sinus rhythm. What is the most appropriate immediate antiplatelet treatment while awaiting specialist review within 24 hours?', '["No treatment until carotid imaging is done", "Warfarin", "Dipyridamole alone", "Thrombolysis", "Aspirin 300 mg now, followed by short-term dual antiplatelet therapy with clopidogrel as directed by the specialist"]', 0, 4, '## TIA: an emergency warning

```flow
Transient focal deficit, fully resolved within 24 h (usually under 1 h)
   -> ASPIRIN 300 mg immediately (unless bleeding disorder/anticoagulated)
   -> specialist assessment within 24 h (risk scores no longer used to triage)
   -> DUAL ANTIPLATELET (aspirin + clopidogrel) for 21 days
      in high-risk TIA / minor stroke (CHANCE, POINT), then clopidogrel alone
   -> MRI DWI, CAROTID DOPPLER:
      symptomatic stenosis 50 to 99% (NASCET) -> endarterectomy within 2 weeks
   -> ECG/Holter for AF -> anticoagulate if AF
   -> statin, BP control, stop smoking; no driving for 1 month (UK)
```

Up to 5% have a stroke within 48 hours; early treatment cuts this by about 80%.

> Key point: a suspected TIA gets aspirin 300 mg immediately and specialist review within 24 hours; short-term dual antiplatelet therapy reduces early stroke.', '{"0": "The highest stroke risk is in the first 48 hours; antiplatelets should not wait for imaging.\n\n**Would be correct if** she were already on anticoagulation or had a bleeding disorder, when aspirin is withheld pending specialist review.", "1": "Warfarin is for cardioembolic TIA from atrial fibrillation or valve disease, not for a patient in sinus rhythm.\n\n**Would be correct if** Holter monitoring showed paroxysmal atrial fibrillation (a DOAC would usually be preferred).", "2": "Dipyridamole alone is less effective and not a first-line acute agent.\n\n**Would be correct if** she could tolerate neither aspirin nor clopidogrel, as an alternative long-term secondary prevention agent.", "3": "Symptoms have resolved; there is no deficit to treat and the risks outweigh benefit.\n\n**Would be correct if** her deficit had persisted as an acute stroke within 4.5 hours of onset."}'),
  ('MED-0103', 'Medicine', 'Neurology', 'Subarachnoid haemorrhage', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 44-year-old woman has a sudden, severe ''worst ever'' headache that peaked within a minute while lifting a box 14 hours ago, with vomiting and neck stiffness. GCS is 15 and there is no focal deficit. Non-contrast CT head is normal. What is the next step?', '["Lumbar puncture at least 12 hours after onset for xanthochromia", "Discharge with analgesia as migraine", "MRI brain with gadolinium next week", "Start high-dose prednisolone for giant cell arteritis", "Start intravenous alteplase"]', 0, 0, '## Thunderclap headache

```flow
Sudden severe headache peaking within 1 minute
   -> NON-CONTRAST CT
      within 6 h of onset, normal, high-quality scan: SAH effectively excluded
      over 6 h (as here) and normal -> LUMBAR PUNCTURE at least 12 h
         after onset: XANTHOCHROMIA (bilirubin by spectrophotometry)
   -> SAH confirmed -> CT angiography -> coil (or clip) the aneurysm early
   -> NIMODIPINE 60 mg 4-hourly for 21 days (prevents vasospasm,
      delayed ischaemia, days 4 to 14)
   -> watch for: rebleeding, hydrocephalus, hyponatraemia (SIADH or
      cerebral salt wasting), seizures
```

| Other thunderclap causes | |
|---|---|
| Reversible cerebral vasoconstriction, venous sinus thrombosis | |
| Pituitary apoplexy, arterial dissection | |

> Key point: a thunderclap headache with a normal CT more than 6 hours after onset needs a lumbar puncture at 12 hours for xanthochromia to exclude subarachnoid haemorrhage.', '{"1": "Migraine builds over minutes to hours, not within a minute; missing SAH is often fatal.\n\n**Would be correct if** she had a recurrent, gradual-onset unilateral throbbing headache with aura and normal examination, like her previous attacks.", "2": "Delay risks a fatal rebleed; SAH must be excluded urgently. MRI can help but not a week later.\n\n**Would be correct if** SAH had been excluded and a non-urgent cause such as a suspected small tumour was being investigated.", "3": "GCA causes a subacute temporal headache with jaw claudication and high ESR in people over 50, not thunderclap headache.\n\n**Would be correct if** a 72-year-old had a new temporal headache, scalp tenderness, jaw claudication and ESR 90.", "4": "Thrombolysis in possible SAH could be fatal.\n\n**Would be correct if** she had an acute ischaemic stroke within 4.5 hours with haemorrhage excluded."}'),
  ('MED-0104', 'Medicine', 'Neurology', 'Bacterial meningitis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 20-year-old student has fever, headache, neck stiffness and photophobia for 6 hours. GCS is 14 with no focal signs, no papilloedema and no seizures. There is no rash. What is the correct immediate management?', '["CT head first, then lumbar puncture, then antibiotics", "Oral amoxicillin and review in 24 hours", "IV aciclovir alone", "Blood cultures, then IV dexamethasone and IV ceftriaxone, then lumbar puncture without delaying antibiotics", "Lumbar puncture and wait for CSF Gram stain before starting antibiotics"]', 3, 3, '## Suspected bacterial meningitis

```flow
Fever + headache + neck stiffness +/- reduced GCS, rash
   -> BLOOD CULTURES (do not delay antibiotics more than 1 hour)
   -> DEXAMETHASONE 10 mg IV (before/with first antibiotic dose:
      reduces hearing loss and death in pneumococcal meningitis)
   -> CEFTRIAXONE 2 g IV 12-hourly (or cefotaxime)
      + AMOXICILLIN if over 60, immunocompromised, pregnant (Listeria)
      + vancomycin if penicillin-resistant pneumococcus risk
   -> LP if safe; CT FIRST only if: focal signs, papilloedema,
      seizures, GCS under 12 (or 13), immunocompromised
   -> petechial rash (meningococcal) -> antibiotics IMMEDIATELY,
      even pre-hospital (IM benzylpenicillin)
```

| CSF | Bacterial | Viral | TB |
|---|---|---|---|
| Cells | Neutrophils, high | Lymphocytes | Lymphocytes |
| Glucose (CSF:blood) | LOW (under 0.4) | Normal | LOW |
| Protein | High | Normal/mildly high | VERY high |

> Key point: in suspected bacterial meningitis, give dexamethasone and ceftriaxone within the hour after blood cultures; never delay antibiotics for a CT or LP.', '{"0": "Routine CT is unnecessary without red flags and delays antibiotics, which worsens outcome.\n\n**Would be correct if** he had papilloedema, focal neurological signs, a seizure or a GCS under 12; antibiotics would still be given BEFORE the CT.", "1": "Oral antibiotics in suspected bacterial meningitis are dangerously inadequate.\n\n**Would be correct if** the question were about uncomplicated acute otitis media or sinusitis in a well patient.", "2": "Aciclovir treats HSV encephalitis, which presents with confusion, behaviour change and seizures rather than classic meningism; it does not cover bacteria.\n\n**Would be correct if** he had fever with personality change, focal seizures and temporal lobe changes on MRI, often added alongside ceftriaxone when encephalitis cannot be excluded.", "4": "Waiting for CSF results delays antibiotics; mortality rises with each hour.\n\n**Would be correct if** this were a well patient with suspected VIRAL meningitis and a lymphocytic CSF where antibiotics could be stopped once bacterial infection is excluded."}'),
  ('MED-0105', 'Medicine', 'Neurology', 'Status epilepticus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 30-year-old man with epilepsy has been having a generalised tonic-clonic seizure for 7 minutes in the emergency department. IV access is in place. Glucose is normal. He has had no benzodiazepine yet. What is the first drug?', '["IV levetiracetam as first-line", "Rapid sequence induction with propofol immediately", "IV lorazepam 4 mg, repeated once after 5 to 10 minutes if seizures continue", "IV phenytoin over 1 minute", "Oral sodium valproate"]', 2, 2, '## Convulsive status epilepticus

```flow
Seizure over 5 minutes OR repeated without recovery
0 to 5 min: ABC, oxygen, glucose (thiamine + glucose if alcohol/malnourished)
5 to 20 min: BENZODIAZEPINE
   IV LORAZEPAM 4 mg (no IV: buccal midazolam 10 mg or rectal diazepam)
   repeat ONCE after 5 to 10 min
20 to 40 min: second-line: LEVETIRACETAM 60 mg/kg or VALPROATE 40 mg/kg
   or PHENYTOIN 20 mg/kg (max 50 mg/min, ECG monitoring)
   (ESETT: all three similarly effective)
40+ min: REFRACTORY -> ICU, general anaesthesia (propofol, midazolam,
   thiopental) with EEG monitoring
```

> Key point: status epilepticus is treated first with IV lorazepam (or buccal midazolam without access), repeated once, then levetiracetam, valproate or phenytoin.', '{"0": "Levetiracetam is a second-line agent after benzodiazepines have failed.\n\n**Would be correct if** seizures continued after two doses of lorazepam.", "1": "Anaesthesia is for refractory status after first- and second-line drugs fail.\n\n**Would be correct if** seizures persisted after lorazepam twice and a full loading dose of a second-line drug.", "3": "Phenytoin is second-line and must be given no faster than 50 mg/min; rapid injection causes arrhythmias and hypotension.\n\n**Would be correct if** benzodiazepines had failed, given as a 20 mg/kg infusion with cardiac monitoring.", "4": "Oral drugs cannot be given to a convulsing patient and act too slowly.\n\n**Would be correct if** the question were about long-term maintenance in a man with generalised epilepsy after recovery."}'),
  ('MED-0106', 'Medicine', 'Neurology', 'Guillain-Barre syndrome', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 32-year-old man had diarrhoea three weeks ago. Over 5 days he has developed ascending weakness of both legs, now affecting his arms, with absent reflexes and mild glove-and-stocking sensory symptoms. He cannot walk unaided. Which is the most important monitoring and treatment plan?', '["Peak expiratory flow monitoring and IV methylprednisolone", "Serial forced vital capacity and IV immunoglobulin", "Oral prednisolone and outpatient review", "Pyridostigmine", "Oxygen saturation monitoring alone"]', 1, 1, '## Guillain-Barre syndrome

```flow
Infection 1 to 4 weeks before (CAMPYLOBACTER, CMV, EBV, Zika)
   -> molecular mimicry -> antibodies against peripheral nerve
      (anti-ganglioside: GQ1b in Miller Fisher)
   -> ASCENDING, SYMMETRICAL weakness, AREFLEXIA, mild sensory loss,
      back pain, autonomic instability, facial weakness
   -> CSF: high protein, NORMAL cells (albuminocytological dissociation)
   -> nerve conduction: demyelination (AIDP) or axonal (AMAN)
   => monitor FVC 4 to 6 hourly: intubate if FVC under 20 mL/kg,
      or falling fast, or bulbar failure
   => IVIG (0.4 g/kg/day x 5) or PLASMA EXCHANGE in non-ambulant patients
   => LMWH, pain control, cardiac monitoring
```

Steroids do NOT help in GBS.

> Key point: GBS needs serial FVC (not oxygen saturation or peak flow) and IV immunoglobulin or plasma exchange; steroids are ineffective.', '{"0": "Peak flow is a poor measure of neuromuscular respiratory weakness, and steroids do not help GBS.\n\n**Would be correct if** this were acute severe ASTHMA (peak flow) or a relapse of multiple sclerosis (IV methylprednisolone).", "2": "He cannot walk and may develop respiratory failure; steroids do not help and outpatient care is unsafe.\n\n**Would be correct if** he had chronic inflammatory demyelinating polyneuropathy (CIDP), which develops over more than 8 weeks and responds to steroids.", "3": "Pyridostigmine treats myasthenia gravis, a disorder of the neuromuscular junction with fatigable weakness and normal reflexes.\n\n**Would be correct if** he had fatigable ptosis and diplopia with anti-acetylcholine receptor antibodies.", "4": "Saturation falls late, often just before respiratory arrest; FVC detects failing muscles earlier.\n\n**Would be correct if** this were a patient with a primary lung problem such as pneumonia, where oxygen saturation is a useful guide."}'),
  ('MED-0107', 'Medicine', 'Neurology', 'Myasthenia gravis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 28-year-old woman has drooping eyelids and double vision that worsen through the day, and difficulty chewing at the end of meals. Reflexes and sensation are normal. Which test is the most appropriate first investigation, and which must be imaged once the diagnosis is confirmed?', '["Anti-acetylcholine receptor antibodies; then CT chest for thymoma", "Anti-voltage-gated calcium channel antibodies; then CT chest for small-cell cancer", "Creatine kinase; then muscle biopsy", "Lumbar puncture; then MRI brain", "Anti-GQ1b antibodies; then nerve conduction studies"]', 0, 0, '## Myasthenia gravis versus Lambert-Eaton

| | Myasthenia gravis | Lambert-Eaton |
|---|---|---|
| Target | Postsynaptic ACh receptor (or MuSK) | Presynaptic voltage-gated CALCIUM channel |
| Weakness | FATIGABLE; ocular, bulbar, proximal | Proximal legs, IMPROVES with repeated effort |
| Reflexes | Normal | Reduced, increase after exercise |
| Autonomic | No | Dry mouth, impotence |
| Association | THYMOMA (10 to 15%), thymic hyperplasia | Small-cell lung cancer |
| Repetitive stimulation | Decrement | INCREMENT |

```flow
Myasthenia
   -> AChR antibodies (85% generalised) -> MuSK if negative
   -> CT chest: thymoma -> thymectomy (also helps non-thymomatous
      generalised MG in under-65s)
   -> PYRIDOSTIGMINE (symptomatic) -> steroids, azathioprine
   -> CRISIS: IVIG or plasma exchange, FVC monitoring
   Avoid: aminoglycosides, macrolides, fluoroquinolones, magnesium, beta-blockers
```

> Key point: fatigable ocular and bulbar weakness is myasthenia gravis; test for AChR antibodies and image the chest for thymoma.', '{"1": "VGCC antibodies mark Lambert-Eaton syndrome, where strength improves with effort and reflexes are reduced.\n\n**Would be correct if** a 60-year-old smoker had proximal leg weakness that improved after exercise, dry mouth and reduced reflexes.", "2": "CK and biopsy investigate myopathies; myasthenia has a normal CK.\n\n**Would be correct if** she had symmetrical proximal weakness with a heliotrope rash and raised CK (dermatomyositis).", "3": "CSF and brain MRI do not diagnose a neuromuscular junction disorder.\n\n**Would be correct if** she had internuclear ophthalmoplegia with previous optic neuritis, suggesting multiple sclerosis.", "4": "Anti-GQ1b is the Miller Fisher variant of GBS: ophthalmoplegia, ataxia and areflexia after an infection.\n\n**Would be correct if** she had acute ophthalmoplegia, ataxia and absent reflexes a week after diarrhoea."}'),
  ('MED-0108', 'Medicine', 'Neurology', 'Multiple sclerosis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 27-year-old woman has painful blurred vision in her right eye for a week. A year ago she had 3 weeks of numbness in both legs. Examination shows a right relative afferent pupillary defect and reduced colour vision. MRI shows several periventricular and juxtacortical white-matter lesions, one enhancing. What treatment is appropriate for this relapse?', '["Long-term oral prednisolone for 6 months", "Plasma exchange as first-line", "High-dose methylprednisolone (IV or oral) for 3 to 5 days", "IV immunoglobulin monthly", "No treatment ever indicated for MS relapses"]', 2, 2, '## Multiple sclerosis

```flow
Episodes separated in TIME and SPACE (McDonald criteria)
   - optic neuritis, internuclear ophthalmoplegia, sensory/motor,
     Lhermitte sign, Uhthoff phenomenon (worse with heat)
   - MRI: periventricular (Dawson fingers), juxtacortical,
     infratentorial, spinal lesions; enhancing + non-enhancing = time
   - CSF: oligoclonal bands (can substitute for dissemination in time)
   => RELAPSE affecting function: methylprednisolone 500 mg to 1 g
      for 3 to 5 days (speeds recovery, does not change long-term course)
   => DISEASE-MODIFYING therapy for relapsing MS: interferon-beta,
      dimethyl fumarate, teriflunomide; high-efficacy: natalizumab
      (PML risk), ocrelizumab, alemtuzumab
   => symptoms: baclofen (spasticity), gabapentin (pain), bladder care
```

> Key point: an MS relapse is treated with a short course of high-dose methylprednisolone; long-term disease control needs disease-modifying therapy.', '{"0": "Long-term steroids do not prevent relapses or progression and cause serious side-effects.\n\n**Would be correct if** she had polymyalgia rheumatica or giant cell arteritis, which need prolonged tapering steroids.", "1": "Plasma exchange is a rescue for severe relapses that fail to respond to steroids.\n\n**Would be correct if** she had a severe, disabling relapse with no recovery after high-dose methylprednisolone.", "3": "IVIG is not standard for MS relapses.\n\n**Would be correct if** she had Guillain-Barre syndrome or a myasthenic crisis.", "4": "Relapses that affect function are commonly treated to speed recovery.\n\n**Would be correct if** the relapse were mild, purely sensory and not affecting function, when observation is reasonable."}'),
  ('MED-0109', 'Medicine', 'Neurology', 'Parkinson disease', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 68-year-old man has a resting tremor of his right hand, slow movements and cogwheel rigidity on the right side, worse over a year. He has stooped posture and reduced arm swing. His symptoms now interfere with daily life. He takes no regular medicines. What is the most effective first treatment?', '["Haloperidol", "Propranolol", "Benzhexol (trihexyphenidyl) as first-line in a 68-year-old", "Deep brain stimulation", "Levodopa combined with a peripheral decarboxylase inhibitor (co-careldopa)"]', 0, 4, '## Parkinson disease

```flow
Loss of dopaminergic neurons in SUBSTANTIA NIGRA pars compacta
   (Lewy bodies: alpha-synuclein)
   -> bradykinesia + (rest tremor or rigidity) +/- postural instability
   -> ASYMMETRIC onset; good response to levodopa
   => motor symptoms affecting quality of life:
      LEVODOPA + carbidopa/benserazide (blocks peripheral conversion
      -> less nausea, more reaches brain): MOST EFFECTIVE
   => alternatives: dopamine agonists (ropinirole, pramipexole; impulse
      control disorders), MAO-B inhibitors (rasagiline)
   => long term: wearing-off, dyskinesias -> COMT inhibitor, apomorphine,
      deep brain stimulation
```

| Parkinsonism red flags (Parkinson-plus) | |
|---|---|
| Early falls, vertical gaze palsy | Progressive supranuclear palsy |
| Early autonomic failure, cerebellar signs | Multiple system atrophy |
| Early dementia, hallucinations | Dementia with Lewy bodies |
| Symmetrical, on antipsychotics | Drug-induced |

> Key point: levodopa with a decarboxylase inhibitor is the most effective treatment for motor symptoms of Parkinson disease.', '{"0": "Haloperidol blocks dopamine receptors and worsens or causes parkinsonism.\n\n**Would be correct if** a patient without Parkinson disease had acute agitation from delirium or psychosis.", "1": "Propranolol treats essential tremor, which is an action/postural tremor, not rest tremor with rigidity.\n\n**Would be correct if** a patient had a symmetrical postural tremor improved by alcohol with a family history.", "2": "Anticholinergics cause confusion, urinary retention and constipation in older people; they are only for young patients with tremor-dominant disease.\n\n**Would be correct if** a 40-year-old had tremor-dominant Parkinson disease, or for drug-induced parkinsonism/acute dystonia.", "3": "DBS is for advanced disease with motor fluctuations not controlled by drugs.\n\n**Would be correct if** after 10 years of levodopa he had disabling dyskinesias and wearing-off despite optimised medication."}'),
  ('MED-0110', 'Medicine', 'Neurology', 'Giant cell arteritis', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 74-year-old woman has a new left temporal headache for 2 weeks, scalp tenderness when combing her hair and pain in her jaw when chewing. Vision is normal. ESR is 92 mm/h and CRP 68 mg/L. What should be done now?', '["Arrange temporal artery biopsy and start steroids only if positive", "Start prednisolone 40 to 60 mg daily immediately and arrange temporal artery ultrasound or biopsy", "NSAIDs and review in 2 weeks", "Aspirin alone", "Sumatriptan"]', 1, 1, '## Giant cell arteritis

```flow
Over 50 + new headache + scalp tenderness + JAW CLAUDICATION
 + raised ESR/CRP (+/- polymyalgia symptoms)
   => START STEROIDS IMMEDIATELY (do not wait for tests):
      no visual loss: prednisolone 40 to 60 mg
      visual symptoms: IV methylprednisolone 500 mg to 1 g for 3 days
   => confirm within 1 to 2 weeks (steroids do not alter results quickly):
      temporal artery ULTRASOUND (halo sign) or BIOPSY (skip lesions;
      take 1 cm+)
   => taper over 1 to 2 years; bone protection, PPI
   => tocilizumab for relapsing/steroid-sparing
```

Untreated, it causes sudden permanent blindness from anterior ischaemic optic neuropathy (posterior ciliary artery), often bilateral.

> Key point: suspected giant cell arteritis is treated with high-dose prednisolone immediately; diagnostic tests follow without delaying steroids.', '{"0": "Waiting for biopsy risks irreversible blindness; biopsy remains positive for 1 to 2 weeks after steroids start.\n\n**Would be correct if** the clinical suspicion were low (e.g. normal inflammatory markers and no typical features) and the team wanted to confirm before committing to long-term steroids.", "2": "NSAIDs do not prevent ischaemic complications.\n\n**Would be correct if** this were a tension-type headache in a young adult with normal inflammatory markers.", "3": "Aspirin alone does not treat the vasculitis.\n\n**Would be correct if** the question were about secondary prevention after an ischaemic stroke or TIA.", "4": "Triptans constrict arteries and are contraindicated in vascular disease; GCA is not migraine.\n\n**Would be correct if** a young woman had a typical migraine attack."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('MED-0111', 'Medicine', 'Neurology', 'Migraine prophylaxis', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 26-year-old woman has migraine without aura on 6 days a month, despite triptans for attacks. She is planning to start a family within the year and has no asthma. Which prophylactic drug is most appropriate?', '["Topiramate", "Sodium valproate", "Codeine daily", "Ergotamine daily", "Propranolol"]', 0, 4, '## Migraine prophylaxis

| Drug | Use | Caution |
|---|---|---|
| PROPRANOLOL | First-line, safe-ish in pregnancy planning | Asthma, heart block |
| Amitriptyline | First-line; helps sleep/coexisting tension | Drowsiness, weight gain |
| TOPIRAMATE | Effective | TERATOGENIC (cleft lip/palate), reduces pill efficacy |
| Valproate | Effective | Highly teratogenic: avoid in women of childbearing potential |
| Candesartan | Alternative | Avoid in pregnancy |
| CGRP monoclonal antibodies | After 3 failed preventives | Cost |
| Botulinum toxin | Chronic migraine (15+ days/month) | |

```flow
Offer prophylaxis if attacks are frequent/disabling (about 4+ days/month)
   -> woman planning pregnancy: PROPRANOLOL (or amitriptyline)
   -> avoid topiramate and valproate
   -> MEDICATION-OVERUSE: limit triptans and simple analgesics
      to under 10 to 15 days/month; opioids worsen headache
```

> Key point: propranolol is first-line migraine prophylaxis; avoid topiramate and valproate in women who may become pregnant.', '{"0": "Topiramate is teratogenic and needs effective contraception, conflicting with her pregnancy plans.\n\n**Would be correct if** she were a man, or a woman using reliable contraception, with asthma ruling out propranolol.", "1": "Valproate carries a high risk of neural tube defects and developmental delay.\n\n**Would be correct if** a man with migraine had failed propranolol, amitriptyline and topiramate.", "2": "Regular opioids cause medication-overuse headache and dependence.\n\n**Would be correct if** the question were about short-term severe pain where other analgesics were contraindicated, not migraine.", "3": "Daily ergotamine causes ergotism, vasospasm and medication-overuse headache.\n\n**Would be correct if** the question were about an occasional acute attack in a patient without vascular disease when triptans fail (now rarely used)."}'),
  ('MED-0112', 'Medicine', 'Neurology', 'Cluster headache', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old male smoker has had attacks of excruciating pain around his left eye lasting 45 minutes, 2 to 3 times a day for 3 weeks, often waking him at night. During attacks his left eye waters and the left eyelid droops. He paces the room. What is the best acute treatment for an attack?', '["Oral paracetamol", "Oral sumatriptan tablet", "Oral propranolol", "100% oxygen at 12 to 15 L/min via non-rebreather mask, or subcutaneous sumatriptan", "Codeine"]', 3, 3, '## Trigeminal autonomic cephalalgias

| | Cluster | Paroxysmal hemicrania | SUNCT |
|---|---|---|---|
| Duration | 15 to 180 min | 2 to 30 min | Seconds |
| Frequency | 1 to 8/day, in bouts | Over 5/day | Many/day |
| Treatment | O2, SC triptan; VERAPAMIL prevention | INDOMETHACIN (diagnostic) | Lamotrigine |

```flow
Cluster: young men, smokers; strictly unilateral orbital pain;
   ipsilateral lacrimation, red eye, rhinorrhoea, ptosis/miosis (Horner);
   RESTLESS (unlike migraine); alcohol triggers; circadian
   => ACUTE: high-flow 100% O2 for 15 min, SC sumatriptan 6 mg
      or intranasal zolmitriptan
   => TRANSITIONAL: prednisolone, greater occipital nerve block
   => PREVENTION during bout: VERAPAMIL (ECG monitoring), lithium
```

Oral drugs are too slow for a 45-minute attack.

> Key point: cluster headache attacks are treated with high-flow oxygen or subcutaneous sumatriptan; verapamil prevents attacks during a bout.', '{"0": "Simple analgesics are ineffective in cluster headache.\n\n**Would be correct if** he had a mild tension-type headache.", "1": "Oral triptans take too long to work for short attacks.\n\n**Would be correct if** this were migraine, where an oral triptan with an NSAID is first-line.", "2": "Propranolol is migraine prophylaxis; it is not effective for cluster attacks.\n\n**Would be correct if** this were frequent migraine needing prevention.", "4": "Opioids are ineffective and risk dependence.\n\n**Would be correct if** the question were about acute postoperative pain needing a weak opioid."}'),
  ('MED-0113', 'Medicine', 'Neurology', 'Idiopathic intracranial hypertension', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 24-year-old woman with a BMI of 36 has daily headaches worse on lying down, transient visual obscurations and pulsatile tinnitus. She has bilateral papilloedema and a left sixth nerve palsy. MRI and MR venography are normal. Lumbar puncture opening pressure is 36 cmH2O with normal CSF. What is the most appropriate treatment?', '["High-dose dexamethasone long term", "Ventriculoperitoneal shunt as first-line", "Reassure: the condition is benign and needs no follow-up", "Weight loss and acetazolamide, with regular visual field monitoring", "Start the combined oral contraceptive to regulate hormones"]', 3, 3, '## Idiopathic intracranial hypertension

```flow
Young, obese woman (also: tetracyclines, vitamin A/retinoids, steroid withdrawal)
   -> headache, PAPILLOEDEMA, visual obscurations, pulsatile tinnitus,
      VI nerve palsy (false localising)
   -> MRI + MR VENOGRAM (EXCLUDE venous sinus thrombosis and mass)
   -> LP: opening pressure over 25 cmH2O, normal CSF
   => WEIGHT LOSS (most effective; bariatric surgery)
   => ACETAZOLAMIDE (reduces CSF production), topiramate
   => VISUAL MONITORING (fields, OCT): main risk is permanent visual loss
   => FAILING VISION -> optic nerve sheath fenestration, CSF shunt,
      venous sinus stenting
```

> Key point: IIH is a diagnosis of exclusion treated with weight loss and acetazolamide, with close monitoring because it can cause permanent blindness.', '{"0": "Steroids cause weight gain and rebound intracranial hypertension.\n\n**Would be correct if** raised pressure were from vasogenic oedema around a brain tumour.", "1": "Surgery is for fulminant or medically refractory disease with threatened vision.\n\n**Would be correct if** her visual fields were rapidly worsening despite acetazolamide.", "2": "''Benign intracranial hypertension'' is outdated: up to 10% develop permanent visual loss.\n\n**Would be correct if** a patient had a single episode of tension-type headache with a normal fundus.", "4": "Hormonal treatments do not treat IIH, and oestrogen raises the risk of venous sinus thrombosis.\n\n**Would be correct if** she needed contraception and had no thrombotic risk; reliable contraception is in fact needed with topiramate."}'),
  ('MED-0114', 'Medicine', 'Neurology', 'Epilepsy in women of childbearing potential', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 22-year-old woman has newly diagnosed juvenile myoclonic epilepsy with morning myoclonic jerks and two generalised tonic-clonic seizures. She is sexually active and may want children in the next few years. Which drug is most appropriate first-line?', '["Levetiracetam (or lamotrigine)", "Sodium valproate", "Carbamazepine", "Phenytoin", "Topiramate"]', 0, 0, '## Choosing antiseizure drugs

| Epilepsy | First-line |
|---|---|
| Focal | Lamotrigine, levetiracetam |
| Generalised (incl. JME) | VALPROATE in men/women unable to become pregnant; otherwise LEVETIRACETAM or LAMOTRIGINE |
| Absence | Ethosuximide |

| Drug | Problem in women |
|---|---|
| VALPROATE | About 10% major malformations (neural tube) + 30 to 40% neurodevelopmental disorders: avoid unless no alternative (Pregnancy Prevention Programme) |
| Carbamazepine, phenytoin | WORSEN myoclonic/absence seizures in JME; enzyme inducers -> contraceptive failure |
| Topiramate | Cleft lip/palate, low birth weight |
| Lamotrigine | Levels FALL in pregnancy and with oestrogen pills: monitor |

Folic acid 5 mg daily before conception and in the first trimester.

> Key point: for generalised epilepsy in a woman who could become pregnant, use levetiracetam or lamotrigine rather than valproate.', '{"1": "Valproate is the most effective drug for JME but highly teratogenic; it is avoided in women of childbearing potential unless nothing else works.\n\n**Would be correct if** the patient were a 22-year-old MAN with juvenile myoclonic epilepsy.", "2": "Carbamazepine can worsen myoclonic and absence seizures and reduces contraceptive pill efficacy.\n\n**Would be correct if** she had FOCAL epilepsy, or trigeminal neuralgia, in a context where enzyme induction is acceptable.", "3": "Phenytoin can worsen generalised myoclonic seizures, is teratogenic (fetal hydantoin syndrome) and has many interactions.\n\n**Would be correct if** it were used as a second-line IV agent in status epilepticus.", "4": "Topiramate is teratogenic and reduces contraceptive efficacy.\n\n**Would be correct if** a man with focal epilepsy and obesity needed an add-on drug."}'),
  ('MED-0115', 'Medicine', 'Neurology', 'Metastatic spinal cord compression', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 70-year-old man with known prostate cancer has had worsening thoracic back pain for 2 weeks, now with bilateral leg weakness, a sensory level at T10 and urinary hesitancy. What should happen next?', '["Dexamethasone 16 mg and an urgent whole-spine MRI within 24 hours", "Plain X-ray of the thoracic spine and outpatient oncology review", "Lumbar puncture", "Bed rest and analgesia, MRI in 2 weeks", "Start androgen deprivation therapy and review in a month"]', 0, 0, '## Metastatic spinal cord compression (MSCC)

```flow
Cancer (prostate, breast, lung, kidney, myeloma) + back pain
   red flags: thoracic, nocturnal, band-like, worse lying/coughing
   -> neurological signs: weakness, sensory level, sphincter disturbance
   => DEXAMETHASONE 16 mg (with PPI) immediately
   => WHOLE-SPINE MRI within 24 h (multiple levels in about a third)
   => definitive treatment within 24 h: surgical decompression +/- stabilisation
      (good performance status, single level, unknown primary)
      or RADIOTHERAPY
   Outcome depends on function at diagnosis: those walking at
   presentation usually stay walking
```

> Key point: suspected metastatic cord compression needs immediate dexamethasone and whole-spine MRI within 24 hours, then surgery or radiotherapy.', '{"1": "X-rays miss early metastases and cannot show cord compression; waiting risks permanent paralysis.\n\n**Would be correct if** a young patient had simple mechanical low back pain after lifting, though imaging is usually not needed at all.", "2": "LP is not diagnostic for compression and can worsen it by changing pressure gradients.\n\n**Would be correct if** leptomeningeal metastases or meningitis were suspected with normal spinal imaging.", "3": "Delaying imaging in a patient with neurological signs risks irreversible paraplegia.\n\n**Would be correct if** he had back pain alone with no neurological signs and no red flags, and was not known to have cancer.", "4": "Hormone therapy acts over weeks; cord compression needs treatment within 24 hours.\n\n**Would be correct if** he had newly diagnosed metastatic prostate cancer without neurological compromise."}'),
  ('MED-0116', 'Medicine', 'Neurology', 'Wernicke encephalopathy', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 50-year-old man who drinks heavily is brought in confused and unsteady. He has nystagmus and bilateral lateral rectus weakness, and walks with a wide-based gait. Capillary glucose is 3.2 mmol/L. What should be given first?', '["IV 50% glucose alone, with thiamine the next day", "Oral thiamine 100 mg daily", "Chlordiazepoxide alone", "IV haloperidol for confusion", "Intravenous thiamine (Pabrinex) before or with glucose"]', 0, 4, '## Wernicke encephalopathy

```flow
Thiamine (B1) deficiency: alcohol, hyperemesis, malnutrition,
bariatric surgery, refeeding
   -> thiamine is a cofactor for pyruvate dehydrogenase and
      alpha-ketoglutarate dehydrogenase
   -> glucose load WITHOUT thiamine -> uses up remaining B1 -> worse
   TRIAD (all three in only 10 to 20%):
      CONFUSION + OPHTHALMOPLEGIA/NYSTAGMUS + ATAXIA
   => HIGH-DOSE IV THIAMINE (Pabrinex) 3 times daily for 3 to 5 days
      give before/with glucose; low threshold in any heavy drinker
   => untreated -> KORSAKOFF: permanent anterograde amnesia,
      confabulation (mammillary bodies, dorsomedial thalamus)
```

> Key point: in suspected Wernicke encephalopathy give high-dose IV thiamine before or with glucose; glucose alone can precipitate or worsen it.', '{"0": "Glucose without thiamine can worsen Wernicke encephalopathy; thiamine should not be delayed.\n\n**Would be correct if** a non-drinking, well-nourished type 1 diabetic were found hypoglycaemic and confused.", "1": "Oral absorption is poor in alcoholics and doses are too low to treat established Wernicke.\n\n**Would be correct if** an outpatient heavy drinker with no neurological signs needed long-term prophylaxis.", "2": "Chlordiazepoxide treats alcohol withdrawal but not thiamine deficiency.\n\n**Would be correct if** he had tremor, sweating and agitation 24 hours after his last drink, given alongside IV thiamine.", "3": "Haloperidol lowers seizure threshold and does not treat the cause.\n\n**Would be correct if** a patient had dangerous agitation from delirium with no alcohol withdrawal, after treating reversible causes."}'),
  ('MED-0117', 'Medicine', 'Neurology', 'Motor neurone disease', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 58-year-old man has 6 months of progressive weakness. He has wasting and fasciculations of his hands and tongue, brisk reflexes and extensor plantar responses. Sensation, eye movements and bladder function are normal. Which drug may modestly prolong survival?', '["Pyridostigmine", "Riluzole", "Prednisolone", "Levodopa", "Intravenous immunoglobulin"]', 1, 1, '## Motor neurone disease

```flow
Degeneration of UPPER and LOWER motor neurons
   -> MIXED signs in the same limb: wasting + FASCICULATIONS (LMN)
      with BRISK REFLEXES + extensor plantars (UMN)
   -> SPARED: sensation, eye movements, sphincters (usually)
   -> 5 to 15% frontotemporal dementia; C9orf72, SOD1 genes
   Types: ALS (mixed), progressive bulbar palsy, progressive muscular
          atrophy (LMN), primary lateral sclerosis (UMN)
   => EMG: widespread denervation; exclude cervical myelopathy (MRI)
   => RILUZOLE (glutamate antagonist): extends life by about 3 months
   => NIV for respiratory failure: improves survival and quality of life
   => gastrostomy (PEG) for dysphagia/weight loss; MDT, advance care planning
```

> Key point: mixed upper and lower motor neuron signs without sensory loss suggest motor neurone disease; riluzole and non-invasive ventilation prolong survival.', '{"0": "Pyridostigmine treats myasthenia gravis, which has fatigable weakness without fasciculations or UMN signs.\n\n**Would be correct if** he had fatigable ptosis and diplopia with AChR antibodies.", "2": "MND is not inflammatory and does not respond to steroids.\n\n**Would be correct if** this were CIDP or inflammatory myositis.", "3": "Levodopa treats Parkinson disease, a basal ganglia disorder without wasting or fasciculations.\n\n**Would be correct if** he had bradykinesia, rest tremor and rigidity.", "4": "IVIG is used in multifocal motor neuropathy with conduction block, an MND mimic with pure LMN signs.\n\n**Would be correct if** he had asymmetric pure LMN hand weakness, anti-GM1 antibodies and conduction block on nerve studies."}'),
  ('MED-0118', 'Medicine', 'Neurology', 'Bell palsy', 'easy', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 35-year-old woman woke this morning with weakness of the entire right side of her face, including her forehead. She cannot close her right eye. There are no vesicles, no other neurological signs and hearing is normal. What is the most appropriate management?', '["Urgent CT head for stroke", "Aciclovir alone", "Prednisolone within 72 hours, plus eye protection", "Reassure and no treatment", "Surgical decompression of the facial nerve"]', 2, 2, '## Facial nerve palsy: upper or lower motor neuron?

| | LMN (Bell palsy) | UMN (stroke) |
|---|---|---|
| Forehead | INVOLVED | SPARED (bilateral cortical supply) |
| Onset | Hours, often noticed on waking | Sudden, with other deficits |

```flow
Acute isolated LMN facial palsy, no other cause
   = BELL PALSY (idiopathic, probably HSV-related)
   => PREDNISOLONE 50 mg 10 days (or 60 mg taper) within 72 h
      (improves full recovery)
   => EYE CARE: lubricating drops, tape eyelid at night (exposure keratitis)
   => antivirals only with steroids in severe cases (small/uncertain benefit)
   => 70 to 85% recover fully; refer if no improvement in 3 weeks
Ramsay Hunt: vesicles in ear/palate + palsy (+/- deafness, vertigo)
   -> prednisolone + ACICLOVIR; worse prognosis
```

> Key point: Bell palsy (forehead involved) is treated with prednisolone within 72 hours and eye protection.', '{"0": "Forehead involvement indicates a lower motor neuron lesion; stroke spares the forehead.\n\n**Would be correct if** her forehead were spared and she had arm weakness or dysarthria.", "1": "Antivirals alone have no proven benefit in Bell palsy.\n\n**Would be correct if** she had vesicles in the ear canal (Ramsay Hunt syndrome), given with prednisolone.", "3": "Steroids increase the chance of full recovery, and the eye needs protecting.\n\n**Would be correct if** she presented after several weeks with already improving function.", "4": "Surgery is not routine and lacks good evidence.\n\n**Would be correct if** facial palsy were caused by a traumatic temporal bone fracture with immediate complete paralysis."}'),
  ('MED-0119', 'Medicine', 'Neurology', 'Cerebral venous sinus thrombosis', 'hard', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 29-year-old woman 2 weeks postpartum has a worsening headache for 4 days, then a focal seizure. MR venography shows superior sagittal sinus thrombosis, and CT shows a small haemorrhagic venous infarct. What is the most appropriate treatment?', '["Withhold anticoagulation because of the haemorrhage", "Therapeutic anticoagulation with low-molecular-weight heparin despite the haemorrhage", "IV alteplase", "Aspirin 300 mg", "Immediate neurosurgical evacuation of the haemorrhage"]', 1, 1, '## Cerebral venous sinus thrombosis

```flow
Risk: pregnancy/postpartum, oestrogen pill, thrombophilia,
      dehydration, malignancy, infection (mastoiditis)
   -> headache (gradual or thunderclap), papilloedema, seizures,
      focal deficits, reduced consciousness
   -> CT may show the "empty delta" sign; MR or CT VENOGRAPHY confirms
   => ANTICOAGULATE with LMWH EVEN WITH venous haemorrhage
      (haemorrhage is caused by venous congestion; restoring flow helps)
   => then warfarin or DOAC for 3 to 12 months
   => deterioration despite treatment: endovascular thrombectomy;
      decompressive craniectomy for herniation
   => antiseizure drug if seizures
```

> Key point: cerebral venous sinus thrombosis is treated with anticoagulation even when venous haemorrhage is present.', '{"0": "The haemorrhage is caused by venous outflow obstruction; anticoagulation reduces death and dependency.\n\n**Would be correct if** this were a primary ARTERIAL intracerebral haemorrhage, such as a hypertensive bleed, where anticoagulation is contraindicated.", "2": "Systemic thrombolysis is not standard and has a high bleeding risk.\n\n**Would be correct if** she had an acute ARTERIAL ischaemic stroke within 4.5 hours with no haemorrhage.", "3": "Antiplatelets are not adequate for venous thrombosis.\n\n**Would be correct if** this were an arterial ischaemic stroke without thrombolysis.", "4": "Venous infarcts are usually managed medically; surgery is for herniation.\n\n**Would be correct if** she developed a large haemorrhage with midline shift and impending herniation despite treatment."}'),
  ('MED-0120', 'Medicine', 'Neurology', 'Normal pressure hydrocephalus', 'moderate', 'Davidson''s Principles and Practice of Medicine; Harrison''s Principles of Internal Medicine; Kumar and Clark''s Clinical Medicine', 'A 74-year-old man has 9 months of a magnetic, broad-based gait, urinary urgency with incontinence, and slowness of thinking. CT shows ventricles enlarged out of proportion to sulcal atrophy. Which test best predicts benefit from treatment?', '["Serum B12", "EEG", "Cerebral angiography", "High-volume lumbar puncture (tap test) with gait assessment before and after", "DaTscan"]', 3, 3, '## Normal pressure hydrocephalus

```flow
"Wet, wobbly and wacky":
   urinary incontinence + gait apraxia (magnetic) + dementia
   -> gait disturbance usually comes FIRST
   -> CT/MRI: ventriculomegaly out of proportion to atrophy,
      callosal angle narrow, periventricular lucency
   -> LP: normal or slightly raised pressure
   => remove 30 to 50 mL CSF (TAP TEST) or lumbar drain
      -> objective gait improvement predicts benefit
   => VENTRICULOPERITONEAL SHUNT
      (gait improves most; dementia least)
```

It is one of the reversible causes of dementia, so it is worth finding.

> Key point: normal pressure hydrocephalus causes gait apraxia, incontinence and dementia; improvement after a large-volume CSF tap predicts benefit from a VP shunt.', '{"0": "B12 deficiency is a reversible cause of dementia and gait disturbance, but it does not explain the ventricular enlargement or predict shunt response.\n\n**Would be correct if** he had a macrocytic anaemia, loss of vibration and joint position sense and absent ankle jerks with extensor plantars (subacute combined degeneration).", "1": "EEG does not assess hydrocephalus.\n\n**Would be correct if** he had episodes of altered awareness or suspected Creutzfeldt-Jakob disease (periodic sharp-wave complexes).", "2": "Angiography assesses vessels, not CSF dynamics.\n\n**Would be correct if** he had suspected cerebral vasculitis or an aneurysm.", "4": "DaTscan shows loss of dopaminergic terminals in Parkinson disease and Lewy body dementia.\n\n**Would be correct if** it were unclear whether his parkinsonism was neurodegenerative or drug-induced or essential tremor."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, b.column2, q.chapter
FROM questions q JOIN (VALUES ('pmed', 'Medicine'), ('fmed', 'Applied medicine')) AS b
WHERE q.id BETWEEN 'MED-0101' AND 'MED-0120';

INSERT INTO question_counters (prefix, n) VALUES ('MED', 120) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 120);
