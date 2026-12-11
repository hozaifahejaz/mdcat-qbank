/* The FSc pre-medical subject hubs at /fsc-pre-medical/<subject>-<1st|2nd>-year: each chapter of the PECTAA textbook
   (National Curriculum 2023, Punjab boards), in book order as lib/banks.ts files the FSc banks, with the MDCAT chapter
   that covers the same content. The match is by content: the MDCAT chapter whose syllabus covers the same topics. A chapter the MDCAT syllabus does not test (biodiversity, biostatistics, separation techniques) has
   none. Other boards (FBISE, KPK, Sindh) use other books with different chapter numbers. */
import { everyBank } from "@/lib/banks";
import { slug } from "@/lib/public";

export type FscHub = { slug: string; subject: "Biology" | "Chemistry" | "Physics"; year: 1 | 2; bank: "fsc1" | "fsc2"; book: string; first: number };

export const fscHubs: FscHub[] = [
  { slug: "biology-1st-year", subject: "Biology", year: 1, bank: "fsc1", book: "Biology 11", first: 1 },
  { slug: "chemistry-1st-year", subject: "Chemistry", year: 1, bank: "fsc1", book: "Chemistry 11", first: 1 },
  { slug: "physics-1st-year", subject: "Physics", year: 1, bank: "fsc1", book: "Physics 11", first: 1 },
  { slug: "biology-2nd-year", subject: "Biology", year: 2, bank: "fsc2", book: "Biology 12", first: 13 },
  { slug: "chemistry-2nd-year", subject: "Chemistry", year: 2, bank: "fsc2", book: "Chemistry 12", first: 17 },
  { slug: "physics-2nd-year", subject: "Physics", year: 2, bank: "fsc2", book: "Physics 12", first: 13 },
];

/* FSc chapter -> the MDCAT chapter(s) with the same content. */
const toMdcat: Record<string, string[]> = {
  // Biology 11
  "Bacteria and viruses": ["Acellular life"],
  "Cells and subcellular organelles": ["Cell structure and function"],
  "Biomolecules": ["Biological molecules"],
  "Enzymes": ["Enzymes"],
  "Bioenergetics": ["Bioenergetics"],
  "Human digestive system": ["Human physiology"],
  "Human respiratory system": ["Human physiology"],
  "Human circulatory system": ["Human physiology"],
  "Human skeletal and muscular systems": ["Human physiology"],
  // Biology 12
  "Homeostasis": ["Homeostasis"],
  "Human urinary system": ["Homeostasis"],
  "Human nervous system": ["Coordination and control"],
  "Human endocrine system": ["Coordination and control"],
  "Human reproductive systems": ["Reproduction"],
  "Inheritance": ["Inheritance"],
  "Chromosome and DNA": ["Chromosomes and DNA"],
  "Biotechnology": ["Biotechnology"],
  "Immunity": ["Immunity"],
  "Evolution": ["Evolution"],
  // Chemistry 11
  "Periodic table and periodic properties": ["Periodic table and periodicity"],
  "Atomic structure": ["Atomic structure"],
  "Chemical bonding": ["Chemical bonding"],
  "Stoichiometry": ["Fundamental concepts"],
  "States and phases of matter": ["States of matter"],
  "Chemical energetics": ["Thermochemistry"],
  "Reaction kinetics": ["Reaction kinetics"],
  "Chemical equilibrium": ["Chemical equilibrium"],
  "Acid-base chemistry": ["Chemical equilibrium"],
  "Electrochemistry": ["Electrochemistry"],
  "Hydrocarbons": ["Organic chemistry"],
  "Nitrogen and sulfur": ["p-block elements"],
  "Halogens": ["p-block elements"],
  // Chemistry 12
  "Group 2 elements": ["s-block elements"],
  "Transition metals": ["Transition elements"],
  "Basics of organic chemistry": ["Fundamental principles of organic chemistry"],
  "Aromatic hydrocarbons": ["Organic chemistry"],
  "Halogenoalkanes": ["Alkyl halides"],
  "Hydroxy compounds": ["Alcohols and phenols"],
  "Carbonyl compounds and carboxylic acids": ["Aldehydes, ketones and carboxylic acids"],
  "Polymers": ["Macromolecules"],
  "Biochemistry": ["Macromolecules"],
  "Medicine, agriculture and industry": ["Industrial chemistry"],
  // Physics 11
  "Force and motion": ["Force and motion"],
  "Circular and rotational motion": ["Circular motion"],
  "Work, energy and power": ["Work and energy"],
  "Solids and fluid dynamics": ["Fluid dynamics"],
  "Heat and thermodynamics": ["Thermodynamics"],
  "Waves and vibrations": ["Waves"],
  "Electrostatics and current electricity": ["Electrostatics", "Current electricity"],
  "Electromagnetism": ["Electromagnetism"],
  "Nuclear and particle physics": ["Modern and nuclear physics"],
  // Physics 12
  "Thermal physics": ["Thermodynamics"],
  "Simple harmonic motion": ["Waves"],
  "Electrostatics": ["Electrostatics"],
  "Alternating current": ["Alternating current"],
  "Quantum physics": ["Modern and nuclear physics"],
};

export const hubBySlug = (s: string) => fscHubs.find((h) => h.slug === s);

export const hubChapters = (h: FscHub) => {
  const bank = everyBank.find((b) => b.id === h.bank)!;
  const chapters = bank.subjects.find((s) => s.name === h.subject)!.chapters;
  return chapters.map((name, i) => ({
    n: h.first + i,
    name,
    mdcat: (toMdcat[name] ?? []).map((m) => ({ name: m, href: `/mdcat/${slug(h.subject)}/${slug(m)}` })),
  }));
};
