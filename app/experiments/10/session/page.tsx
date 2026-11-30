import Session from "@/components/experiment10/Session";
import { sessionSet } from "@/components/experiment10/data";

/* Experiment 10, a practice set: ten real questions from the bank, two from each subject. */
export default function SessionPage() {
  return <Session set={sessionSet()} />;
}
