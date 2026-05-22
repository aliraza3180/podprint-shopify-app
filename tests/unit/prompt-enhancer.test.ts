import { describe, expect, it } from "vitest";
import { enhancePrompt } from "../../app/lib/ai/prompt-enhancer";

describe("enhancePrompt", () => {
  it("combines merchant prefix, style preset, and universal suffix", () => {
    const result = enhancePrompt("a fierce tiger", "vintage-tee", "brand style");
    expect(result.prompt).toContain("brand style");
    expect(result.prompt).toContain("vintage screen print");
    expect(result.prompt).toContain("a fierce tiger");
    expect(result.prompt).toContain("print-ready design");
    expect(result.negativePrompt).toContain("copyrighted character");
  });

  it("works without style preset", () => {
    const result = enhancePrompt("minimal logo", null);
    expect(result.prompt).toContain("minimal logo");
  });
});
