# Agentic Systems Engineering for Safety related Systems

A LaTeX book scaffold. Edit `main.tex` for the title, author, packages, and chapter order; write the book in `frontmatter/` and `chapters/`. Put illustrations in `figures/` and reference them with `\includegraphics`.

## Build on Windows

1. Install [MiKTeX](https://miktex.org/download) and finish its initial setup. Enable automatic installation of missing packages, or install the packages requested by MiKTeX Console. Make sure `pdflatex` is on your PATH, then open a new PowerShell session.
2. From the repository root, run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\build.ps1
   ```

3. Open `build/main.pdf`. The script runs LaTeX twice to resolve the table of contents and ordinary cross-references. For persistent reference warnings, run it again. Errors are also recorded in `build/main.log`.

To remove generated files, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build.ps1 -Clean
```

The build currently uses PDFLaTeX and does not require Perl, `latexmk`, Graphviz, or other graphics tools. PDFLaTeX supports PDF, PNG, and JPEG figures directly. A bibliography processor and diagram generation can be added when needed.
