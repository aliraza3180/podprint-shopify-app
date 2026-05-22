export type QualityLevel = "ok" | "warning" | "error";

export function checkEffectiveDpi(
  sourceWidthPx: number,
  printWidthIn: number,
  layerWidthFraction: number,
  targetDpi = 300,
): QualityLevel {
  if (!sourceWidthPx || !printWidthIn || !layerWidthFraction) return "error";
  const printedWidthIn = printWidthIn * layerWidthFraction;
  const effectiveDpi = sourceWidthPx / printedWidthIn;
  if (effectiveDpi >= targetDpi) return "ok";
  if (effectiveDpi >= 150) return "warning";
  return "error";
}
