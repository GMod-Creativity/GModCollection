"use strict";
/* Loaded before the page is drawn, so a chosen theme never flashes the other one. */
(() => {
  const root = document.documentElement;
  const apply = theme => {
    if (theme === "light" || theme === "dark") root.dataset.theme = theme;
    else delete root.dataset.theme;
  };
  /* storage can be blocked by the browser; the menu then works until the page closes */
  try { apply(localStorage.getItem("theme")); } catch {}
  document.addEventListener("DOMContentLoaded", () => {
    const menu = document.getElementById("theme");
    menu.value = root.dataset.theme || "";
    menu.addEventListener("change", () => {
      apply(menu.value);
      try { localStorage.setItem("theme", menu.value); } catch {}
    });
  });
})();
