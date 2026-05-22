// @ts-check
export function run(input) {
  const errors = [];
  for (const line of input.cart.lines) {
    const designId = line.designId?.value;
    const configRaw =
      line.merchandise?.product?.personalizationConfig?.value;
    if (!configRaw) continue;
    if (!designId) {
      errors.push({
        localizedMessage: `${line.merchandise.product.title}: please complete personalization before checkout.`,
        target: "$.cart",
      });
    }
  }
  return { errors };
}
