import { inngest } from "../client";

/** Placeholder — wired in Prompt 7 (production file pipeline). */
export const functions = [
  inngest.createFunction(
    { id: "podprint-healthcheck" },
    { event: "podprint/healthcheck" },
    async () => ({ ok: true }),
  ),
];
