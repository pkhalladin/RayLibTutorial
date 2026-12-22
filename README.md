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

**Windows** (in *x64 Native Tools Command Prompt for VS*):

```
cmake -S . -B build
cmake --build build
```

The program lands in `build\Debug\`. Visual Studio can also open this folder directly (*File → Open → Folder*).

**Browser** (needs [emsdk](https://emscripten.org/docs/getting_started/downloads.html), activated in the same terminal):

```
emcmake cmake -S . -B build-web
cmake --build build-web
```

The page lands in `build-web\site\<tutorial>\` (`index.html`, `index.js`, `index.wasm`). Opening `index.html`
from disk gives a black page (the browser blocks loading `index.wasm` from `file://`); serve it, e.g.
`emrun index.html`.

`build.bat` runs both builds and copies the web files to `docs\` (GitHub Pages). Set your emsdk folder in it
(`EMSDK_DIR`).

---

# Tutoriale raylib (C++)

Niezależne tutoriale programowania gier w [raylib](https://www.raylib.com/) i C++. Każdy folder to jeden
film i jeden problem do rozwiązania. Każde demo działa też w przeglądarce (WebAssembly), bez instalacji.

**Dema:** https://pkhalladin.github.io/RayLibTutorial/

## Budowanie

raylib 6.2 pobiera CMake przy pierwszym buildzie.

**Windows** (w *x64 Native Tools Command Prompt for VS*): `cmake -S . -B build`, potem `cmake --build build`.
Program trafia do `build\Debug\`. Visual Studio otworzy też ten folder wprost (*Plik → Otwórz → Folder*).

**Przeglądarka** (wymaga [emsdk](https://emscripten.org/docs/getting_started/downloads.html) aktywowanego
w tym samym terminalu): `emcmake cmake -S . -B build-web`, potem `cmake --build build-web`. Strona trafia do
`build-web\site\<tutorial>\`. Otwarta z dysku daje czarną stronę (przeglądarka blokuje `index.wasm`
z `file://`), więc uruchamiasz ją przez serwer, np. `emrun index.html`.

`build.bat` robi oba buildy i kopiuje pliki strony do `docs\` (GitHub Pages). Folder emsdk ustawiasz w nim
(`EMSDK_DIR`).

License: MIT
