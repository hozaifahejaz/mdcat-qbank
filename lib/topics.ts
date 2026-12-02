/* Topic pages (/mdcat/<subject>/<chapter>/<topic>): one part of a big chapter that students search for by its own name,
   such as "digestive system MCQs" inside Human physiology. Which bank questions belong to a topic is set in
   lib/topic-match.json, which scripts/public-samples.mjs reads to pick the questions shown (the `topics` block of
   lib/public-data.json). The key points are taken from the bank's checked explanations for these questions. */
import match from "@/lib/topic-match.json";
import { data, slug, subjects, type PublicQuestion } from "@/lib/public";

type TopicText = {
  /** The name students search by. */
  name: string;
  /** Other names for it, used in the title and the text. */
  aka: string[];
  /** What the topic covers, in one line, ending without a full stop: "covers ... ". */
  covers: string;
  /** Six or so points worth knowing before an attempt. */
  points: string[];
};

const text: Record<string, TopicText> = {
  "digestive-system": {
    name: "Digestive system",
    aka: ["digestion", "human digestive system"],
    covers: "the mouth, oesophagus, stomach, small and large intestine, the liver, pancreas and bile, and the hormones that control digestion",
    points: [
      "Salivary amylase starts starch digestion in the mouth. Swallowing starts voluntarily and becomes a reflex once food reaches the back of the mouth.",
      "The oesophagus is about 25 cm long, makes no enzymes and moves food by peristalsis, waves of smooth muscle contraction.",
      "Parietal cells of the stomach secrete hydrochloric acid and chief cells secrete pepsinogen. Gastrin, released in response to protein, increases gastric juice.",
      "Acid chyme in the duodenum releases secretin, which calls for pancreatic juice. Cholecystokinin makes the gallbladder release bile.",
      "Pancreatic juice is alkaline (pH about 8) because of bicarbonate. Bile has no enzymes; its salts emulsify fats.",
      "Sugars and amino acids enter the blood capillaries of a villus. Fats enter the lacteal as chylomicrons.",
      "The large intestine has no villi and absorbs water, salts and vitamin K made by its bacteria.",
    ],
  },
  "respiratory-system": {
    name: "Respiratory system",
    aka: ["gaseous exchange", "breathing"],
    covers: "the air passages and lungs, the mechanics and control of breathing, how oxygen and carbon dioxide are carried, and lung disorders",
    points: [
      "The upper tract is the nasal cavity, pharynx and larynx. It cleans, warms and moistens air but no gas exchange happens there.",
      "The trachea is held open by C-shaped rings of cartilage. Pleural fluid lets the lungs move without friction.",
      "The diaphragm and intercostal muscles ventilate the lungs. Quiet expiration is passive, by elastic recoil.",
      "Surfactant lowers surface tension and stops alveoli collapsing. Very premature babies lack enough of it.",
      "Haemoglobin has two alpha and two beta chains and four haem groups, each carrying one O₂. A rise in CO₂ lowers its affinity for oxygen (Bohr effect).",
      "About 70% of CO₂ travels as bicarbonate, made in red cells by carbonic anhydrase.",
      "The breathing centre in the medulla responds mainly to a rise in CO₂ and H⁺ in the blood.",
    ],
  },
  "heart-and-circulation": {
    name: "Heart and circulation",
    aka: ["circulatory system", "transport in man"],
    covers: "the structure of the heart, the cardiac cycle and heartbeat, blood vessels, capillary exchange and the lymphatic system",
    points: [
      "The heart wall has three layers: epicardium, myocardium (the thickest) and endocardium. The left ventricle has the thickest wall.",
      "The right atrium receives blood from the superior and inferior venae cavae. Coronary veins drain into it through the coronary sinus.",
      "One beat lasts about 0.8 s: diastole 0.4 s, atrial systole 0.1 s, ventricular systole 0.3 s.",
      "The SA node in the right atrium starts each beat. The AV node holds the impulse about 0.1 s so the ventricles can fill.",
      "Lubb is the closing of the AV valves, dubb the closing of the semilunar valves.",
      "Cardiac output = heart rate × stroke volume. 75 beats a minute × 80 cm³ is 6 dm³ a minute.",
      "Low plasma protein weakens the osmotic pull at the venous end of capillaries, so fluid stays in the tissues (oedema).",
    ],
  },
  "skeleton-and-muscles": {
    name: "Skeleton and muscles",
    aka: ["support and movement", "bones, joints and muscles"],
    covers: "bone and cartilage, bone cells and joints, arthritis, the kinds of muscle and how a muscle contracts",
    points: [
      "Bone matrix is collagen (flexibility) with calcium phosphate crystals (hardness). Compact bone is built of Haversian systems.",
      "Osteoblasts form bone and become osteocytes once trapped in their matrix. Osteoclasts break bone down.",
      "Cartilage has no blood vessels in its matrix, so it heals slowly. Skull sutures are fibrous joints that do not move.",
      "Osteoarthritis is wearing away of articular cartilage. Rheumatoid arthritis is autoimmune. Gout is uric acid crystals.",
      "Skeletal muscle is striated and voluntary, cardiac is striated and branched, smooth is spindle-shaped and unstriated.",
      "In contraction the filaments slide: the I band and H zone narrow, the A band stays the same.",
      "The end of a muscle on the moving bone is the insertion; the end on the fixed bone is the origin.",
    ],
  },
  "nervous-system": {
    name: "Nervous system",
    aka: ["nervous coordination", "nerve impulse"],
    covers: "neurons and neuroglia, the nerve impulse and synapse, the brain, spinal cord and nerves, reflexes, drugs and nervous disorders",
    points: [
      "Dendrites carry impulses towards the cell body and the axon carries them away. Sensory neuron cell bodies lie in ganglia outside the CNS.",
      "The resting potential is about −70 mV. Opening of Na⁺ gates and Na⁺ rushing in causes depolarisation.",
      "Every action potential in a neuron is the same size (all-or-none). In myelinated axons the impulse jumps between nodes of Ranvier.",
      "At a synapse, Ca²⁺ gates open first, then vesicles release neurotransmitter into the cleft.",
      "The meninges from outside in are the dura mater, arachnoid and pia mater. The corpus callosum joins the two hemispheres.",
      "Grey matter is outside in the brain and inside, H-shaped, in the spinal cord. There are 12 pairs of cranial and 31 pairs of spinal nerves.",
      "Receptors are transducers: they change a stimulus such as light into a nerve impulse.",
    ],
  },
  "endocrine-system": {
    name: "Endocrine system",
    aka: ["hormones", "chemical coordination"],
    covers: "how hormones act, the hypothalamus and pituitary, the thyroid, parathyroid, pancreas, adrenals and gonads, and feedback control",
    points: [
      "Endocrine glands have no ducts and release hormones into the blood. Only target cells with matching receptors respond.",
      "Peptide hormones such as insulin bind receptors on the cell surface. Steroid hormones cross the membrane. TSH, FSH and LH are glycoproteins.",
      "The pituitary hangs from the hypothalamus by the infundibulum. The posterior lobe stores hormones made in the hypothalamus.",
      "The thyroid makes much more T4 than T3, but T3 is more active. Iodine lack lowers thyroxine, raises TSH and enlarges the gland (goitre).",
      "Four parathyroid glands sit behind the thyroid and secrete parathormone, which raises blood calcium.",
      "In the islets of Langerhans, beta cells (more numerous) make insulin and alpha cells make glucagon.",
      "Most hormones are held by negative feedback. Oxytocin in childbirth is positive feedback.",
    ],
  },
  "kidney-and-excretion": {
    name: "Kidney and excretion",
    aka: ["excretory system", "urinary system"],
    covers: "nitrogenous wastes, the kidney and nephron, filtration, reabsorption and secretion, ADH and aldosterone, kidney stones, dialysis and transplant",
    points: [
      "Ammonia is very toxic and needs about 500 mL of water per gram, so only freshwater animals excrete it.",
      "Each kidney has about one million nephrons and the kidneys get 20 to 25% of the cardiac output.",
      "The efferent arteriole is narrower than the afferent, which keeps glomerular pressure high for filtration.",
      "Most reabsorption happens in the proximal convoluted tubule. The loop of Henle keeps the fluid around it salty (counter-current mechanism).",
      "ADH from the hypothalamus makes collecting ducts take back water. Lack of ADH causes diabetes insipidus.",
      "Tubular secretion of H⁺ keeps blood pH near 7.4. Most kidney stones are calcium oxalate.",
      "A haemodialysis membrane is cellulose. A close relative is usually the best kidney donor.",
    ],
  },
  hydrocarbons: {
    name: "Hydrocarbons",
    aka: ["alkanes, alkenes and alkynes", "benzene"],
    covers: "alkanes, alkenes, alkynes and benzene: their structure, naming, preparation and reactions",
    points: [
      "Alkane carbons are sp³ with bond angles of 109.5°. Ethene carbons are sp², and the π bond forms by sideways overlap of p orbitals.",
      "Branching lowers the boiling point: 2,2-dimethylpropane boils lowest of the C₅H₁₂ isomers.",
      "Alkanes react by free radical substitution. Chlorination of methane starts with UV light splitting Cl₂ into 2Cl•.",
      "Alkenes add electrophiles across the C=C bond. Bromine water losing its colour is the test for unsaturation.",
      "Markovnikov's rule: H adds to the carbon that already has more hydrogens, through the more stable carbocation.",
      "Ethene is made by heating ethanol with excess concentrated sulphuric acid at about 180 °C. Hydrogenation over nickel turns vegetable oil into ghee.",
      "Benzene resists addition and undergoes electrophilic substitution: nitration, sulphonation, halogenation and Friedel-Crafts reactions.",
    ],
  },
  "gas-laws": {
    name: "Gas laws",
    aka: ["gases", "ideal gas equation"],
    covers: "Boyle's, Charles's, Avogadro's and Dalton's laws, the ideal gas equation, kinetic theory and real gases",
    points: [
      "Boyle's law: at constant temperature P₁V₁ = P₂V₂. Doubling the pressure halves the volume.",
      "Charles's law: at constant pressure V ∝ T in kelvin. Always convert °C to K first (add 273).",
      "PV = nRT. R = 0.0821 dm³ atm K⁻¹ mol⁻¹ = 8.314 J K⁻¹ mol⁻¹. Molar mass M = mRT ÷ PV.",
      "One mole of any ideal gas fills 22.4 dm³ at STP (Avogadro's law).",
      "Partial pressure = mole fraction × total pressure (Dalton's law).",
      "Kinetic theory assumes zero molecular volume and no attractions. Real gases come closest to ideal at low pressure and high temperature.",
      "A gas cools when it expands suddenly: the Joule-Thomson effect, used in liquefying gases.",
    ],
  },
  "projectile-motion": {
    name: "Projectile motion",
    aka: ["projectiles", "motion in two dimensions"],
    covers: "projectiles launched at an angle and thrown horizontally: time of flight, maximum height and range",
    points: [
      "Split the motion: horizontal velocity u cos θ never changes, vertical motion has acceleration g downward.",
      "Time of flight on level ground T = 2u sin θ ÷ g. Maximum height H = u² sin²θ ÷ 2g.",
      "Range R = u² sin 2θ ÷ g. It is greatest at 45°, and angles θ and 90° − θ give the same range.",
      "At the top, the vertical velocity is zero but the horizontal velocity u cos θ and the acceleration g remain.",
      "Thrown horizontally from height h: fall time from h = ½gt², then distance = horizontal speed × time.",
      "A dropped ball and one thrown horizontally from the same height land together.",
      "Maximum height equals range when tan θ = 4, about 76°.",
    ],
  },
  "simple-harmonic-motion": {
    name: "Simple harmonic motion",
    aka: ["oscillations", "SHM"],
    covers: "the conditions for SHM, the mass on a spring and simple pendulum, energy in SHM, damping and resonance",
    points: [
      "Motion is SHM only when the acceleration is proportional to the displacement and directed towards the mean position (a = −ω²x).",
      "f = 1/T and ω = 2πf = 2π/T. The unit of ω is rad s⁻¹.",
      "Mass on a spring: T = 2π√(m/k). Four times the mass doubles the period.",
      "Simple pendulum: T = 2π√(ℓ/g), independent of the mass of the bob. It is SHM only for small angles.",
      "Speed at displacement x is v = ω√(A² − x²). Total energy is ½kA², shared between kinetic and potential energy.",
      "The shadow of a body in uniform circular motion moves with SHM.",
      "Resonance: the driving frequency equals the natural frequency and the amplitude becomes large. Damping makes amplitude fall with time.",
    ],
  },
  radioactivity: {
    name: "Radioactivity",
    aka: ["nuclear physics", "radioactive decay and half-life"],
    covers: "the nucleus, alpha, beta and gamma decay, half-life and activity, and the uses and dangers of radiation",
    points: [
      "Neutron number N = A − Z. Uranium-238 (Z = 92) has 146 neutrons.",
      "Alpha decay lowers A by 4 and Z by 2. Beta-minus decay turns a neutron into a proton, so Z rises by 1. Gamma emission changes neither.",
      "Nuclei with Z above 82 are naturally unstable. Decay is spontaneous and not changed by temperature, pressure or chemical bonding.",
      "Half-life is the time for the activity or undecayed nuclei to fall to half. After n half-lives, (1/2)ⁿ is left.",
      "Activity A = λN, measured in becquerels (one decay per second).",
      "Alpha particles from one nuclide have one sharp energy; beta energies spread because a neutrino shares the energy.",
      "Iodine-131 checks the thyroid. Radiotherapy works because fast-dividing cancer cells are damaged more easily.",
    ],
  },
};

export type Topic = TopicText & {
  slug: string;
  subject: { name: string; slug: string };
  chapter: { name: string; slug: string };
  total: number;
  inPapers: number;
  years: number[];
  samples: PublicQuestion[];
};

type TopicData = { total: number; inPapers: number; years: number[]; samples: PublicQuestion[] };
const block = (data as unknown as { topics?: Record<string, TopicData> }).topics ?? {};

export const topics: Topic[] = match.map((m) => {
  const s = subjects.find((x) => x.name === m.subject)!;
  return {
    ...text[m.slug],
    slug: m.slug,
    subject: { name: s.name, slug: s.slug },
    chapter: { name: m.chapter, slug: slug(m.chapter) },
    ...(block[m.slug] ?? { total: 0, inPapers: 0, years: [], samples: [] }),
  };
});

export const topicsOf = (subjectSlug: string, chapterSlug: string) =>
  topics.filter((t) => t.subject.slug === subjectSlug && t.chapter.slug === chapterSlug);
export const topicPath = (t: Topic) => `/mdcat/${t.subject.slug}/${t.chapter.slug}/${t.slug}`;
