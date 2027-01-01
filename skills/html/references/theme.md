# Dark first, light on request

Use the page's own palette and a stable storage key specific to it. Restore the choice in the head before paint. Without storage the button still works for this visit.

```html
<script>
  const themeKey = "my-page:theme";
  const root = document.documentElement;
  try {
    if (localStorage.getItem(themeKey) === "light") root.dataset.theme = "light";
  } catch {}
</script>
<style>
  :root { color-scheme: dark; --paper: #152032; --ink: #eef5ff; }
  :root[data-theme="light"] { color-scheme: light; --paper: #faf8f1; --ink: #182232; }
  body { background: var(--paper); color: var(--ink); }
</style>
```

Place the switch wherever it fits, outside optional navigation.

```html
<button type="button" id="light" hidden>Light theme</button>
<script>
  const light = document.getElementById("light");
  function syncTheme() {
    light.setAttribute("aria-pressed", root.dataset.theme === "light");
  }
  syncTheme();
  light.hidden = false;
  light.onclick = () => {
    root.dataset.theme = root.dataset.theme === "light" ? "dark" : "light";
    syncTheme();
    try { localStorage.setItem(themeKey, root.dataset.theme); } catch {}
  };
</script>
```

Check the first visit, reload after switching, and blocked storage. Check focus rings, selected controls and graphic labels against both backgrounds. Use CSS variables or `currentColor` in SVG. Redraw theme-dependent canvas content on a change.
