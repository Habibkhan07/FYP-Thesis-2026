# FYP-Thesis-2026

This repository contains the LaTeX source code for our Final Year Project (FYP) thesis, designed to meet the formatting guidelines of Government College University (GCU) Lahore for the BS Computer Science program.

## Features
- **Format:** Adheres to GCU Lahore margins (1.5" left for binding, 1" for others) and double spacing.
- **Font:** Uses Times New Roman as per university standards.
- **Structure:** Modularized with individual `.tex` files for each chapter to maintain a clean project structure.

## Compilation Instructions
To compile the document into a PDF, you can use any standard LaTeX distribution (like TeX Live or MiKTeX) along with an editor (like TeXstudio, VS Code with LaTeX Workshop, or Overleaf).

```bash
latexmk -pdf main.tex
```

## Note on Margins
During active writing on a digital screen, the left margin in `main.tex` is temporarily set to `1 inch` for readability. **Before the final printing and hard binding, ensure the left margin is reverted to `1.5 inches` as commented in `main.tex`.**
