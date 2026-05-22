import {
  reactExtension,
  Image,
  BlockStack,
  InlineStack,
  Text,
  useCartLines,
} from "@shopify/ui-extensions-react/checkout";

export default reactExtension(
  "purchase.checkout.cart-line-item.render-after",
  () => <DesignThumb />,
);

function DesignThumb() {
  const lines = useCartLines();
  return (
    <BlockStack spacing="tight">
      {lines.map((line) => {
        const previewUrl = line.attributes?.find(
          (a) => a.key === "_podprint_preview_url",
        )?.value;
        const summary = line.attributes?.find(
          (a) => a.key === "Personalization",
        )?.value;
        if (!previewUrl) return null;
        return (
          <InlineStack key={line.id} spacing="tight" blockAlignment="center">
            <Image
              source={previewUrl}
              accessibilityDescription="Custom design"
              border="base"
            />
            <Text size="small" appearance="subdued">
              {summary || "Custom design"}
            </Text>
          </InlineStack>
        );
      })}
    </BlockStack>
  );
}
