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
  antibodies: {
    name: "Antibodies",
    aka: ["immunoglobulins", "antibody-mediated immunity"],
    covers: "antibody structure, the five classes of immunoglobulin, how B cells make antibodies, how antibodies destroy antigens, and monoclonal antibodies",
    points: [
      "Antibodies (immunoglobulins) are Y-shaped proteins made by plasma cells, which develop from B lymphocytes after they meet their antigen.",
      "Each antibody has four polypeptide chains, two heavy and two light, held together by disulphide bonds. The tips of the Y are the variable regions that bind the antigen.",
      "There are five classes: IgG (most plentiful, crosses the placenta), IgA (in tears, saliva and milk), IgM (first made, largest), IgE (allergies) and IgD.",
      "Antibodies neutralise toxins, clump microbes together (agglutination), mark them for phagocytes (opsonisation) and switch on complement.",
      "B cells give antibody-mediated (humoral) immunity; T cells give cell-mediated immunity. Memory B cells make the second response faster and stronger.",
      "Active immunity comes from making your own antibodies (after infection or a vaccine); passive immunity comes from receiving them, as a baby does from its mother.",
      "Monoclonal antibodies come from a single clone of cells (a hybridoma) and all bind the same antigen. They are used in pregnancy tests and some cancer treatments.",
    ],
  },
  "cellular-respiration": {
    name: "Cellular respiration",
    aka: ["glycolysis and Krebs cycle", "aerobic and anaerobic respiration"],
    covers: "glycolysis, the link reaction, the Krebs cycle, the electron transport chain and ATP yield, fermentation and the respiration of fats and proteins",
    points: [
      "Glycolysis happens in the cytoplasm: one glucose becomes two pyruvate, with a net gain of 2 ATP and 2 NADH. It needs no oxygen.",
      "In the link reaction each pyruvate enters the mitochondrion and becomes acetyl CoA, giving off one CO₂ and one NADH.",
      "Each turn of the Krebs cycle (in the matrix) gives 3 NADH, 1 FADH₂, 1 ATP and 2 CO₂. One glucose needs two turns.",
      "The electron transport chain is on the inner membrane (cristae). Oxygen is the final electron acceptor and forms water.",
      "ATP is made by chemiosmosis: protons pumped out flow back through ATP synthase. Aerobic respiration gives about 36 to 38 ATP per glucose.",
      "Without oxygen, yeast forms ethanol and CO₂ (alcoholic fermentation) and muscle forms lactic acid. Both give only the 2 ATP of glycolysis.",
      "Respiratory quotient is CO₂ given out ÷ O₂ taken in: 1.0 for carbohydrate, about 0.7 for fat and about 0.9 for protein.",
    ],
  },
  "dna-replication": {
    name: "DNA replication",
    aka: ["DNA structure", "DNA as the hereditary material"],
    covers: "the experiments that showed DNA is the genetic material, the Watson-Crick double helix, base pairing and how DNA copies itself",
    points: [
      "Griffith (1928) found that heat-killed virulent pneumococci could transform harmless ones. Avery and colleagues showed the transforming substance was DNA.",
      "Hershey and Chase (1952) labelled phage DNA with ³²P and protein with ³⁵S. Only the DNA entered the bacteria, so DNA is the hereditary material.",
      "Watson and Crick (1953) proposed the double helix, using Franklin and Wilkins' X-ray pictures. The two strands are antiparallel.",
      "A pairs with T by two hydrogen bonds and G with C by three. Purines (A, G) are double-ringed; pyrimidines (C, T, U) are single-ringed.",
      "Meselson and Stahl grew bacteria in ¹⁵N then ¹⁴N. After one generation all DNA had hybrid density, which proved replication is semi-conservative.",
      "Helicase unwinds the helix. DNA polymerase III adds nucleotides only in the 5′ to 3′ direction, so the lagging strand is made in short Okazaki fragments.",
      "Primase lays down RNA primers, DNA polymerase I replaces them with DNA, and ligase joins the fragments.",
    ],
  },
  "protein-synthesis": {
    name: "Protein synthesis",
    aka: ["transcription and translation", "genetic code"],
    covers: "the central dogma, transcription and mRNA processing, the genetic code, translation at the ribosome and how genes are switched on and off",
    points: [
      "Central dogma: DNA is transcribed into RNA, which is translated into protein. Beadle and Tatum's work gave the one gene, one enzyme (polypeptide) idea.",
      "RNA polymerase builds mRNA from the template strand in the 5′ to 3′ direction. In RNA, uracil replaces thymine.",
      "In eukaryotes the first transcript is processed: a cap and a poly-A tail are added and introns are cut out, leaving exons.",
      "The code is read in triplets (codons). There are 64 codons: 61 code for amino acids and 3 are stop codons (UAA, UAG, UGA). AUG codes for methionine and starts translation.",
      "The code is degenerate (most amino acids have more than one codon), non-overlapping and almost universal.",
      "tRNA carries an amino acid at one end and an anticodon at the other. The ribosome joins amino acids by peptide bonds as it moves along the mRNA.",
      "In the lac operon of E. coli, lactose removes the repressor from the operator so the genes for lactose use are transcribed.",
    ],
  },
  mutations: {
    name: "Mutations",
    aka: ["gene mutations", "chromosomal mutations"],
    covers: "point mutations and the disorders they cause, changes in chromosome structure and number, and nondisjunction syndromes",
    points: [
      "A mutation is a change in the DNA. Point mutations change one base: by substitution, insertion or deletion.",
      "Insertion or deletion of one base shifts the reading frame (frameshift), so every codon after it changes.",
      "Sickle-cell anaemia is caused by one substitution: valine replaces glutamic acid at position 6 of the β-globin chain.",
      "Phenylketonuria is a recessive disorder in which phenylalanine cannot be converted to tyrosine, so it builds up and harms the brain.",
      "Chromosome structure can change by deletion, duplication, inversion or translocation.",
      "Nondisjunction is failure of chromosomes to separate in meiosis, giving gametes with an extra or missing chromosome.",
      "Down syndrome is trisomy 21 (47 chromosomes). Klinefelter is XXY (male) and Turner is XO (female, 45 chromosomes).",
    ],
  },
  "mendelian-genetics": {
    name: "Mendelian genetics",
    aka: ["Mendel's laws", "monohybrid and dihybrid crosses"],
    covers: "Mendel's laws of segregation and independent assortment, monohybrid and dihybrid crosses, test crosses, dominance and probability in genetics",
    points: [
      "Mendel used the garden pea, which has clear contrasting traits, a short life cycle and can be self- or cross-pollinated.",
      "Law of segregation: the two alleles of a gene separate during gamete formation, so each gamete carries only one.",
      "A monohybrid cross of two heterozygotes (Tt × Tt) gives a 3 : 1 phenotype ratio and a 1 : 2 : 1 genotype ratio.",
      "Law of independent assortment: alleles of different genes on different chromosomes sort independently. A dihybrid cross of heterozygotes gives 9 : 3 : 3 : 1.",
      "A test cross with the homozygous recessive shows the unknown genotype: all dominant offspring means TT, a 1 : 1 ratio means Tt.",
      "In incomplete dominance the heterozygote is in between (red × white four o'clock flowers give pink). In codominance both alleles show, as in blood group AB.",
      "Probabilities of independent events are multiplied: the chance of aabb from AaBb × AaBb is 1/4 × 1/4 = 1/16.",
    ],
  },
  "sex-linked-inheritance": {
    name: "Sex-linked inheritance",
    aka: ["X-linked traits", "sex determination"],
    covers: "how sex is determined, X-linked and Y-linked traits such as haemophilia and colour blindness, and sex-limited and sex-influenced traits",
    points: [
      "Human males are XY and females XX, so the father's sperm decides the sex of the child. In birds the female is ZW and the male ZZ.",
      "Genes on the X chromosome are X-linked. A male has only one X, so a single recessive allele shows in him.",
      "Haemophilia (a clotting factor is missing), red-green colour blindness and Duchenne muscular dystrophy are X-linked recessive.",
      "An affected father passes his X to all daughters (who become carriers) and to no son. A carrier mother passes the allele to half her sons.",
      "Morgan found sex linkage in Drosophila with the white-eye gene, which is carried on the X chromosome.",
      "Y-linked (holandric) genes pass only from father to son, such as the gene for hairy ear rims.",
      "Sex-limited traits show in one sex only (milk yield, beard growth). Sex-influenced traits, such as pattern baldness, are dominant in one sex and recessive in the other.",
    ],
  },
  "blood-groups": {
    name: "Blood groups",
    aka: ["ABO and Rh blood groups", "multiple alleles"],
    covers: "the ABO system and its multiple alleles, the Rh system, blood transfusion and erythroblastosis foetalis",
    points: [
      "The ABO gene has three alleles: Iᴬ, Iᴮ and i. Iᴬ and Iᴮ are codominant and both are dominant over i, giving six genotypes and four blood groups.",
      "Group A has antigen A on the red cells and anti-B antibodies in the plasma. Group O has no antigens but both anti-A and anti-B.",
      "Group O is the universal donor and group AB the universal recipient, because of the antigens on the donor's red cells.",
      "Parents Iᴬi and Iᴮi can have children of all four groups: A, B, AB and O.",
      "Rh-positive people carry the D antigen. Rh-negative people make anti-D only after being exposed to Rh-positive blood.",
      "Erythroblastosis foetalis: an Rh-negative mother sensitised by an earlier Rh-positive baby makes anti-D, which crosses the placenta and destroys the red cells of a later Rh-positive fetus.",
      "An anti-D injection given to the mother soon after each delivery stops her from becoming sensitised.",
    ],
  },
  "female-reproductive-system": {
    name: "Female reproductive system",
    aka: ["menstrual cycle", "oogenesis"],
    covers: "the ovaries, oviducts and uterus, oogenesis, the menstrual cycle and its hormones, and menopause",
    points: [
      "The ovaries make eggs and the hormones oestrogen and progesterone. The fallopian tube carries the egg to the uterus and is where fertilisation usually happens.",
      "Oogenesis starts before birth: primary oocytes stop in prophase I. Meiosis II finishes only if a sperm enters, and each oogonium gives one egg and polar bodies.",
      "The menstrual cycle lasts about 28 days. Menstruation (days 1 to 5) is the shedding of the endometrium.",
      "FSH from the anterior pituitary makes a follicle grow, and the follicle secretes oestrogen, which rebuilds the endometrium (follicular phase).",
      "A surge of LH around day 14 causes ovulation. The empty follicle becomes the corpus luteum.",
      "The corpus luteum secretes progesterone, which keeps the endometrium thick and secretory. Without pregnancy it breaks down and progesterone falls.",
      "Menopause usually comes at about 45 to 55 years, when the ovaries stop responding to FSH and LH.",
    ],
  },
  "cell-organelles": {
    name: "Cell organelles",
    aka: ["cell structure", "organelles and their functions"],
    covers: "the nucleus, ribosomes, endoplasmic reticulum, Golgi apparatus, lysosomes, peroxisomes, mitochondria, chloroplasts, vacuoles and the cytoskeleton",
    points: [
      "The nucleus has a double membrane with pores. The nucleolus makes ribosomal RNA and assembles ribosome subunits.",
      "Ribosomes are 80S in eukaryotes (60S + 40S) and 70S in prokaryotes, mitochondria and chloroplasts.",
      "Rough ER carries ribosomes and makes proteins for export. Smooth ER makes lipids and steroids and breaks down drugs in liver cells.",
      "The Golgi apparatus is a stack of cisternae. It modifies, packs and sends out proteins in vesicles and forms lysosomes.",
      "Lysosomes hold hydrolytic enzymes and digest worn-out organelles (autophagy). Missing enzymes cause storage diseases such as Tay-Sachs.",
      "Mitochondria and chloroplasts have their own circular DNA and 70S ribosomes, which supports the endosymbiont theory.",
      "Microtubules form spindle fibres, centrioles, cilia and flagella. Cilia and flagella have a 9 + 2 arrangement of microtubules.",
    ],
  },
  "electrolysis-and-electrochemical-cells": {
    name: "Electrolysis and electrochemical cells",
    aka: ["electrode potential", "galvanic and electrolytic cells"],
    covers: "electrolytic and galvanic cells, standard electrode potentials and the hydrogen electrode, cell voltage, the activity series and Faraday's laws",
    points: [
      "In every cell, oxidation happens at the anode and reduction at the cathode.",
      "An electrolytic cell uses electricity to drive a non-spontaneous reaction; its anode is positive. A galvanic cell makes electricity from a spontaneous reaction; its anode is negative.",
      "The standard hydrogen electrode (H₂ at 1 atm, 1 M H⁺, 25 °C, platinum) is given a potential of 0.00 V and other electrodes are measured against it.",
      "The more positive the reduction potential, the stronger the oxidising agent. Cell voltage = E°(cathode) − E°(anode).",
      "A reaction is feasible when its cell voltage is positive. Metals higher in the activity series displace those below them from solution.",
      "Faraday's law: one faraday (96,500 C, one mole of electrons) deposits one mole of a +1 ion, or half a mole of a +2 ion.",
      "Electrolysis of aqueous NaCl gives H₂ at the cathode and Cl₂ at the anode, leaving NaOH in solution.",
    ],
  },
  "vsepr-and-hybridisation": {
    name: "VSEPR and hybridisation",
    aka: ["shapes of molecules", "sigma and pi bonds"],
    covers: "VSEPR theory and molecular shapes, sp, sp² and sp³ hybridisation, sigma and pi bonds, and bond angles",
    points: [
      "In VSEPR theory, electron pairs around the central atom repel each other and spread as far apart as they can. Lone pairs repel more than bond pairs.",
      "Two pairs give a linear shape (180°), three trigonal planar (120°), four tetrahedral (109.5°), five trigonal bipyramidal and six octahedral.",
      "Lone pairs shrink the angles: CH₄ is 109.5°, NH₃ about 107° (pyramidal) and H₂O about 104.5° (bent).",
      "sp³ carbon is tetrahedral (alkanes), sp² is trigonal planar (ethene, benzene) and sp is linear (ethyne).",
      "A sigma bond forms by head-on overlap and allows rotation. A pi bond forms by side-on overlap of p orbitals and stops rotation.",
      "A single bond is one sigma; a double bond is one sigma and one pi; a triple bond is one sigma and two pi.",
      "BF₃ is trigonal planar and non-polar, PCl₅ is trigonal bipyramidal (sp³d) and SF₆ is octahedral (sp³d²).",
    ],
  },
  "quantum-numbers-and-electronic-configuration": {
    name: "Quantum numbers and electronic configuration",
    aka: ["electronic configuration", "Aufbau, Pauli and Hund's rules"],
    covers: "the four quantum numbers, shapes of orbitals, the Aufbau principle and (n + ℓ) rule, Pauli's exclusion principle and Hund's rule",
    points: [
      "The principal quantum number n gives the shell and its energy. A shell holds at most 2n² electrons.",
      "The azimuthal quantum number ℓ runs from 0 to n − 1 and gives the subshell: s (0), p (1), d (2), f (3).",
      "The magnetic quantum number m runs from −ℓ to +ℓ, so a subshell has 2ℓ + 1 orbitals. The spin quantum number is +½ or −½.",
      "s orbitals are spherical, p orbitals are dumbbell-shaped and there are five d orbitals.",
      "Aufbau principle: orbitals fill in order of increasing energy, decided by the (n + ℓ) rule. 4s (4 + 0) fills before 3d (3 + 2).",
      "Pauli exclusion principle: no two electrons in an atom have the same four quantum numbers, so an orbital holds at most two, with opposite spins.",
      "Hund's rule: electrons fill degenerate orbitals singly with parallel spins first. Chromium is 3d⁵4s¹ and copper 3d¹⁰4s¹ because half-filled and full d subshells are extra stable.",
    ],
  },
  "acids-bases-and-buffers": {
    name: "Acids, bases and buffers",
    aka: ["pH", "buffer solutions"],
    covers: "the Brønsted-Lowry and Lewis theories, pH and pOH, Ka and the ionic product of water, buffers and the Henderson equation, salt hydrolysis and indicators",
    points: [
      "A Brønsted-Lowry acid donates a proton and a base accepts one. A Lewis acid accepts an electron pair (BF₃) and a Lewis base donates one (NH₃).",
      "Kw = [H⁺][OH⁻] = 1 × 10⁻¹⁴ at 25 °C, so pH + pOH = 14. Pure water has pH 7 at 25 °C.",
      "pH = −log[H⁺]. A 0.01 M solution of a strong acid such as HCl has pH 2.",
      "The larger the Ka (the smaller the pKa), the stronger the acid.",
      "A buffer is a weak acid with its salt (CH₃COOH + CH₃COONa) or a weak base with its salt (NH₄OH + NH₄Cl). It resists changes in pH.",
      "Henderson equation: pH = pKa + log([salt]/[acid]). When salt and acid are equal, pH = pKa.",
      "Salts of a strong acid and a weak base (NH₄Cl) give acidic solutions; salts of a weak acid and a strong base (CH₃COONa) give basic ones.",
    ],
  },
  capacitors: {
    name: "Capacitors",
    aka: ["capacitance", "charging and discharging a capacitor"],
    covers: "capacitance and the parallel-plate capacitor, dielectrics, series and parallel combinations, energy stored and charging and discharging through a resistor",
    points: [
      "Capacitance C = Q/V, measured in farads. For a parallel-plate capacitor, C = εᵣε₀A/d.",
      "A dielectric raises the capacitance by εᵣ, because its polarised molecules lower the field between the plates.",
      "In parallel, capacitances add: C = C₁ + C₂. In series, 1/C = 1/C₁ + 1/C₂, so the total is less than the smallest one.",
      "Energy stored = ½CV² = ½QV = Q²/2C. It is stored in the electric field between the plates.",
      "The time constant of an RC circuit is RC. In one time constant a charging capacitor reaches about 63% of its final charge.",
      "A discharging capacitor loses about 63% of its charge in one time constant, leaving 37%.",
      "Capacitors smooth rectified current, store energy for camera flashes and set timing in circuits.",
    ],
  },
  "coulombs-law-and-electric-field": {
    name: "Coulomb's law and electric field",
    aka: ["electric field intensity", "Gauss's law"],
    covers: "Coulomb's law in air and in a medium, electric field and field lines, the field of point charges and charged sheets, electric flux and Gauss's law",
    points: [
      "Coulomb's law: F = kq₁q₂/r², with k = 9 × 10⁹ N m² C⁻². Doubling the distance makes the force a quarter.",
      "In a medium the force is divided by the relative permittivity εᵣ: F = kq₁q₂/(εᵣr²).",
      "Electric field E = F/q, in N C⁻¹ or V m⁻¹. It points away from positive charges and toward negative ones.",
      "Field lines never cross. They are closer together where the field is stronger and start and end at right angles to a conductor's surface.",
      "Electric flux Φ = E · A = EA cos θ. Gauss's law: the total flux through a closed surface is Q/ε₀.",
      "The field of an infinite charged sheet is σ/2ε₀. Between two oppositely charged parallel plates it is σ/ε₀, uniform, and zero outside.",
      "The field inside a hollow charged conductor is zero, which is why a metal enclosure shields its contents.",
    ],
  },
  "sound-waves": {
    name: "Sound waves",
    aka: ["Doppler effect", "beats and stationary waves in pipes"],
    covers: "the speed of sound and Laplace's correction, interference and beats, stationary waves in pipes and strings, and the Doppler effect",
    points: [
      "Sound is a longitudinal mechanical wave and cannot travel through a vacuum. It is fastest in solids and slowest in gases.",
      "Newton used v = √(P/ρ), assuming isothermal changes, and got about 280 m/s. Laplace's correction v = √(γP/ρ) gives about 332 m/s at 0 °C.",
      "The speed of sound rises by about 0.61 m/s for each 1 °C rise in temperature, and does not change with pressure at constant temperature.",
      "Beats are heard when two sounds of slightly different frequency are played together. Beat frequency = f₁ − f₂.",
      "A pipe open at both ends has antinodes at both ends and gives all harmonics (f₁ = v/2L). A pipe closed at one end gives only odd harmonics (f₁ = v/4L).",
      "Doppler effect: the frequency heard rises when the source and listener approach each other and falls when they move apart.",
      "Doppler shifts are used in radar speed guns, ultrasound measurement of blood flow and to find the speed of stars (red shift).",
    ],
  },
  "photoelectric-effect": {
    name: "Photoelectric effect",
    aka: ["photons and quantum theory", "wave nature of particles"],
    covers: "Planck's quantum theory, photons, the photoelectric effect, the Compton effect, pair production and annihilation, de Broglie waves and the uncertainty principle",
    points: [
      "Planck: radiation is given out and absorbed in packets (quanta) of energy E = hf, with h = 6.63 × 10⁻³⁴ J s.",
      "In the photoelectric effect, light above a threshold frequency ejects electrons from a metal at once, however dim the light.",
      "Einstein's equation: hf = φ + ½mv²max, where the work function φ = hf₀. Maximum kinetic energy depends on frequency, not intensity.",
      "Brighter light (above the threshold) gives more photoelectrons, so a larger current, but not faster ones.",
      "In the Compton effect an X-ray photon scattered by an electron comes out with a longer wavelength, which shows photons carry momentum.",
      "A gamma photon of at least 1.02 MeV can turn into an electron and a positron (pair production). Annihilation is the reverse.",
      "de Broglie: a moving particle has wavelength λ = h/mv. Davisson and Germer confirmed it by diffracting electrons, which is the basis of the electron microscope.",
    ],
  },
  "momentum-and-collisions": {
    name: "Momentum and collisions",
    aka: ["conservation of momentum", "impulse"],
    covers: "momentum and impulse, Newton's second law as rate of change of momentum, conservation of momentum, elastic and inelastic collisions, explosions and rocket propulsion",
    points: [
      "Momentum p = mv is a vector, measured in kg m s⁻¹ (or N s).",
      "Newton's second law: force equals the rate of change of momentum, F = Δp/Δt.",
      "Impulse = FΔt = change in momentum. Air bags and crumple zones increase the time of impact, so the force is smaller.",
      "In an isolated system the total momentum stays the same in every collision and explosion.",
      "In an elastic collision kinetic energy is also conserved, and the speed of approach equals the speed of separation.",
      "When two equal masses collide elastically head-on and one is at rest, they exchange velocities. In a perfectly inelastic collision the bodies stick together.",
      "A rocket moves forward because the exhaust gases carry momentum backward: thrust = (mass of gas ejected per second) × (exhaust speed).",
    ],
  },
  "ohms-law-and-resistance": {
    name: "Ohm's law and resistance",
    aka: ["resistivity", "Kirchhoff's rules"],
    covers: "Ohm's law, resistivity and its change with temperature, emf and internal resistance, Kirchhoff's rules, the Wheatstone bridge and potentiometer",
    points: [
      "Ohm's law: at constant temperature V = IR for a metallic conductor. Its V-I graph is a straight line through the origin.",
      "R = ρL/A. Resistivity ρ depends on the material and the temperature, not on the size of the conductor.",
      "Metals have a positive temperature coefficient (resistance rises with temperature). Semiconductors and NTC thermistors have a negative one.",
      "Terminal voltage V = E − Ir. The power to an external load is greatest when the load resistance equals the internal resistance.",
      "Kirchhoff's first rule (currents at a junction) comes from conservation of charge; the second (voltages round a loop) from conservation of energy.",
      "A Wheatstone bridge is balanced when P/Q = R/S, and then no current flows through the galvanometer.",
      "A potentiometer measures emf without drawing current from the cell at balance, so it is more accurate than a voltmeter.",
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
