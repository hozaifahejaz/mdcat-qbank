-- Two things a test now remembers.
-- retry: a one-question "Try it again" from My mistakes. It doesn't count towards the hourly limit on new tests or the
-- daily allowance of new questions (the question was seen before), and it stays out of the Results list.
-- position: for a one-way mock (FCPS Part 1), the questions that are shut, as a JSON list of positions, so a reload
-- carries on where the candidate was and the server refuses a changed answer to a shut question.
ALTER TABLE attempts ADD COLUMN retry INTEGER NOT NULL DEFAULT 0;
ALTER TABLE attempts ADD COLUMN position TEXT;
