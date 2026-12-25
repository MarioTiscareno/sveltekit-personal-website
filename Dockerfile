FROM node:24-alpine AS builder
WORKDIR /app
RUN corepack enable
COPY package.json pnpm-lock.yaml pnpm-workspace.yaml .npmrc ./
RUN pnpm install --frozen-lockfile
COPY . .

ARG SENDGRID_API_KEY
ENV SENDGRID_API_KEY=$SENDGRID_API_KEY

ARG SENDGRID_SENDER
ENV SENDGRID_SENDER=$SENDGRID_SENDER

ARG MAILGUN_DOMAIN
ENV MAILGUN_DOMAIN=$MAILGUN_DOMAIN

ARG MAILGUN_API_KEY
ENV MAILGUN_API_KEY=$MAILGUN_API_KEY

ARG MAILGUN_SENDER
ENV MAILGUN_SENDER=$MAILGUN_SENDER

ARG MAIL_PROVIDER
ENV MAIL_PROVIDER=$MAIL_PROVIDER

ARG EMAIL_TO
ENV EMAIL_TO=$EMAIL_TO

RUN npm run build
RUN pnpm prune --prod

FROM node:24-alpine
WORKDIR /app
COPY --from=builder /app/build build/
COPY --from=builder /app/node_modules node_modules/
COPY package.json .
EXPOSE 3000
ENV NODE_ENV=production
CMD [ "node", "build" ]