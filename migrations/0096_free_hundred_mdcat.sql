-- The free plan promises 100 questions, but 10 of the 100 free ones are AKU Mathematics, which an MDCAT student never
-- sees, so MDCAT students had 90. Ten more MDCAT questions (English, Logical Reasoning, Physics; chapters that had no
-- free question) are made free, so every pre-medical student has at least 100.
UPDATE questions SET free = 1
WHERE id IN ('ENG-0012', 'ENG-0040', 'ENG-0061', 'ENG-0153', 'ENG-0167', 'ENG-0181', 'ENG-0371', 'ENG-0442', 'LR-0081', 'PHY-0229');
