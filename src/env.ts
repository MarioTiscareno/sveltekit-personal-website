import { defineEnvVars } from '@sveltejs/kit/env';

// Inlined at build time: the pipeline passes these as Docker build args
export const variables = defineEnvVars({
	EMAIL_TO: { static: true },
	MAIL_PROVIDER: { static: true },
	MAILGUN_API_KEY: { static: true },
	MAILGUN_DOMAIN: { static: true },
	MAILGUN_SENDER: { static: true },
	SENDGRID_API_KEY: { static: true },
	SENDGRID_SENDER: { static: true }
});
