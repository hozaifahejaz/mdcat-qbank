"use client";

import { useEffect, useState } from "react";

/* After an account is deleted the student lands on the home page with ?deleted=1: one line says it is done. */
export default function DeletedNote() {
  const [on, setOn] = useState(false);
  useEffect(() => {
    if (new URLSearchParams(window.location.search).get("deleted") !== "1") return;
    setOn(true);
    window.history.replaceState(window.history.state, "", "/");
  }, []);
  if (!on) return null;
  return (
    <div className="toast" role="status">
      <span>Your account has been deleted.</span>
      <button type="button" className="link" onClick={() => setOn(false)}>OK</button>
    </div>
  );
}
