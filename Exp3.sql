const svg = document.getElementById("drawingArea");

let isDrawing = false;
let path; // current drawing path

// Mouse down → start drawing
svg.addEventListener("mousedown", (e) => {
  isDrawing = true;
  const { x, y } = getMousePosition(e);
  path = document.createElementNS("http://www.w3.org/2000/svg", "path");
  path.setAttribute("stroke", "blue");
  path.setAttribute("stroke-width", "2");
  path.setAttribute("fill", "none");
  path.setAttribute("d", M ${x} ${y}); // Move to start point
  svg.appendChild(path);
});

// Mouse move → add to path
svg.addEventListener("mousemove", (e) => {
  if (!isDrawing) return;
  const { x, y } = getMousePosition(e);
  let d = path.getAttribute("d");
  path.setAttribute("d", ${d} L ${x} ${y}); // Add line to new point
});

// Mouse up → stop drawing
svg.addEventListener("mouseup", () => {
  isDrawing = false;
});

// Utility: get mouse position relative to SVG
function getMousePosition(evt) {
  const rect = svg.getBoundingClientRect();
  return {
    x: evt.clientX - rect.left,
    y: evt.clientY - rect.top
  };
}