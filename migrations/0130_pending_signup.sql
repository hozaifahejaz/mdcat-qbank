-- A sign-up no longer changes an unconfirmed account straight away. The name and password hash typed at sign-up wait
-- here, on the confirmation link, as JSON {"name", "hash", "b"}; "b" is the hash of a cookie kept by the browser that
-- signed up. They are applied only when the link is opened in that same browser (server/routes.ts verify-email).
ALTER TABLE tokens ADD COLUMN pending TEXT;
