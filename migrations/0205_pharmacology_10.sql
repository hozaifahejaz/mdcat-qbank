-- PGET Paper I and FCPS Part 1: Pharmacology, Toxicology, 20 questions (PHA-0181 to PHA-0200).
-- Five options each, single best answer; explanations in the long (blocks) format with every wrong option explained.
-- answer_key holds the key (0 to 4); answer holds it too when it is A to D, and 0 for E (see 0132).
-- Filed in PGET Paper I (bsc) and the three FCPS Part 1 banks. mdcat = 0 keeps them out of every MDCAT bank.
-- INSERT OR IGNORE keeps the file safe to run twice.

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0181', 'Pharmacology', 'Toxicology', 'Antidotes', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient with an unknown overdose has a respiratory rate of 6, pinpoint pupils and a Glasgow Coma Scale of 7. Which antidote is indicated, and what must be anticipated after giving it?', '["Flumazenil, anticipating full and lasting reversal", "N-acetylcysteine, anticipating an anaphylactoid infusion reaction", "Atropine, anticipating tachycardia", "Physostigmine, anticipating bradycardia", "Naloxone, titrated in small increments, anticipating re-narcotisation because its half-life is shorter than that of most opioids"]', 0, 4, '## The opioid toxidrome and its antidote

```flow
Triad: reduced consciousness + respiratory depression + MIOSIS
   -> naloxone 100 to 400 micrograms IV, titrated upward
   -> aim for ADEQUATE VENTILATION, not full consciousness
      (full reversal precipitates agitation, vomiting, withdrawal,
       and rarely pulmonary oedema)
   -> naloxone lasts 20 to 90 min; morphine 3 to 6 h;
      methadone 15 to 60 h; modified-release preparations 12 h or more
   -> RE-NARCOTISATION: observe for at least 6 h, far longer for
      methadone or modified-release opioids, and use an INFUSION
```

| Antidote | Poison |
|---|---|
| N-acetylcysteine | paracetamol |
| Naloxone | opioids |
| Flumazenil | benzodiazepines (rarely used: seizure risk) |
| Atropine plus pralidoxime | organophosphates |
| Physostigmine | antimuscarinics |
| Digoxin-specific Fab | digoxin |
| Glucagon, high-dose insulin-glucose | beta blockers, calcium channel blockers |
| Calcium | calcium channel blockers, hydrofluoric acid |
| Sodium bicarbonate | tricyclics, salicylates, sodium channel blockers |
| Desferrioxamine | iron |
| Dimercaprol, DMSA, penicillamine | heavy metals |
| Hydroxocobalamin, sodium thiosulphate, dicobalt edetate | cyanide |
| Methylene blue | methaemoglobinaemia |
| Fomepizole or ethanol | methanol, ethylene glycol |
| Vitamin K plus prothrombin complex concentrate | warfarin |
| Protamine | heparin |
| Lipid emulsion | local anaesthetics |
| Pyridoxine | isoniazid |
| Glucarpidase, folinic acid | methotrexate |

> **Key point:** Flumazenil is avoided in most mixed overdoses because it can precipitate seizures, particularly where a tricyclic antidepressant has also been taken or the patient is benzodiazepine dependent.

## Supportive care first

