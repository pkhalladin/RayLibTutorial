# raylib tutorials (C++)

Standalone game-programming tutorials with [raylib](https://www.raylib.com/) in C++.
Each folder is one video and one self-contained problem. Every demo also runs in the browser
(WebAssembly), no install needed.

**Demos:** https://pkhalladin.github.io/RayLibTutorial/

| # | topic | demo | source |
|---|---|---|---|
| 01 | First window | [run](https://pkhalladin.github.io/RayLibTutorial/01-first-window/) | [01-first-window](01-first-window/) |

## Build

raylib 6.2 is downloaded by CMake on the first build.

- **Visual Studio 2022/2026:** *File → Open → Folder*, pick this folder, choose a tutorial as the startup item.
- **Command line (Windows):** `build.bat desktop`, `build.bat web` or `build.bat` for both.
  Desktop builds land in `build\desktop`, web builds are copied to `docs\` (served by GitHub Pages).
  The web build needs [emsdk](https://emscripten.org/docs/getting_started/downloads.html); set its folder
  in `build.bat` (`EMSDK_DIR`).

---

# Tutoriale raylib (C++)

Niezależne tutoriale programowania gier w [raylib](https://www.raylib.com/) i C++. Każdy folder to jeden
film i jeden problem do rozwiązania. Każde demo działa też w przeglądarce (WebAssembly), bez instalacji.

**Dema:** https://pkhalladin.github.io/RayLibTutorial/

## Budowanie

raylib 6.2 pobiera CMake przy pierwszym buildzie.

- **Visual Studio 2022/2026:** *Plik → Otwórz → Folder*, wskaż ten folder, wybierz tutorial jako element startowy.
- **Wiersz poleceń (Windows):** `build.bat desktop`, `build.bat web` albo `build.bat` (obie wersje).
  Wersja na pulpit trafia do `build\desktop`, wersja przeglądarkowa do `docs\` (GitHub Pages).
  Build do przeglądarki wymaga [emsdk](https://emscripten.org/docs/getting_started/downloads.html);
  jego folder ustawiasz w `build.bat` (`EMSDK_DIR`).

License: MIT
