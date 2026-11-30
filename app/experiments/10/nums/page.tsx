import ExamPage from "@/components/experiment10/ExamPage";
import { exams } from "@/components/experiment10/data";

const faqs = [
  { q: "How is NUMS different from the PMDC MDCAT?", a: "NUMS has its own 150-question subject paper with no Logical Reasoning section, plus a separate psychological test." },
  { q: "Does practice follow the NUMS chapter list?", a: "Yes. Questions are filed under the NUMS syllabus chapters as well as the PMDC ones." },
  { q: "Is the PMDC MDCAT included?", a: "Yes. One plan covers PMDC MDCAT, NUMS and the AKU test." },
];

/* Experiment 10, the nums page. */
export default function Page() {
  return <ExamPage e={exams.nums} faqs={faqs} />;
}
