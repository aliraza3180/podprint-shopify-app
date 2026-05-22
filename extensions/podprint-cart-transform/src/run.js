// @ts-check
/**
 * @param {import("../generated/api").RunInput} input
 * @returns {import("../generated/api").FunctionRunResult}
 */
export function run(input) {
  const operations = [];
  for (const line of input.cart.lines) {
    const designId = line.attribute?.value;
    const configRaw =
      line.merchandise?.product?.personalizationConfig?.value;
    if (!designId || !configRaw) continue;
    try {
      const config = JSON.parse(configRaw);
      if (config.personalizationAddonCents) {
        // Price adjustment wired in Prompt 8
      }
    } catch {
      continue;
    }
  }
  return { operations };
}