Airway, breathing, circulation, glucose, temperature and seizure control save more lives than antidotes, which exist for only a minority of poisons.', '{"0": "Flumazenil reverses benzodiazepines, not opioids, and its reversal is neither full nor lasting; it also risks seizures.\n\n**Would be correct if** the overdose had been pure benzodiazepine in a non-dependent patient with no tricyclic co-ingestion.", "1": "N-acetylcysteine treats paracetamol poisoning and has no effect on opioid respiratory depression, although anaphylactoid reactions to it are indeed common.\n\n**Would be correct if** the overdose had been paracetamol.", "2": "Atropine is the antidote for muscarinic excess, as in organophosphate poisoning, which causes miosis but also salivation, bronchorrhoea, bradycardia and fasciculations.\n\n**Would be correct if** the patient had had organophosphate poisoning with wet secretions and fasciculations.", "3": "Physostigmine treats antimuscarinic poisoning, which causes DILATED pupils, dry skin and delirium, the opposite of this picture.\n\n**Would be correct if** the patient had had dry flushed skin, dilated pupils, retention and agitation."}'),
  ('PHA-0182', 'Pharmacology', 'Toxicology', 'Toxic alcohols', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient who drank antifreeze has a severe metabolic acidosis, a high anion gap, a raised osmolar gap, oxalate crystals in the urine and acute kidney injury. Which treatment blocks the toxic pathway?', '["Activated charcoal alone, which adsorbs ethylene glycol effectively", "Sodium bicarbonate alone, which prevents metabolite formation", "Fomepizole, or ethanol if fomepizole is unavailable, because both compete for alcohol dehydrogenase; haemodialysis removes the parent compound and corrects the acidosis", "N-acetylcysteine, which replenishes glutathione", "Naloxone, which reverses the central depression"]', 2, 2, '## Blocking the enzyme, not the alcohol

```flow
Ethylene glycol (antifreeze)
   -> ALCOHOL DEHYDROGENASE
   -> glycolaldehyde -> glycolic acid -> OXALIC ACID
      -> high anion gap metabolic acidosis
      -> calcium OXALATE crystals -> tubular injury -> renal failure
      -> hypocalcaemia from calcium chelation

Methanol
   -> ALCOHOL DEHYDROGENASE
   -> formaldehyde -> FORMIC ACID
      -> acidosis
      -> retinal and optic nerve injury -> BLINDNESS
      -> putamen necrosis

=> FOMEPIZOLE has a far higher affinity for alcohol dehydrogenase
   -> blocks formation of the toxic metabolites
=> ETHANOL does the same by competition, if fomepizole is unavailable
=> HAEMODIALYSIS removes the parent alcohol and the acid metabolites
=> plus sodium bicarbonate for acidosis, folinic acid in methanol poisoning,
   thiamine and pyridoxine in ethylene glycol poisoning
```

| Clue | Interpretation |
|---|---|
| Raised OSMOLAR gap | unmetabolised parent alcohol present (early) |
| Raised ANION gap acidosis | acid metabolites formed (later) |
| Oxalate crystals, hypocalcaemia, renal failure | ethylene glycol |
| Visual loss, putamen lesions | methanol |

> **Key point:** The parent alcohols are relatively harmless; it is their metabolites that cause acidosis, blindness and renal failure. Treatment therefore aims at the enzyme, which is why giving ethanol, counterintuitively, is a valid emergency treatment.

## The osmolar gap over time

Early on the osmolar gap is high and the anion gap normal; as metabolism proceeds the osmolar gap falls and the anion gap rises, so a normal osmolar gap late in the course does not exclude poisoning.', '{"0": "Charcoal does not adsorb alcohols or small ions appreciably, so it has no role in toxic alcohol poisoning.\n\n**Would be correct if** the poison had been a drug well adsorbed by charcoal taken within an hour, such as paracetamol, aspirin or a tricyclic.", "1": "Bicarbonate corrects acidaemia and reduces tissue distribution of formic acid but does not prevent metabolite formation; enzyme blockade is needed.\n\n**Would be correct if** the question had asked about one supportive measure rather than the treatment that blocks the pathway.", "3": "N-acetylcysteine is the paracetamol antidote and has no role here.\n\n**Would be correct if** the overdose had been paracetamol.", "4": "Naloxone reverses opioids and does nothing for toxic alcohols.\n\n**Would be correct if** the patient had had opioid-induced respiratory depression with pinpoint pupils."}'),
  ('PHA-0183', 'Pharmacology', 'Toxicology', 'Tricyclic antidepressant overdose', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient who took amitriptyline has a QRS duration of 140 ms, a seizure, dilated pupils, dry skin and hypotension. Which treatment is specific, and what must be avoided?', '["Flumazenil, to reverse the reduced consciousness", "Sodium bicarbonate for the broad QRS and acidosis; class Ia, Ic and III antiarrhythmics and flumazenil must be avoided", "Procainamide, to narrow the QRS", "Physostigmine, as first-line treatment for the antimuscarinic features", "Phenytoin, as first-line treatment for the seizures"]', 1, 1, '## Tricyclic toxicity: four mechanisms at once

```flow
1. SODIUM CHANNEL blockade (quinidine-like)
   -> broad QRS, right axis deviation, terminal R in aVR
   -> ventricular arrhythmia
   -> QRS above 100 ms predicts seizures; above 160 ms predicts arrhythmia
2. ANTIMUSCARINIC
   -> dilated pupils, dry skin, retention, ileus, delirium, tachycardia
3. ALPHA 1 BLOCKADE
   -> vasodilatation and hypotension
4. Amine reuptake inhibition and GABA-A antagonism
   -> seizures

TREATMENT
   SODIUM BICARBONATE (1 to 2 mmol/kg boluses, target pH 7.45 to 7.55)
      -> the sodium load overcomes channel blockade
      -> alkalosis reduces drug binding to the channel
      -> narrows the QRS and treats the arrhythmia
   benzodiazepines for seizures
   fluids then noradrenaline for hypotension
   magnesium, lipid emulsion and ECMO for refractory cases
```

| Must avoid | Reason |
|---|---|
| Class Ia (procainamide, quinidine) and Ic (flecainide) | additive sodium channel blockade |
| Class III (amiodarone, sotalol) | QT prolongation |
| FLUMAZENIL | removes the seizure threshold raised by any co-ingested benzodiazepine; precipitates intractable seizures |
| Physostigmine | risk of asystole and seizures in tricyclic overdose |
| Phenytoin | a sodium channel blocker itself; not used for these seizures |

> **Key point:** Sodium bicarbonate addresses both the sodium channel blockade and the acidosis that worsens it, and the QRS width is the single best bedside predictor of seizures and arrhythmia, which is why serial electrocardiograms guide treatment.

## Beware the apparently stable patient

Tricyclic overdose can deteriorate abruptly hours after presentation, so these patients are monitored in a high-dependency setting with repeated electrocardiograms even if initially well.', '{"0": "Flumazenil is specifically contraindicated in tricyclic overdose because it precipitates intractable seizures.\n\n**Would be correct if** the overdose had been pure benzodiazepine with no tricyclic and no seizure risk.", "2": "Procainamide is a class Ia agent that blocks sodium channels and would widen the QRS further, risking fatal arrhythmia.\n\n**Would be correct if** the question had asked which drugs must be avoided, where procainamide is a correct answer.", "3": "Physostigmine risks asystole and seizures in tricyclic overdose and is not used, even though the antimuscarinic features are present.\n\n**Would be correct if** the poisoning had been with a pure antimuscarinic such as datura or an antihistamine, with a normal QRS.", "4": "Phenytoin is itself a sodium channel blocker and is not used for tricyclic-induced seizures; benzodiazepines are first line.\n\n**Would be correct if** the seizures had been from established epilepsy with no tricyclic involvement."}'),
  ('PHA-0184', 'Pharmacology', 'Toxicology', 'Carbon monoxide and cyanide', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A family rescued from a house fire are drowsy with headache and nausea. Pulse oximetry reads 98% but the arterial blood gas shows a normal pO2 with a metabolic acidosis and a raised lactate. What is the explanation, and what treatment is given?', '["Methaemoglobinaemia, treated with methylene blue as the first step", "Carbon monoxide poisoning, possibly with cyanide; pulse oximetry cannot distinguish carboxyhaemoglobin from oxyhaemoglobin, so high-flow oxygen is given and co-oximetry measured", "Simple smoke irritation; observation alone is sufficient", "Opioid toxicity from inhaled fumes; naloxone is given", "Hyperventilation from anxiety; reassurance is sufficient"]', 1, 1, '## Why the oximeter lies

```flow
Carbon monoxide binds haemoglobin with over 200 times the affinity of oxygen
   -> CARBOXYHAEMOGLOBIN
   -> oxygen CARRYING capacity falls
   -> the oxygen dissociation curve shifts LEFT (less release to tissues)
   -> binds cytochrome oxidase too, impairing cellular respiration
BUT: dissolved oxygen (pO2) is NORMAL
     and a standard PULSE OXIMETER reads carboxyhaemoglobin as
     oxyhaemoglobin -> falsely NORMAL saturation
=> measure CARBOXYHAEMOGLOBIN by CO-OXIMETRY on a blood gas sample
=> treat with HIGH-FLOW 100% OXYGEN (reduces the CO half-life from
   about 4 h to under 1 h)
=> hyperbaric oxygen is considered for loss of consciousness, neurological
   signs, pregnancy, myocardial ischaemia or a very high level
```

| Clue | Interpretation |
|---|---|
| Headache, nausea, confusion in several people in the same building | carbon monoxide |
| Cherry-red skin | a late and unreliable sign |
| Normal saturation with a metabolic acidosis | CO, cyanide or methaemoglobin |
| Severe lactic acidosis in a fire victim with soot in the airway | CYANIDE from burning plastics: give hydroxocobalamin |

> **Key point:** A normal pulse oximetry reading in a fire victim is meaningless, because the oximeter cannot distinguish carboxyhaemoglobin. Oxygen is given on clinical suspicion, before any confirmatory result.

## Cyanide in fire victims

Cyanide inhibits cytochrome c oxidase, causing a profound lactic acidosis with normal oxygenation. Hydroxocobalamin is the preferred antidote in fire victims because, unlike nitrite-based regimens, it does not cause methaemoglobinaemia in someone who may also have carbon monoxide poisoning.', '{"0": "Methylene blue treats methaemoglobinaemia, which should be considered, but the setting of a house fire with these features points first to carbon monoxide and cyanide; methylene blue would also worsen matters if carbon monoxide is present.\n\n**Would be correct if** co-oximetry had shown a raised methaemoglobin after exposure to a nitrite, dapsone or a local anaesthetic.", "2": "Drowsiness with a metabolic acidosis and a raised lactate indicates systemic poisoning, not simple irritation, and observation alone would be dangerous.\n\n**Would be correct if** the patients had been fully alert with only a cough and normal blood gases.", "3": "Smoke does not contain opioids, and the pupils and respiratory pattern of opioid toxicity are not described.\n\n**Would be correct if** the patient had had pinpoint pupils with a respiratory rate of 6.", "4": "Anxiety causes a respiratory ALKALOSIS, not a metabolic acidosis with a raised lactate.\n\n**Would be correct if** the blood gas had shown a low pCO2 with a normal lactate and a high pH."}'),
  ('PHA-0185', 'Pharmacology', 'Toxicology', 'Decontamination and elimination', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which statement about gastrointestinal decontamination in poisoning is correct?', '["Activated charcoal is most useful within an hour of ingestion of an adsorbable poison in an alert patient with a protected airway, and is useless for metals, alcohols, acids and alkalis", "Gastric lavage should be performed routinely in all overdoses", "Ipecacuanha-induced emesis is the preferred first step", "Activated charcoal adsorbs iron, lithium and ethanol effectively", "Whole bowel irrigation is used in every overdose to speed transit"]', 0, 0, '## What decontamination can and cannot do

```flow
ACTIVATED CHARCOAL
   -> large surface area adsorbs many drugs in the gut lumen
   -> most effective WITHIN 1 HOUR of ingestion
   -> later for modified-release or anticholinergic drugs that delay emptying
   -> requires an ALERT patient or a protected airway: aspiration is the danger
   -> MULTIPLE DOSES enhance elimination of carbamazepine, dapsone,
      phenobarbital, quinine and theophylline ("gut dialysis")
```

| Charcoal does NOT adsorb | - |
|---|---|
| Metals: iron, lithium, lead | - |
| Alcohols: ethanol, methanol, ethylene glycol | - |
| Strong acids and alkalis | - |
| Cyanide, organophosphates (poorly) | - |
| Potassium, fluoride | - |

| Technique | Status |
|---|---|
| Gastric lavage | abandoned except in exceptional early presentations with a life-threatening ingestion, and never routinely: risk of aspiration and oesophageal injury |
| Ipecacuanha emesis | abandoned: ineffective, delays charcoal, risks aspiration |
| Whole bowel irrigation | limited to specific cases, such as drug packets, sustained-release lithium or iron, or very large ingestions |
| Urinary alkalinisation | salicylates, phenobarbital |
| Haemodialysis | salicylates, lithium, methanol, ethylene glycol, metformin, valproate, theophylline (small, water-soluble, low protein binding, small volume of distribution) |
| Lipid emulsion | local anaesthetics, possibly other lipophilic drugs |

> **Key point:** Drugs with a very large volume of distribution, such as tricyclics and digoxin, cannot be removed by dialysis, because almost none of the drug is in the plasma. Small, water-soluble, poorly protein-bound drugs with a low volume of distribution are the dialysable ones.

## The first priority

Supportive care and airway protection matter more than any decontamination technique; the evidence of benefit for decontamination is modest, while the risk of aspiration is real.', '{"1": "Routine gastric lavage has been abandoned because it carries real risks of aspiration and injury without proven benefit.\n\n**Would be correct if** the patient had presented within minutes of a life-threatening ingestion with a protected airway, which is the only remaining exceptional indication.", "2": "Ipecacuanha is no longer used: it delays administration of charcoal, risks aspiration, and has no proven benefit.\n\n**Would be correct if** the question had asked which practice has been abandoned on safety grounds.", "3": "Charcoal does not adsorb metals or alcohols, which is one of the most examined facts about it.\n\n**Would be correct if** the poison had been a well-adsorbed drug such as paracetamol, aspirin, a tricyclic or theophylline.", "4": "Whole bowel irrigation is reserved for specific situations such as drug packets or sustained-release metal preparations, and is not used routinely.\n\n**Would be correct if** the patient had swallowed drug packets or a large quantity of a sustained-release iron or lithium preparation."}'),
  ('PHA-0186', 'Pharmacology', 'Toxicology', 'Heavy metal poisoning', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A child from an area with informal battery recycling has microcytic anaemia with basophilic stippling, abdominal pain, irritability and developmental regression. Which diagnosis and treatment apply?', '["Iron deficiency alone; oral iron is sufficient", "Mercury poisoning; penicillamine alone is used", "Lead poisoning; chelation with DMSA (succimer) or sodium calcium edetate, with dimercaprol added for encephalopathy, plus removal of the source", "Arsenic poisoning; desferrioxamine is the antidote", "Copper poisoning; zinc supplementation is the treatment"]', 2, 2, '## Lead poisoning

```flow
Lead inhibits
   -> ALA dehydratase and FERROCHELATASE in haem synthesis
      -> microcytic anaemia with BASOPHILIC STIPPLING
      -> raised zinc protoporphyrin and urinary ALA
   -> binds sulphydryl groups widely
      -> abdominal colic ("lead colic"), constipation
      -> peripheral motor neuropathy (wrist and foot drop)
      -> ENCEPHALOPATHY in children: irritability, developmental regression,
         seizures, raised intracranial pressure
      -> renal tubular damage, gout ("saturnine gout")
      -> gingival lead line, metaphyseal dense lines on radiographs
```

| Treatment | Detail |
|---|---|
| REMOVE THE SOURCE | the single most important step; survey the household and workplace |
| DMSA (succimer), oral | moderate levels; the usual first choice in children |
| Sodium calcium edetate, parenteral | higher levels |
| Dimercaprol (BAL) plus edetate | encephalopathy; dimercaprol is given FIRST so that edetate does not redistribute lead into the brain |
| D-penicillamine | an alternative oral agent |
| Supportive | treat seizures, iron and calcium deficiency (which increase lead absorption) |

| Metal | Chelator |
|---|---|
| Lead | DMSA, sodium calcium edetate, dimercaprol, penicillamine |
| Mercury, arsenic, gold | DMSA, DMPS, dimercaprol (NOT for organic mercury) |
| Copper (Wilson disease) | penicillamine, trientine, zinc |
| Iron | desferrioxamine, deferasirox, deferiprone |

> **Key point:** Lead is a public health as well as a clinical problem: sources include informal battery recycling, old paint, contaminated spices and cosmetics (surma, kajal), traditional remedies, and lead-glazed pottery, all of which are relevant in Pakistan. Screening of siblings and household contacts is essential.

## Why iron matters

Iron and calcium deficiency increase intestinal lead absorption through shared transporters, so correcting them reduces further uptake.', '{"0": "Basophilic stippling with colic, irritability and developmental regression is not simple iron deficiency, and treating it as such leaves the child exposed to continuing lead poisoning.\n\n**Would be correct if** the anaemia had been isolated with no neurological or abdominal features and a low ferritin.", "1": "Mercury poisoning causes tremor, gingivitis, erethism (behavioural change), acrodynia in children and renal damage, and penicillamine is not the mainstay; the blood film findings here point to lead.\n\n**Would be correct if** the child had had a pink painful desquamating rash of the hands and feet with irritability, suggesting acrodynia.", "3": "Arsenic poisoning causes gastroenteritis, a garlic odour, Mees lines on the nails, a painful sensorimotor neuropathy and skin changes; desferrioxamine chelates iron, not arsenic.\n\n**Would be correct if** the patient had had chronic arsenic exposure from contaminated groundwater with hyperkeratosis and pigmentation changes.", "4": "Copper accumulation in Wilson disease causes liver disease, Kayser-Fleischer rings and movement disorders, and zinc is used as maintenance rather than for acute poisoning.\n\n**Would be correct if** the child had had liver disease with a movement disorder and a low caeruloplasmin."}'),
  ('PHA-0187', 'Pharmacology', 'Toxicology', 'Snake and scorpion envenomation', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient bitten by a viper in rural Sindh has a swollen limb, bleeding gums and a non-clotting 20-minute whole blood clotting test. What is the correct management?', '["Intravenous polyvalent antivenom with facilities to treat anaphylaxis, immobilisation of the limb, no tourniquet or incision, and repeat clotting testing to guide further doses", "A tight arterial tourniquet above the bite and incision to drain the venom", "Fresh frozen plasma alone, which corrects the coagulopathy without antivenom", "Antibiotics and tetanus toxoid alone, since the coagulopathy resolves spontaneously", "Oral antihistamines and observation, since viper bites are rarely serious"]', 0, 0, '## Viper envenomation

```flow
Viper venom (Russell''s viper, saw-scaled viper, Echis)
   -> local: swelling, pain, blistering, necrosis, compartment syndrome
   -> HAEMOTOXIC: consumption coagulopathy, incoagulable blood
      -> gum bleeding, haematuria, intracranial haemorrhage
   -> acute kidney injury (direct toxicity, haemoglobinuria, hypotension)
Cobra and krait (elapid) venom
   -> NEUROTOXIC: ptosis, bulbar and respiratory muscle paralysis
      -> airway support is the priority; neostigmine may help with cobra bites
```

| Do | Do NOT |
|---|---|
| Reassure and immobilise the limb, splint at heart level | apply a tight arterial tourniquet |
| Transport urgently to a facility with antivenom | incise, suck, cauterise or apply chemicals |
| Give antivenom for systemic envenoming or severe local swelling | give antivenom for a bite with no signs of envenoming |
| Have adrenaline, oxygen and resuscitation ready: antivenom reactions are common | delay antivenom for a test dose, which does not predict reactions |
| Repeat the 20-minute whole blood clotting test every 6 h and redose if still incoagulable | transfuse blood products before antivenom, as they will simply be consumed |
| Give tetanus prophylaxis; antibiotics only if infection develops | - |

> **Key point:** The 20-minute whole blood clotting test is a simple bedside measure of coagulopathy that guides both the decision to give antivenom and the need for repeat doses, and it is practical in settings without laboratory support.

## Blood products come after antivenom

Clotting factors given before the venom is neutralised are consumed immediately; antivenom first, then products if bleeding continues.', '{"1": "Arterial tourniquets cause limb ischaemia and a surge of venom on release, and incision increases bleeding and infection; both are harmful traditional practices.\n\n**Would be correct if** the question had asked which practices must be avoided.", "2": "Clotting factors are consumed by circulating venom; antivenom must be given first to neutralise it.\n\n**Would be correct if** bleeding had continued after adequate antivenom, where blood products are then useful.", "3": "Viper coagulopathy with systemic bleeding is life threatening and requires antivenom; it does not reliably resolve on its own.\n\n**Would be correct if** there had been a dry bite with no local or systemic signs after prolonged observation.", "4": "Viper bites with incoagulable blood are a medical emergency with a significant mortality.\n\n**Would be correct if** the bite had been from a non-venomous snake with no signs of envenoming."}'),
  ('PHA-0188', 'Pharmacology', 'Toxicology', 'Pesticide and chemical poisoning', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient who ingested a herbicide develops oral ulceration, then progressive breathlessness over several days with worsening hypoxia and pulmonary fibrosis. Which poison is this, and what must be avoided in management?', '["Organophosphate; atropine must be avoided", "Carbon monoxide; oxygen must be avoided", "Chlorine gas; corticosteroids must be avoided", "Paraquat; supplemental oxygen must be avoided unless hypoxia is severe, because oxygen accelerates free radical lung injury", "Methanol; fomepizole must be avoided"]', 3, 3, '## Paraquat

```flow
Paraquat is concentrated in ALVEOLAR type I and II cells
 by the polyamine transporter
   -> redox cycling
   -> superoxide and hydroxyl radicals
   -> lipid peroxidation
   -> early: oral and oesophageal ulceration, renal and hepatic failure
   -> days later: PROGRESSIVE PULMONARY FIBROSIS, usually fatal
=> OXYGEN FEEDS THE RADICAL REACTION
   -> supplemental oxygen is WITHHELD unless the patient is severely hypoxic
      (and then given at the lowest effective concentration)
=> early activated charcoal or Fuller''s earth
=> supportive care; immunosuppression and antioxidants have been tried
   with little benefit
=> mortality is very high with significant ingestion
```

| Poison | Counterintuitive management point |
|---|---|
| Paraquat | restrict oxygen |
| Tricyclics | give sodium bicarbonate, avoid antiarrhythmics |
| Beta blockers | glucagon, not just adrenaline |
| Digoxin | never give calcium for the hyperkalaemia |
| Toxic alcohols | ethanol is a valid antidote |
| Local anaesthetics | lipid emulsion |
| Salicylates | alkalinise, correct potassium first |
| Organophosphates | atropine titrated to secretions, plus pralidoxime |

> **Key point:** Paraquat is one of the few poisonings in which oxygen is harmful rather than helpful, because the injury is driven by oxygen-dependent free radical generation. This makes it a favourite examination question.

## Prevention matters most

Paraquat has been banned or restricted in many countries precisely because no effective treatment exists, and restricting access to it reduces suicide mortality more than any clinical intervention.', '{"0": "Atropine is essential in organophosphate poisoning and is titrated against secretions; withholding it would be fatal.\n\n**Would be correct if** the question had asked what to give rather than what to avoid in organophosphate poisoning.", "1": "High-flow oxygen is the specific treatment for carbon monoxide poisoning, which also does not cause pulmonary fibrosis over days.\n\n**Would be correct if** the patient had been rescued from a fire with a raised carboxyhaemoglobin.", "2": "Chlorine gas causes immediate airway irritation and pulmonary oedema rather than a delayed fibrosis, and corticosteroids are sometimes used rather than avoided.\n\n**Would be correct if** the patient had had acute bronchospasm and pulmonary oedema immediately after inhaling a chlorine-releasing cleaning mixture.", "4": "Fomepizole is the antidote for methanol poisoning, and methanol causes blindness and acidosis rather than pulmonary fibrosis.\n\n**Would be correct if** the patient had had visual loss with a high anion and osmolar gap acidosis."}'),
  ('PHA-0189', 'Pharmacology', 'Toxicology', 'Drug misuse and recreational toxicity', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A young man at a concert is brought in agitated with a temperature of 40.5 degrees, dilated pupils, a sodium of 122 mmol/L and a creatine kinase of 20,000. Which substance is most likely, and what is the priority?', '["Heroin; naloxone is the priority", "Alcohol withdrawal; chlordiazepoxide alone is sufficient", "MDMA (ecstasy); active cooling, benzodiazepines for agitation, careful management of hyponatraemia and of rhabdomyolysis", "Cannabis; reassurance alone is needed", "Benzodiazepine overdose; flumazenil is the priority"]', 2, 2, '## MDMA toxicity

```flow
MDMA releases serotonin, noradrenaline and dopamine
   -> euphoria, agitation, dilated pupils, tachycardia, hypertension
   -> HYPERTHERMIA (muscle activity, dancing, hot environment,
      impaired thermoregulation) -> can exceed 42 degrees
   -> RHABDOMYOLYSIS -> acute kidney injury, hyperkalaemia
   -> HYPONATRAEMIA: SIADH-like ADH release plus large volumes of
      water drunk to prevent dehydration -> seizures, cerebral oedema
   -> serotonin syndrome features; disseminated intravascular coagulation
   -> hepatic failure, cardiac arrhythmia
PRIORITIES
   1. ACTIVE COOLING: the single most important intervention
   2. benzodiazepines for agitation and to reduce heat production
   3. intravenous fluids guided by sodium and renal function
   4. hyponatraemia with seizures -> hypertonic saline; otherwise fluid restriction
   5. dantrolene for extreme hyperthermia unresponsive to cooling
   6. monitor potassium, creatine kinase, coagulation, liver and renal function
```

| Substance | Picture |
|---|---|
| MDMA | hyperthermia, hyponatraemia, rhabdomyolysis, serotonergic features |
| Cocaine and amphetamines | hypertension, chest pain, arrhythmia, stroke, seizures, hyperthermia; avoid beta blockers alone in cocaine chest pain |
| Opioids | pinpoint pupils, respiratory depression |
| Gamma-hydroxybutyrate | deep coma with abrupt full recovery |
| Ketamine | dissociation, bladder damage with chronic use |
| Synthetic cannabinoids | agitation, psychosis, seizures, renal injury |

> **Key point:** Hyperthermia determines survival in sympathomimetic toxicity, and physical cooling plus benzodiazepines does more than any antidote. Antipsychotics are avoided because they lower the seizure threshold and impair thermoregulation further.

## The hyponatraemia trap

Giving large volumes of hypotonic fluid to a patient with MDMA-induced SIADH worsens the hyponatraemia and can precipitate fatal cerebral oedema, so the sodium must be checked before fluids are poured in.', '{"0": "Heroin causes respiratory depression with pinpoint pupils, not hyperthermia with dilated pupils and agitation.\n\n**Would be correct if** the patient had been unresponsive with a respiratory rate of 6 and pinpoint pupils.", "1": "Alcohol withdrawal causes tremor, hallucinations and seizures, but not this degree of hyperthermia with hyponatraemia and massive rhabdomyolysis in this setting.\n\n**Would be correct if** the patient had stopped drinking 48 hours earlier with tremor, sweating and visual hallucinations.", "3": "Cannabis does not cause hyperthermia, hyponatraemia or rhabdomyolysis, and this patient is critically ill.\n\n**Would be correct if** the patient had been anxious and tachycardic with normal temperature and biochemistry.", "4": "Benzodiazepine overdose causes sedation rather than agitation and hyperthermia, and flumazenil is avoided in mixed overdoses.\n\n**Would be correct if** the patient had been isolated benzodiazepine overdose with no co-ingestion and no seizure risk."}'),
  ('PHA-0190', 'Pharmacology', 'Toxicology', 'Risk assessment in poisoning', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient presents 6 hours after taking an unknown quantity of paracetamol tablets. Which approach to assessment and treatment is correct?', '["Measure the level immediately on arrival whatever the time since ingestion, and treat only if it is above the line", "Wait 24 hours and treat only if the transaminases are raised", "Treat only if the patient is symptomatic", "Give activated charcoal alone, since it is within 8 hours", "Measure the paracetamol concentration at 4 hours or later and plot it on the treatment nomogram, starting N-acetylcysteine without waiting if the ingestion was staggered, the timing is uncertain or the dose was large"]', 0, 4, '## Paracetamol risk assessment

```flow
SINGLE acute overdose at a KNOWN time
   -> measure the paracetamol concentration at 4 HOURS OR LATER
      (earlier levels are uninterpretable: absorption is incomplete)
   -> plot on the nomogram
   -> above the treatment line -> N-acetylcysteine
   -> presenting after 8 h with a potentially toxic dose
      -> START NAC IMMEDIATELY, then stop it if the level is below the line
         (NAC''s effectiveness falls sharply after 8 h)

STAGGERED overdose, UNKNOWN timing, or a modified-release preparation
   -> the nomogram CANNOT be used
   -> treat on the history, with ALT, INR and paracetamol level
```

| Threshold and marker | Detail |
|---|---|
| Potentially toxic dose | about 150 mg/kg, or 75 mg/kg in higher-risk patients |
| INR and ALT | the best early markers of hepatic injury |
| Acidosis, rising creatinine, encephalopathy | severe toxicity; transplant criteria |
| NAC regimen | intravenous, now commonly a 12-hour two-bag regimen; anaphylactoid reactions are rate related, treated by slowing the infusion, not by abandoning it |

> **Key point:** When in doubt, start N-acetylcysteine. It is safe, and the only thing that cannot be recovered is lost time: effectiveness falls sharply after 8 hours and the nomogram cannot be applied to staggered or unknown-time ingestions.

## Assessing the person, not only the poison

Every presentation with intentional overdose needs a risk assessment for further self-harm and suicide, a mental state examination, consideration of capacity, and a safety plan with mental health input; the medical treatment is only part of the care.', '{"0": "A level taken before 4 hours cannot be interpreted because absorption is incomplete, and the nomogram does not apply to staggered or uncertain-timing ingestions.\n\n**Would be correct if** the ingestion had been a single overdose and the sample taken at or after 4 hours.", "1": "Waiting 24 hours forfeits the window in which N-acetylcysteine is most effective; by the time transaminases rise, significant injury has already occurred.\n\n**Would be correct if** the patient had presented late with established hepatic injury, where N-acetylcysteine is still given but the opportunity for prevention has gone.", "2": "Paracetamol overdose is characteristically asymptomatic for the first 24 hours, which is precisely why treatment is based on the dose, timing and level rather than on symptoms.\n\n**Would be correct if** the poison had been one whose toxicity is immediately apparent, which paracetamol is not.", "3": "Charcoal is useful within about an hour of ingestion and has little value at 6 hours; it does not replace N-acetylcysteine.\n\n**Would be correct if** the patient had presented within an hour of a large ingestion, where charcoal is given in addition to assessment."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO questions
  (id, subject, chapter, topic, difficulty, source, stem, options, answer, answer_key, why, wrong, stage, free, mdcat, checks, writer_id, created_at, updated_at)
SELECT s.column1, s.column2, s.column3, s.column4, s.column5, s.column6, s.column7, s.column8, s.column9, s.column10, s.column11, s.column12,
  'live', 0, 0, '[]', u.id, unixepoch() * 1000, unixepoch() * 1000
FROM (VALUES
  ('PHA-0191', 'Pharmacology', 'Toxicology', 'Lithium toxicity', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on long-term lithium presents with a level of 3.4 mmol/L, confusion, coarse tremor and seizures after several days of diarrhoea. Which treatment is indicated?', '["Haemodialysis, because lithium is small, water soluble, not protein bound and has a small volume of distribution", "Activated charcoal, which adsorbs lithium effectively", "Forced diuresis with furosemide", "Sodium bicarbonate to alkalinise the urine", "N-acetylcysteine as a free radical scavenger"]', 0, 0, '## Why lithium is dialysable

```flow
Dialysability depends on:
   small molecular size            lithium: very small (an ion)
   water solubility                 yes
   low protein binding              zero
   small volume of distribution     0.7 to 1 L/kg
=> HAEMODIALYSIS is highly effective and is the definitive treatment
   for severe lithium toxicity
   -> indicated for level above about 4 mmol/L, or above 2.5 with
      neurological features, renal failure or an inability to excrete
   -> rebound rise can follow as lithium leaves cells, so repeat sessions
      and repeat levels are needed
```

| Also dialysable (small, water soluble, low binding, low Vd) | Not dialysable (large Vd or highly bound) |
|---|---|
| Lithium, salicylates, methanol, ethylene glycol, metformin, valproate (at high levels), theophylline, phenobarbital | tricyclics, digoxin, benzodiazepines, opioids, beta blockers (mostly), paracetamol in practice |

| Precipitants of lithium toxicity | Mechanism |
|---|---|
| Diarrhoea, vomiting, dehydration, hot weather, low-salt diet | sodium depletion increases proximal lithium reabsorption |
| Thiazides, ACE inhibitors, ARBs, NSAIDs, metronidazole | reduced clearance |
| Renal impairment | reduced excretion |

| Toxic features by severity | - |
|---|---|
| Mild (1.5 to 2.5): coarse tremor, nausea, vomiting, diarrhoea, ataxia |
| Moderate to severe (above 2.5): confusion, myoclonus, hyperreflexia, seizures, arrhythmia, renal failure, coma |
| Long-term: nephrogenic diabetes insipidus, hypothyroidism, hyperparathyroidism, chronic kidney disease |

> **Key point:** Charcoal does not bind lithium at all, so decontamination is ineffective; dialysis is the treatment. Intravenous saline restores volume and improves clearance in milder cases.

## Why "SILENT" matters

Persistent cerebellar and cognitive deficits after severe toxicity (the syndrome of irreversible lithium-effectuated neurotoxicity) can be permanent, which is why dialysis is not delayed in a patient with neurological features.', '{"1": "Activated charcoal does not adsorb lithium or any metal ion; this is one of the standard exceptions.\n\n**Would be correct if** the poison had been carbamazepine, theophylline or dapsone, where multiple-dose charcoal does enhance elimination.", "2": "Loop diuretics cause further sodium and water depletion, which increases proximal lithium reabsorption and worsens toxicity.\n\n**Would be correct if** the patient had been fluid overloaded during resuscitation, where diuresis may be needed for a different reason.", "3": "Urinary alkalinisation does not meaningfully enhance lithium excretion; it is used for salicylates and phenobarbital.\n\n**Would be correct if** the poisoning had been salicylate overdose.", "4": "N-acetylcysteine is the paracetamol antidote and has no role in lithium toxicity.\n\n**Would be correct if** the overdose had been paracetamol."}'),
  ('PHA-0192', 'Pharmacology', 'Toxicology', 'Theophylline toxicity', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient on theophylline is given clarithromycin and develops vomiting, tachycardia, a potassium of 2.6 mmol/L and a seizure. Which mechanism and which treatment apply?', '["Clarithromycin induces theophylline metabolism, causing withdrawal symptoms", "The hypokalaemia is unrelated to theophylline", "Calcium gluconate is the specific antidote", "Atropine should be given for the tachycardia", "Clarithromycin inhibits CYP1A2 and CYP3A4, raising theophylline levels; treatment is supportive with benzodiazepines, potassium replacement, a beta blocker for tachyarrhythmia in selected cases, multiple-dose charcoal and dialysis if severe"]', 0, 4, '## Theophylline: a narrow therapeutic index drug

```flow
Theophylline is a non-selective phosphodiesterase inhibitor and
adenosine receptor antagonist
   -> therapeutic range 10 to 20 mg/L; toxicity often above 25
   -> metabolised by CYP1A2 (and CYP3A4)
INHIBITORS raise the level:  ciprofloxacin, macrolides, cimetidine,
   fluvoxamine, allopurinol, oral contraceptives, verapamil,
   HEART FAILURE and LIVER DISEASE, viral infection, STOPPING SMOKING
INDUCERS lower it: smoking, rifampicin, phenytoin, carbamazepine, alcohol
```

| Toxic feature | Mechanism |
|---|---|
| Vomiting, agitation, tremor | adenosine antagonism and catecholamine release |
| Tachycardia, supraventricular and ventricular arrhythmia | beta stimulation |
| HYPOKALAEMIA (often profound), hypomagnesaemia, hypophosphataemia | catecholamine-driven intracellular shift |
| Hyperglycaemia, metabolic acidosis | - |
| SEIZURES | often difficult to control; a marker of severe toxicity |

| Treatment | Detail |
|---|---|
| Multiple-dose activated charcoal | theophylline is well adsorbed and recirculates |
| Benzodiazepines for seizures | phenytoin is ineffective |
| Potassium and magnesium replacement | the shift reverses, so replace cautiously and recheck |
| Beta blocker (short acting, e.g. esmolol) | for tachyarrhythmia with hypotension, under specialist supervision |
| Haemodialysis | severe toxicity, seizures, arrhythmia, very high level, or chronic toxicity in the elderly |

> **Key point:** Chronic toxicity in an older patient is more dangerous at a lower level than acute overdose in a young one, because the drug is already distributed into tissues; the level alone must not be used to judge severity.

## Smoking cessation is a drug interaction

Stopping smoking removes CYP1A2 induction and raises theophylline (and clozapine and olanzapine) levels within days, which is a frequently missed cause of toxicity in hospital.', '{"0": "Clarithromycin inhibits rather than induces these enzymes, and theophylline has no withdrawal syndrome of this kind.\n\n**Would be correct if** the added drug had been rifampicin or the patient had started smoking, both of which lower the level and risk loss of asthma control.", "1": "Hypokalaemia is a characteristic and often profound feature of theophylline toxicity, caused by catecholamine-driven intracellular potassium shift.\n\n**Would be correct if** the potassium had been low from an unrelated cause such as a diuretic, which would be an additional rather than the primary explanation.", "2": "There is no specific antidote; treatment is supportive with charcoal and, in severe cases, dialysis.\n\n**Would be correct if** the poisoning had been with a calcium channel blocker, where calcium is used.", "3": "Atropine would increase the heart rate further; the tachycardia is sympathetically driven and a short-acting beta blocker is used in selected cases.\n\n**Would be correct if** the patient had been bradycardic from organophosphate or beta blocker poisoning."}'),
  ('PHA-0193', 'Pharmacology', 'Toxicology', 'Occupational and environmental toxicology', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A worker in a cotton textile mill develops chest tightness and breathlessness that is worst on the first day back after a break and improves through the week. Which diagnosis fits, and what is the principle of management?', '["Occupational asthma, in which symptoms are always worst at the end of the working week", "Silicosis, which causes reversible airflow obstruction", "Byssinosis from cotton dust exposure; the principle is control of exposure at source, with removal from exposure if symptoms persist", "Asbestosis, which improves on returning to work", "Simple bronchitis unrelated to work"]', 2, 2, '## Occupational lung disease by exposure

```flow
BYSSINOSIS (cotton, flax, hemp dust)
   -> "Monday fever": chest tightness and breathlessness WORST on the
      first day back after a break, improving through the week
   -> endotoxin-mediated airway inflammation and tolerance
   -> chronic exposure -> fixed airflow obstruction
=> MANAGEMENT HIERARCHY (applies to all occupational disease)
   1. ELIMINATE the hazard
   2. SUBSTITUTE a safer material
   3. ENGINEERING controls: enclosure, local exhaust ventilation
   4. ADMINISTRATIVE controls: job rotation, reduced exposure time
   5. PERSONAL PROTECTIVE EQUIPMENT (the LAST resort, not the first)
   plus health surveillance, and removal from exposure if disease persists
```

| Exposure | Disease |
|---|---|
| Cotton, flax, hemp dust | byssinosis |
| Silica (sandblasting, stone cutting, mining) | silicosis, raised TB risk, lung cancer |
| Asbestos | asbestosis, pleural plaques, mesothelioma, lung cancer |
| Coal dust | coal workers'' pneumoconiosis, progressive massive fibrosis |
| Isocyanates (paint spraying), flour, latex, wood dust | OCCUPATIONAL ASTHMA: worse through the working week, better at weekends and on holiday |
| Mouldy hay, bird proteins | hypersensitivity pneumonitis |
| Beryllium, cobalt | granulomatous lung disease |

> **Key point:** The temporal pattern distinguishes the diseases. Occupational asthma improves away from work and worsens cumulatively through the week; byssinosis is characteristically worst on the first day back, because tolerance develops with continued exposure.

## Prevention is the treatment

Occupational lung disease is almost entirely preventable, and in Pakistan''s large textile, brick kiln, stone crushing and ship breaking industries, exposure control and surveillance would prevent far more disease than any treatment.', '{"0": "Occupational asthma typically worsens cumulatively through the working week and improves at weekends and holidays, the opposite of the first-day pattern described.\n\n**Would be correct if** the symptoms had built up through the week and cleared during a holiday, as with isocyanate or flour dust asthma.", "1": "Silicosis causes progressive irreversible fibrosis with restrictive physiology, not day-to-day variability.\n\n**Would be correct if** the worker had been sandblasting or stone cutting with progressive breathlessness and nodular upper zone shadowing.", "3": "Asbestosis is a progressive fibrosis that does not improve with continued exposure, and the latency is decades.\n\n**Would be correct if** the worker had had decades of asbestos exposure with basal fibrosis and finger clubbing.", "4": "The clear relation to the work pattern points firmly to an occupational cause, and dismissing it forfeits the opportunity to prevent irreversible obstruction and to protect co-workers.\n\n**Would be correct if** the symptoms had shown no relation to work and there had been another obvious cause such as smoking alone."}'),
  ('PHA-0194', 'Pharmacology', 'Toxicology', 'Poisoning in children', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A 2-year-old has swallowed an unknown number of tablets from a grandparent''s medicine box. Which classes can be lethal to a toddler in a dose of one or two tablets?', '["Paracetamol and ibuprofen, which are the most dangerous in small numbers", "Vitamin supplements and antacids", "Topical emollients and antihistamine syrups", "Oral rehydration salts and probiotics", "Calcium channel blockers, tricyclic antidepressants, opioids including methadone, sulphonylureas, theophylline and some antimalarials"]', 0, 4, '## "One pill can kill"

```flow
A toddler weighs about 10 to 12 kg
   -> an adult dose is a massive overdose per kilogram
   -> and many adult tablets are modified release
Classes lethal in one or two tablets:
   CALCIUM CHANNEL BLOCKERS (verapamil, diltiazem, amlodipine)
      -> refractory hypotension and bradycardia
   TRICYCLIC ANTIDEPRESSANTS
      -> seizures, broad QRS, arrhythmia
   OPIOIDS, especially METHADONE and modified-release preparations
      -> prolonged respiratory depression
   SULPHONYLUREAS
      -> delayed and prolonged HYPOGLYCAEMIA (admit and observe, give
         glucose and octreotide; a single normal glucose is not reassuring)
   THEOPHYLLINE, CLONIDINE, beta blockers (propranolol, sotalol)
   CHLOROQUINE and hydroxychloroquine, quinine
   CAMPHOR, oil of wintergreen (methyl salicylate), benzocaine
   IRON tablets
```

| Point | Detail |
|---|---|
| All such children are admitted and observed, even if asymptomatic | toxicity is often delayed |
| Sulphonylurea ingestion needs at least 12 to 24 h of glucose monitoring | hypoglycaemia can be delayed and recurrent |
| Modified-release preparations need longer observation | - |
| Always ask what else is in the house and whether siblings are affected | - |
| Consider safeguarding and give prevention advice | child-resistant containers, high storage, blister packs |

> **Key point:** A single normal blood glucose does not exclude sulphonylurea toxicity, and a well-looking child after a calcium channel blocker or methadone ingestion can deteriorate hours later; observation is based on the drug, not on how the child looks on arrival.

## Prevention

Most paediatric poisoning is exploratory and preventable: child-resistant closures, storing medicines out of reach and sight, not transferring medicines into unlabelled containers, and safe disposal of unused drugs.', '{"0": "Paracetamol and ibuprofen in one or two tablets are rarely dangerous to a toddler by weight; the lethal-in-one-tablet classes are quite different.\n\n**Would be correct if** the child had taken a large quantity of paracetamol, where weight-based thresholds apply.", "1": "Antacids and most vitamin supplements are of low toxicity, with the important exception of iron-containing preparations.\n\n**Would be correct if** the supplement had contained iron, which is genuinely dangerous in overdose.", "2": "Emollients are non-toxic, and antihistamine syrups cause sedation or antimuscarinic effects rather than death in one or two doses.\n\n**Would be correct if** a large volume of a sedating antihistamine had been taken, where significant toxicity can occur.", "3": "Oral rehydration salts and probiotics are not dangerous in small amounts.\n\n**Would be correct if** a very large quantity of concentrated salt had been ingested, causing hypernatraemia."}'),
  ('PHA-0195', 'Pharmacology', 'Toxicology', 'Therapeutic drug monitoring', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which combination of drug properties makes therapeutic drug monitoring worthwhile, and which drugs are routinely monitored?', '["A wide therapeutic index with an obvious clinical endpoint; examples are paracetamol and amoxicillin", "Any drug given intravenously, regardless of its properties", "Drugs with a clear clinical marker of effect, such as warfarin and insulin", "A narrow therapeutic index, a reliable relationship between concentration and effect, wide interpatient variability and no easy clinical marker; examples are digoxin, lithium, phenytoin, theophylline, gentamicin, vancomycin, ciclosporin and tacrolimus", "Only drugs that are renally cleared"]', 3, 3, '## When a level is worth measuring

```flow
Measure a level when ALL of the following hold:
   1. NARROW therapeutic index (toxic and effective ranges are close)
   2. Concentration correlates with effect better than the dose does
   3. Wide INTERPATIENT variability in kinetics
   4. NO easy clinical or simpler laboratory marker of effect
   5. An assay exists, and the result will change management
```

| Routinely monitored | Reason |
|---|---|
| Digoxin | narrow index; level interpreted with potassium and renal function |
| Lithium | very narrow index; 12 h post-dose sample |
| Phenytoin | saturable kinetics; correct for albumin |
| Theophylline | narrow index, many interactions |
| Aminoglycosides | concentration-dependent killing, time-dependent toxicity |
| Vancomycin | trough or AUC guided |
| Ciclosporin, tacrolimus, sirolimus | rejection against toxicity, many interactions |
| Methotrexate (high dose) | guides folinic acid rescue |
| Some antiepileptics and antiretrovirals, voriconazole | variability or adherence questions |

| NOT routinely monitored by level | Because |
|---|---|
| Warfarin | the INR measures the EFFECT directly |
| Insulin and oral hypoglycaemics | glucose measures the effect |
| Antihypertensives | blood pressure measures the effect |
| Levothyroxine | TSH measures the effect |
| Most antibiotics | clinical response and culture suffice |

> **Key point:** Timing is as important as the number: a trough sample before the next dose for most drugs, 12 hours post-dose for lithium, at least 6 hours post-dose for digoxin, and at steady state (after four to five half-lives) unless toxicity is suspected.

## Interpreting a level

A level is interpreted alongside the clinical picture, the timing of the sample, renal and hepatic function, albumin (for highly bound drugs such as phenytoin), and interacting drugs. Treating a number rather than a patient is a common error.', '{"0": "Drugs with a wide therapeutic index and an obvious endpoint are precisely those that do NOT need monitoring; the paracetamol level is measured in overdose, which is risk assessment rather than therapeutic monitoring.\n\n**Would be correct if** the question had asked which drugs do not need routine level monitoring.", "1": "The route of administration is irrelevant; it is the drug''s therapeutic index and variability that matter.\n\n**Would be correct if** the question had asked which drugs need careful infusion rate control, which is a separate issue.", "2": "A clear clinical marker of effect removes the need for a drug level, which is exactly why warfarin and insulin are monitored by INR and glucose rather than by concentration.\n\n**Would be correct if** the question had asked which drugs are monitored by their effect rather than their level.", "4": "Renal clearance matters for dosing, but hepatically cleared drugs such as phenytoin, theophylline and ciclosporin are also monitored.\n\n**Would be correct if** the question had asked which drugs need dose adjustment in renal impairment."}'),
  ('PHA-0196', 'Pharmacology', 'Toxicology', 'Methaemoglobinaemia', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient given a local anaesthetic spray before endoscopy becomes cyanosed with a saturation of 85% that does not improve on high-flow oxygen, with chocolate-brown blood and a normal arterial pO2. Which diagnosis and treatment apply?', '["Pulmonary embolism; thrombolysis is given", "Methaemoglobinaemia; methylene blue is given, and G6PD status matters because methylene blue can cause haemolysis in deficiency", "Carbon monoxide poisoning; hyperbaric oxygen is given", "Right-to-left shunt; urgent echocardiography is the priority", "Cyanide poisoning; hydroxocobalamin is given"]', 1, 1, '## The oxygen-refractory cyanosis

```flow
An oxidising drug converts haem iron from Fe2+ to Fe3+
   -> METHAEMOGLOBIN
   -> cannot bind oxygen
   -> and shifts the remaining haem''s curve LEFT (less release to tissues)
   -> CYANOSIS that does NOT respond to oxygen
   -> arterial pO2 is NORMAL (dissolved oxygen is unaffected)
   -> pulse oximetry reads around 85% regardless of the true value
      (equal absorbance at both oximeter wavelengths)
   -> blood looks CHOCOLATE BROWN and does not redden in air
   => diagnose by CO-OXIMETRY (methaemoglobin level)
   => METHYLENE BLUE 1 to 2 mg/kg: accelerates reduction back to Fe2+
      via NADPH methaemoglobin reductase
   => in G6PD deficiency methylene blue is ineffective AND causes haemolysis
      -> use ascorbic acid, exchange transfusion or hyperbaric oxygen
```

| Drug causes | - |
|---|---|
| Local anaesthetics: BENZOCAINE, prilocaine, lidocaine (high dose) |
| Dapsone, primaquine, chloroquine |
| Nitrates and nitrites, including amyl nitrite and contaminated well water |
| Sulphonamides, nitrofurantoin, metoclopramide (in infants), aniline dyes, naphthalene |

| Level | Features |
|---|---|
| Under 15% | often asymptomatic |
| 20 to 30% | cyanosis, headache, fatigue |
| 30 to 50% | dyspnoea, confusion |
| Over 50% | acidosis, arrhythmia, seizures, coma |
| Over 70% | usually fatal |

> **Key point:** Cyanosis with a normal arterial pO2 and a saturation that will not rise on oxygen is the classic triad, and the pulse oximeter characteristically sticks around 85% whatever the true saturation. This is a favourite examination scenario.

## Infants are especially vulnerable

Fetal haemoglobin is more readily oxidised and NADH methaemoglobin reductase activity is lower, which is why nitrate-contaminated water causes "blue baby syndrome".', '{"0": "Pulmonary embolism causes a LOW arterial pO2 and the saturation usually improves at least partly with oxygen; the blood is not chocolate brown.\n\n**Would be correct if** the patient had had pleuritic pain, a raised respiratory rate and a low pO2 with a compatible CT pulmonary angiogram.", "2": "Carbon monoxide poisoning gives a FALSELY NORMAL oximetry reading rather than a fixed low one, and there is no history of exposure here.\n\n**Would be correct if** the patient had been rescued from a fire or a faulty heater with a raised carboxyhaemoglobin.", "3": "A right-to-left shunt causes cyanosis with a low pO2 that does not correct fully with oxygen, but it would not produce chocolate-brown blood or a normal pO2, and it does not appear suddenly after a drug.\n\n**Would be correct if** the cyanosis had been long-standing with clubbing and a known congenital heart lesion.", "4": "Cyanide poisoning causes a profound lactic acidosis with normal oxygenation and a normal appearance to the blood, not chocolate-brown blood after a local anaesthetic.\n\n**Would be correct if** the patient had been a fire victim with soot in the airway and a severe lactic acidosis."}'),
  ('PHA-0197', 'Pharmacology', 'Toxicology', 'Adverse drug reactions', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which classification of adverse drug reactions is correct, and which type does anaphylaxis to penicillin represent?', '["Type A reactions are dose-related and predictable from the drug''s pharmacology; type B are idiosyncratic and unpredictable, and anaphylaxis is a type B reaction", "Type A reactions are idiosyncratic, and anaphylaxis is a type A reaction", "All adverse reactions are dose related, so anaphylaxis is simply an overdose", "Anaphylaxis is a type C (chronic) reaction", "Anaphylaxis is a type E (end of use) reaction"]', 0, 0, '## Classifying adverse drug reactions

| Type | Name | Features | Example |
|---|---|---|---|
| A | Augmented | dose related, predictable from pharmacology, common, low mortality; responds to dose reduction | bleeding on warfarin, bradycardia on a beta blocker, hypoglycaemia on insulin |
| B | Bizarre | NOT dose related, unpredictable, rare, high mortality; the drug must be stopped | ANAPHYLAXIS, Stevens-Johnson syndrome, agranulocytosis, malignant hyperthermia, idiosyncratic hepatitis |
| C | Chronic | related to cumulative dose and duration | steroid osteoporosis, analgesic nephropathy, amiodarone lung |
| D | Delayed | appear long afterwards | carcinogenesis, teratogenesis, tardive dyskinesia |
| E | End of use | on withdrawal | steroid adrenal crisis, beta blocker rebound, benzodiazepine withdrawal |
| F | Failure of therapy | unexpected lack of efficacy, often from interaction | oral contraceptive failure with rifampicin |

```flow
Reporting: suspected adverse reactions are reported to the national
pharmacovigilance system (the Yellow Card scheme in the UK; national
pharmacovigilance centres elsewhere, coordinated with WHO)
   -> report ALL suspected reactions to newer drugs (black triangle)
   -> report SERIOUS reactions to any drug, even if already known
   -> suspicion is enough: proof is not required
```

> **Key point:** Type A reactions account for the great majority of adverse reactions and are largely preventable through dose adjustment, interaction checking and monitoring; type B reactions are rare but carry much higher mortality and cannot be predicted from the pharmacology.

## Assessing causality

Temporal relationship, plausible mechanism, response to withdrawal (dechallenge) and recurrence on rechallenge (rarely done deliberately), together with exclusion of other causes.', '{"1": "This reverses the definitions: type A is augmented and dose related, type B is bizarre and idiosyncratic.\n\n**Would be correct if** the letters had been swapped.", "2": "Many of the most serious reactions, including anaphylaxis and severe cutaneous reactions, are not dose related at all, which is precisely why they cannot be prevented by dose reduction.\n\n**Would be correct if** every reaction had been predictable from pharmacology, which is not the case.", "3": "Type C reactions relate to cumulative dose over time, such as steroid-induced osteoporosis; anaphylaxis occurs within minutes of a single exposure.\n\n**Would be correct if** the reaction had been osteoporosis after years of corticosteroid treatment.", "4": "Type E reactions occur on stopping a drug, such as an adrenal crisis after abrupt steroid withdrawal.\n\n**Would be correct if** the patient had collapsed after suddenly stopping long-term prednisolone."}'),
  ('PHA-0198', 'Pharmacology', 'Toxicology', 'Drug interactions: mechanisms', 'hard', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which set of drugs are the most clinically important enzyme INDUCERS, and what are the typical consequences?', '["Erythromycin, ketoconazole and grapefruit juice; they reduce drug levels within hours", "Rifampicin, carbamazepine, phenytoin, phenobarbital, St John''s wort and chronic alcohol; they reduce the effect of oral contraceptives, warfarin, antiretrovirals, ciclosporin and corticosteroids, with onset over days to weeks", "Rifampicin and ciprofloxacin; both raise the levels of other drugs", "Omeprazole and cimetidine; both are potent inducers", "Enzyme induction has no clinical consequences, only inhibition does"]', 1, 1, '## Inducers and inhibitors

```flow
INDUCTION
   -> increased synthesis of CYP enzymes
   -> takes DAYS TO WEEKS to develop, and days to weeks to wear off
   -> LOWERS the level of the affected drug -> TREATMENT FAILURE
   -> stopping the inducer later causes the level to RISE -> toxicity

INHIBITION
   -> direct competition at the enzyme
   -> occurs within HOURS
   -> RAISES the level of the affected drug -> TOXICITY
```

| Inducers (remember "CRAP GPS") | Inhibitors (remember "SICKFACES.COM") |
|---|---|
| Carbamazepine | Sodium valproate |
| Rifampicin | Isoniazid |
| Alcohol (chronic) | Cimetidine |
| Phenytoin, Phenobarbital | Ketoconazole and other azoles |
| Griseofulvin | Fluconazole, Fluoxetine |
| Phenytoin | Amiodarone |
| Sulphonylureas, St John''s wort | Ciprofloxacin, Clarithromycin, Chloramphenicol |
| Smoking (CYP1A2) | Erythromycin, Ethanol (acute) |
| | Sulphonamides, Grapefruit juice, Omeprazole, Metronidazole |

| Classic consequences of induction | - |
|---|---|
| Rifampicin and the combined oral contraceptive -> pregnancy |
| Rifampicin and warfarin -> INR falls, thrombosis |
| Carbamazepine and lamotrigine -> breakthrough seizures |
| Rifampicin and ciclosporin or tacrolimus -> graft rejection |
| Rifampicin and antiretrovirals -> virological failure |
| Phenytoin and corticosteroids -> loss of control of the underlying disease |

> **Key point:** Induction''s delayed onset and offset makes it treacherous: a drug level that was fine when the inducer started can drift into failure a fortnight later, and can rebound into toxicity weeks after the inducer is stopped. Carbamazepine additionally induces its own metabolism, so its level falls over the first weeks of treatment.

## Beyond cytochrome enzymes

P-glycoprotein induction (rifampicin, St John''s wort) lowers digoxin and direct oral anticoagulant levels, and inhibition (verapamil, amiodarone, azoles, clarithromycin) raises them.', '{"0": "Erythromycin, azoles and grapefruit juice are INHIBITORS that raise drug levels, not inducers that reduce them.\n\n**Would be correct if** the question had asked about inhibitors, where these are the standard examples.", "2": "Rifampicin is an inducer that lowers levels, while ciprofloxacin is an inhibitor that raises them; they act in opposite directions.\n\n**Would be correct if** the question had asked for one inducer and one inhibitor.", "3": "Omeprazole and cimetidine are inhibitors; cimetidine is the classic example, which is why ranitidine or famotidine was preferred when interactions mattered.\n\n**Would be correct if** the question had asked about inhibitors.", "4": "Induction causes treatment failure, which can mean unplanned pregnancy, graft rejection, thrombosis, breakthrough seizures or virological failure: consequences at least as serious as those of inhibition.\n\n**Would be correct if** induced enzymes had no effect on drug levels, which is not the case."}'),
  ('PHA-0199', 'Pharmacology', 'Toxicology', 'Poisoning epidemiology and prevention', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'Which measures have the strongest evidence for reducing deaths from deliberate self-poisoning at a population level?', '["Public information campaigns alone, which are the most effective single measure", "Criminalising attempted suicide, which deters repetition", "Treating every case with activated charcoal, which prevents most deaths", "Restricting access to highly lethal agents such as pesticides, reducing pack sizes of paracetamol, and improving acute care and follow-up", "Nothing can be done, since self-poisoning reflects personal choice alone"]', 3, 3, '## Means restriction works

```flow
Self-poisoning is often IMPULSIVE and the agent used is the one AT HAND
   -> the lethality of that agent largely determines the outcome
   -> so restricting access to the most lethal agents saves lives
      without simply shifting the method
EVIDENCE
   -> banning the most toxic pesticides (paraquat, highly hazardous
      organophosphates) reduced national suicide rates in Sri Lanka,
      South Korea and Bangladesh, with no compensatory rise
   -> smaller paracetamol pack sizes reduced deaths and transplants in the UK
   -> blister packaging and limiting co-proxamol availability reduced deaths
   -> safer prescribing: smaller quantities of tricyclics and opioids to
      at-risk patients
```

| Level | Intervention |
|---|---|
| Population | regulate and withdraw highly hazardous pesticides, restrict pack sizes, safer packaging, barriers at jumping sites, responsible media reporting |
| Health system | improve acute poisoning care and antidote availability, poisons information services, training |
| Clinical | risk assessment and mental health follow-up for every presentation, treat depression and alcohol use, prescribe smaller quantities, involve family in safe storage |
| Individual | safety planning, means removal from the home, crisis contacts |

> **Key point:** This is one of the clearest examples in medicine of a population-level intervention outperforming clinical treatment. In Pakistan, where organophosphate and other pesticide self-poisoning carries very high mortality, regulation of the most hazardous compounds would prevent more deaths than any improvement in intensive care.

## Every presentation is an opportunity

A previous episode of self-harm is the strongest single predictor of suicide, so psychosocial assessment and arranged follow-up after a poisoning presentation are part of the treatment, not an optional extra.', '{"0": "Information campaigns alone have weak evidence of effect on mortality; means restriction has the strongest evidence.\n\n**Would be correct if** the campaign had been part of a wider package including means restriction and improved services.", "1": "Criminalisation deters people from seeking help, delays presentation and increases mortality; decriminalisation is recommended by the World Health Organization.\n\n**Would be correct if** the question had asked which measures are harmful.", "2": "Charcoal has only modest benefit, is useless for pesticides, alcohols and metals, and cannot substitute for preventing access to lethal agents.\n\n**Would be correct if** the ingestion had been an adsorbable drug within an hour of presentation.", "4": "Self-poisoning is strongly influenced by access, impulsivity and treatable mental illness, and both population and clinical interventions demonstrably reduce deaths.\n\n**Would be correct if** no intervention had ever been shown to change outcomes, which the pesticide bans and pack size data clearly refute."}'),
  ('PHA-0200', 'Pharmacology', 'Toxicology', 'Poisons information and supportive care', 'moderate', 'Katzung Basic and Clinical Pharmacology; Lippincott Illustrated Reviews Pharmacology; Rang and Dale''s Pharmacology', 'A patient arrives unconscious after an unknown ingestion. Which initial sequence is correct?', '["Give a cocktail of naloxone, flumazenil and glucose to all unconscious patients", "Perform gastric lavage first, before assessing the airway", "Wait for toxicology screening results before any treatment", "Airway, breathing and circulation with oxygen and monitoring, capillary glucose, temperature, an electrocardiogram and a blood gas, then a toxidrome assessment and specific antidotes as indicated", "Give activated charcoal to all unconscious patients"]', 3, 3, '## Supportive care comes first

```flow
1. AIRWAY, breathing, circulation; oxygen; cardiac monitoring; IV access
2. CAPILLARY GLUCOSE in every unconscious patient (hypoglycaemia is common,
   reversible and rapidly fatal if missed)
3. TEMPERATURE (hyperthermia and hypothermia both kill and both are treatable)
4. ELECTROCARDIOGRAM: QRS width and QT interval identify sodium channel
   blockade and torsades risk
5. BLOOD GAS with lactate, electrolytes, renal and liver function,
   paracetamol and salicylate levels (commonly co-ingested and treatable)
6. TOXIDROME assessment: pupils, skin, bowel sounds, tone, reflexes,
   respiratory rate
7. SPECIFIC ANTIDOTE if a toxidrome or history indicates one
8. Contact the POISONS INFORMATION service for anything unfamiliar
```

| Toxidrome | Pupils | Skin | Other |
|---|---|---|---|
| Opioid | pinpoint | normal | low respiratory rate, coma |
| Antimuscarinic | dilated | DRY, flushed | retention, absent bowel sounds, delirium, fever |
| Cholinergic | small | SWEATY | secretions, bradycardia, fasciculations |
| Sympathomimetic | dilated | SWEATY | tachycardia, hypertension, agitation, fever |
| Sedative | variable | normal | coma with preserved vital signs |
| Serotonergic | dilated | sweaty | CLONUS, hyperreflexia, fever, diarrhoea |

> **Key point:** Flumazenil must not be given empirically to an unconscious patient, because it precipitates seizures in mixed overdose and in dependence. Glucose and naloxone are safe and appropriate where indicated; flumazenil is not part of any "coma cocktail".

## Paracetamol and salicylate levels

These are measured in every significant unknown overdose, because both are common, often co-ingested, initially silent and specifically treatable.', '{"0": "Flumazenil in particular must not be given empirically because of the seizure risk in mixed overdose; treatment is targeted, not reflexive.\n\n**Would be correct if** glucose and naloxone alone had been given on clear clinical indication, without flumazenil.", "1": "Airway assessment always precedes any decontamination, and gastric lavage in an unprotected airway risks fatal aspiration; routine lavage has been abandoned.\n\n**Would be correct if** the question had asked which practice is dangerous.", "2": "Comprehensive toxicology screening takes hours or days, is often unavailable, and rarely changes immediate management; treatment is based on the clinical picture.\n\n**Would be correct if** the result had been needed for a specific decision such as confirming a rare poisoning retrospectively.", "4": "Charcoal in an unprotected airway risks aspiration pneumonitis, which can be fatal; it is given only to an alert patient or through a protected airway when indicated.\n\n**Would be correct if** the patient had been intubated with a recent ingestion of an adsorbable poison."}')
) AS s
JOIN users u ON u.email = 'hozaiphaa@gmail.com';

INSERT OR IGNORE INTO bank_questions (bank, question_id, subject, chapter)
SELECT b.column1, q.id, 'Pharmacology', q.chapter
FROM questions q JOIN (VALUES ('bsc'), ('fmed'), ('fsurg'), ('fgyn')) AS b
WHERE q.id BETWEEN 'PHA-0181' AND 'PHA-0200';

INSERT INTO question_counters (prefix, n) VALUES ('PHA', 200) ON CONFLICT (prefix) DO UPDATE SET n = max(n, 200);
