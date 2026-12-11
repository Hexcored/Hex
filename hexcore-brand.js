/* Branding-only overlay. Does not invoke, modify, or trigger exploit routines. */
(function () {
  function addBrand() {
    if (document.getElementById("hexcore-brandbar")) return;
    var bar = document.createElement("div");
    bar.id = "hexcore-brandbar";
    bar.appendChild(document.createTextNode("HEXCORE JB"));
    var sub = document.createElement("small");
    sub.textContent = "PS4 BROWSER HOST · SOURCE PRESERVED";
    bar.appendChild(sub);
    document.body.appendChild(bar);
    document.title = "HEXCORE JB — PS4 Browser Host";
  }
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", addBrand, { once: true });
  } else {
    addBrand();
  }
})();
