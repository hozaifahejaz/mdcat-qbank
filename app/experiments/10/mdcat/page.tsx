import ExamPage from "@/components/experiment10/ExamPage";
import { exams } from "@/components/experiment10/data";

const faqs = [
  { q: "How many questions are in the MDCAT?", a: "180 MCQs in 3 hours: Biology 81, Chemistry 45, Physics 36, English 9 and Logical Reasoning 9. There is no negative marking." },
  { q: "Is the bank on the current syllabus?", a: "Yes. Every question is filed under a chapter of the PMDC MDCAT syllabus." },
  { q: "Can I sit a full mock?", a: "Yes. Full mocks have the real length, subject mix and clock, and show your score by subject." },
  { q: "Is NUMS included?", a: "Yes. One plan covers PMDC MDCAT, NUMS and the AKU test." },
];

/* Experiment 10, the mdcat page. */
export default function Page() {
  return <ExamPage e={exams.mdcat} faqs={faqs} />;
}
