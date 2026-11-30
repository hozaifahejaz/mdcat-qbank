import ExamPage from "@/components/experiment10/ExamPage";
import { exams } from "@/components/experiment10/data";

const faqs = [
  { q: "What does the AKU test cover?", a: "Science (Biology, Chemistry, Physics), English and reasoning. AKU publishes no separate maths syllabus." },
  { q: "Are there AKU mocks?", a: "Yes. Timed mixed sets follow the AKU subject mix." },
  { q: "Is MDCAT included?", a: "Yes. One plan covers PMDC MDCAT, NUMS and the AKU test." },
];

/* Experiment 10, the aku page. */
export default function Page() {
  return <ExamPage e={exams.aku} faqs={faqs} />;
}
