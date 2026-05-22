import { STYLE_PRESETS } from "./style-presets";

export interface EnhancedPrompt {
  prompt: string;
  negativePrompt: string;
}

export function enhancePrompt(
  userPrompt: string,
  stylePreset: string | null,
  merchantPrefix = "",
): EnhancedPrompt {
  const stylePrefix = stylePreset
    ? STYLE_PRESETS[stylePreset as keyof typeof STYLE_PRESETS]?.promptPrefix ?? ""
    : "";
  const universalSuffix =
    ", isolated on transparent background, clean lines, high contrast, print-ready design, centered composition";
  const negativePrompt =
    "low quality, blurry, watermark, text artifacts, jpeg artifacts, copyrighted character, brand logo, real person face";

  const prompt = [merchantPrefix, stylePrefix, userPrompt, universalSuffix]
    .filter(Boolean)
    .join(", ");

  return { prompt, negativePrompt };
}
