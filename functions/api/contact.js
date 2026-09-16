const EMAIL = /^\S+@\S+\.\S+$/;

function field(value, maximum) {
  return typeof value === "string" ? value.trim().slice(0, maximum) : "";
}

function response(body, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
  });
}

export async function onRequestPost(context) {
  const { request, env } = context;
  const origin = request.headers.get("Origin");
  const requestOrigin = new URL(request.url).origin;
  const allowedOrigins = new Set([requestOrigin, "https://r-link.site", "https://lab.r-link.site"]);
  if (origin && !allowedOrigins.has(origin)) return response({ error: "Invalid request origin." }, 403);

  let payload;
  try {
    payload = await request.json();
  } catch {
    return response({ error: "Invalid request body." }, 400);
  }

  const name = field(payload.name, 100);
  const email = field(payload.email, 254);
  const company = field(payload.company, 120);
  const useCase = field(payload.useCase, 1000);
  if (field(payload.companyWebsite, 200)) return response({ ok: true });
  if (!name || !EMAIL.test(email) || !useCase) {
    return response({ error: "Enter your name, a valid email address, and a use case." }, 422);
  }

  const apiKey = env.RESEND_API_KEY;
  const recipient = env.CONTACT_TO_EMAIL;
  const sender = env.CONTACT_FROM_EMAIL;
  if (!apiKey || !recipient || !sender) {
    console.error("Contact mail is not configured.");
    return response({ error: "Contact delivery is not configured yet." }, 503);
  }

  const sent = await fetch("https://api.resend.com/emails", {
    method: "POST",
    headers: {
      Authorization: `Bearer ${apiKey}`,
      "Content-Type": "application/json",
      "User-Agent": "r-link-contact/1.0",
    },
    body: JSON.stringify({
      from: sender,
      to: [recipient],
      reply_to: email,
      subject: `R//LINK demo request — ${name}`,
      text: [
        "New R//LINK demo request", "", `Name: ${name}`, `Email: ${email}`,
        `Company: ${company || "Not provided"}`, "", "Use case:", useCase,
      ].join("\n"),
    }),
  });

  if (!sent.ok) {
    console.error("Resend rejected contact request", sent.status);
    return response({ error: "We could not send your request. Please try again." }, 502);
  }
  return response({ ok: true });
}
