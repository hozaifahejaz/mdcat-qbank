import { type Env, isDev } from "./env";
import { fail } from "./http";
import { site } from "../lib/site";

/* Transactional email through Cloudflare Email Service (REST API). In development it prints to the terminal. */
export const mailConfigured = (env: Env) => Boolean(env.CF_ACCOUNT_ID && env.CF_EMAIL_API_TOKEN && env.EMAIL_FROM) || isDev(env);

/* Who an email comes from. Sign-in emails use EMAIL_FROM; support replies come from the support address, so a reply
   from the person lands in the support inbox. */
export type Sender = { address: string; name: string };

export async function sendMail(env: Env, to: string, subject: string, text: string, html: string, opts: { from?: Sender; replyTo?: string } = {}): Promise<void> {
  if (!(env.CF_ACCOUNT_ID && env.CF_EMAIL_API_TOKEN && env.EMAIL_FROM)) {
    if (isDev(env)) return void console.log(`\n[email to ${to}] ${subject}\n${text}\n`);
    throw fail(503, "email_off", "Email isn't set up yet. Please use another way to sign in.");
  }
  const res = await fetch(`https://api.cloudflare.com/client/v4/accounts/${env.CF_ACCOUNT_ID}/email/sending/send`, {
    method: "POST",
    headers: { authorization: `Bearer ${env.CF_EMAIL_API_TOKEN}`, "content-type": "application/json" },
    body: JSON.stringify({ from: opts.from ?? env.EMAIL_FROM, to, subject, text, html, ...(opts.replyTo ? { reply_to: opts.replyTo } : {}) }),
  });
  if (!res.ok) {
    console.error("email send failed", res.status, await res.text());
    throw fail(502, "email_failed", "We couldn't send the email just now. Please try again in a minute.");
  }
}

export const esc = (s: string) => s.replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]!);

/* Every email shares one frame: the logo and name on top, a white card, and one blue button with square-ish corners
   (the site has no pill-shaped buttons). Images are often blocked by mail apps, so the name is written out beside the
   logo and nothing depends on the picture. */
const BLUE = "#2f55f0";
const frame = (width: number, inner: string) => `<!doctype html><html><body style="margin:0;background:#f4f4f1;font-family:Arial,Helvetica,sans-serif;color:#111214">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr><td align="center" style="padding:28px 16px">
<table role="presentation" width="100%" style="max-width:${width}px" cellpadding="0" cellspacing="0"><tr><td style="padding:0 4px 16px">
<a href="${site.url}" style="text-decoration:none;color:#111214;font-weight:bold;font-size:16px"><img src="${site.url}/icons/icon-192.png" width="28" height="28" alt="" style="vertical-align:middle;margin-right:8px;border:0">${esc(site.name)}</a>
</td></tr></table>
<table role="presentation" width="100%" style="max-width:${width}px;background:#fff;border-radius:16px" cellpadding="0" cellspacing="0"><tr><td style="padding:32px">
${inner}
</td></tr></table></td></tr></table></body></html>`;
const button = (url: string, label: string) =>
  `<a href="${esc(url)}" style="display:inline-block;margin-top:8px;background:${BLUE};color:#fff;text-decoration:none;font-weight:bold;padding:13px 22px;border-radius:10px">${esc(label)}</a>`;

/* A sign-in style email: a heading, a line, one button, and the link spelled out. */
export function linkEmail(heading: string, line: string, button_: string, url: string) {
  const text = `${heading}\n\n${line}\n\n${url}\n\nIf you didn't ask for this, you can ignore this email.`;
  const html = frame(480, `<h1 style="margin:0 0 12px;font-size:24px;letter-spacing:-0.5px">${esc(heading)}</h1>
<p style="margin:0 0 16px;font-size:16px;line-height:1.5;color:#3b3d42">${esc(line)}</p>
${button(url, button_)}
<p style="margin:24px 0 0;font-size:13px;line-height:1.5;color:#64666d">Or open this link: <br><a href="${esc(url)}" style="color:${BLUE};word-break:break-all">${esc(url)}</a></p>
<p style="margin:16px 0 0;font-size:13px;color:#64666d">If you didn't ask for this, you can ignore this email.</p>`);
  return { text, html };
}

/* A written message, such as a support reply: a heading, the message as typed (line breaks kept), and a button to the
   whole conversation. No "you didn't ask for this" line, because the person wrote to us first. */
export function messageEmail(heading: string, message: string, button_: string, url: string, footer: string) {
  const text = `${message}\n\n${button_}: ${url}\n\n${footer}`;
  const paras = message.split(/\n{2,}/).map((p) => `<p style="margin:0 0 14px;font-size:16px;line-height:1.55;color:#24262b">${esc(p).replace(/\n/g, "<br>")}</p>`).join("");
  const html = frame(560, `<h1 style="margin:0 0 16px;font-size:24px;letter-spacing:-0.5px">${esc(heading)}</h1>
${paras}
${button(url, button_)}
<p style="margin:24px 0 0;font-size:13px;line-height:1.5;color:#64666d">${esc(footer)}</p>`);
  return { text, html };
}

/* A sign-in code for staff: the code large enough to read at a glance, and nothing to tap. */
export function codeEmail(code: string, minutes: number) {
  const text = `Your ${site.name} sign-in code is ${code}. It works for ${minutes} minutes.\n\nIf you didn't just sign in, change your password.`;
  const html = frame(480, `<h1 style="margin:0 0 12px;font-size:24px;letter-spacing:-0.5px">Your sign-in code</h1>
<p style="margin:0 0 20px;font-size:34px;font-weight:bold;letter-spacing:6px;color:#111214">${esc(code)}</p>
<p style="margin:0;font-size:15px;line-height:1.5;color:#3b3d42">It works for ${minutes} minutes.</p>
<p style="margin:16px 0 0;font-size:13px;color:#64666d">If you didn't just sign in, change your password.</p>`);
  return { text, html };
}
