/** Bootstrap bundle — lazy-loads podprint-app.js on CTA click. */
document.querySelectorAll("[data-podprint-open]").forEach((btn) => {
  btn.addEventListener("click", () => {
    const root = btn.closest("[data-podprint]");
    const origin = root?.getAttribute("data-app-origin") ?? "";
    import(/* @vite-ignore */ `${origin}/extensions/podprint-personalizer/assets/podprint-app.js`).catch(() => {
      console.warn("[PODPrint] Personalizer app not built yet — run pnpm build:storefront");
    });
  });
});
