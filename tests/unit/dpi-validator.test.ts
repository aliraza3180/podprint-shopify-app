import { describe, expect, it } from "vitest";
import { checkEffectiveDpi } from "../../app/lib/production/dpi-validator";

describe("checkEffectiveDpi", () => {
  it("returns ok at 300+ effective DPI", () => {
    expect(checkEffectiveDpi(3600, 12, 1)).toBe("ok");
  });

  it("returns warning between 150 and 300", () => {
    expect(checkEffectiveDpi(1800, 12, 1)).toBe("warning");
  });

  it("returns error below 150", () => {
    expect(checkEffectiveDpi(600, 12, 1)).toBe("error");
  });
});
