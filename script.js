const tabs = document.querySelectorAll(".tab");
const panels = document.querySelectorAll(".menu-panel");

tabs.forEach((tab) => {
  tab.addEventListener("click", () => {
    const selected = tab.dataset.tab;

    tabs.forEach((item) => {
      const active = item === tab;
      item.classList.toggle("active", active);
      item.setAttribute("aria-selected", String(active));
    });

    panels.forEach((panel) => {
      const active = panel.id === selected;
      panel.hidden = !active;
      panel.classList.toggle("active", active);
    });

    window.scrollTo({ top: 0, behavior: "smooth" });
  });
});
