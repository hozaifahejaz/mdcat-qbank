import type { Env } from "../../server/env";
import { remind } from "../../server/remind";
import { handle } from "../../server/routes";

/* Every /api/* request: sign-in, sessions and the device rule (server/routes.ts). Behind the answer, now and then, the
   look for plans about to end (server/remind.ts); it never holds the answer up. */
export const onRequest: PagesFunction<Env> = ({ request, env, waitUntil }) => {
  waitUntil(remind(env));
  return handle(request, env);
};
