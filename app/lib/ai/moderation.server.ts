/** Layered moderation — full pipeline in Prompt 6. */
export async function moderatePrompt(_prompt: string) {
  return { allowed: true, reason: null as string | null };
}
