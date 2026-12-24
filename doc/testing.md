Testing KYOSU {#testing}
=============

# Running the tests {#testing-run}

The tests build and run from the root of a [repository clone](@ref setup-git-clone):

```bash
cmake -S . -B build -G Ninja -DKYOSU_BUILD_TEST=ON -DCMAKE_CXX_FLAGS="-O0 -DEVE_NO_FORCEINLINE"
cmake --build build --target unit.complex.acos.exe
ctest --test-dir build -R unit.complex.acos.exe
```

The macro `EVE_NO_FORCEINLINE` turns off the forced inlining of the EVE functions, which would take most of the test
compile time. The tests pass without this inlining.

The tests are outside the default target, so `cmake --build build` alone builds none of them. Each source file has its
own target, named after its path, and each directory has a target that builds every test below it:

| Target | Content |
|---|---|
| `kyosu-test` | the unit tests and the documentation examples |
| `unit.exe` | the unit tests |
| `unit.complex.exe` | the unit tests on complex numbers |
| `unit.quaternion.exe` | the unit tests on quaternions |
| `unit.function.exe` | the unit tests of the functions on any algebra |
| `unit.infra.exe` | the unit tests of the types, the constants, and the traits |
| `doc.exe` | the documentation examples |
| `doc.sqrt.exe` | the example of one function, `kyosu::sqrt` |

The targets `kyosu-test` and `unit.exe` take a long time to build. After a change to one function, only its test
target has to be built.

The test programs, the examples included, are written to `build/unit`. The command `ctest -R` runs the tests whose name
matches a regular expression.

# Presets {#testing-presets}

The presets in `CMakePresets.json` are the CI configurations. Each uses the Ninja generator and a build tree under
`build/`, with `Debug` as the default configuration:

| Preset | Configuration |
|---|---|
| `gcc`, `clang` | the compiler alone |
| `gcc-avx2`, `clang-avx2` | the compiler with AVX2 enabled |
| `gcc-no-pch` | the tests without the precompiled header, so that a missing include is an error |
| `gcc-sanitize`, `clang-sanitize` | AddressSanitizer and UndefinedBehaviorSanitizer |
| `gcc-coverage`, `clang-coverage` | the coverage instrumentation |
| `clang-compile-cost` | the compile cost of each test |
| `gcc-bench`, `clang-bench` | the benchmarks |
| `gcc-demos`, `clang-demos` | the interactive demos |
| `clang-macos`, `clang-macos-libc++` | macOS, with the default standard library and with libc++ |

```bash
cmake --preset gcc
cmake --build build/gcc --target unit.complex.acos.exe
ctest --preset gcc -R unit.complex.acos.exe
```

Every build preset builds the target `kyosu-test`, except the demo presets, which build `kyosu-demos`.
The Linux presets call `g++` and `clang++`. The CI runs them in its
[compilers image](https://github.com/jfalcou/compilers).

# CMake options {#testing-options}

The build takes these CMake options:

| Option | Default | Effect |
|---|---|---|
| `KYOSU_BUILD_TEST` | `ON` in the top-level project, `OFF` in a subproject | adds the tests and the benchmarks |
| `KYOSU_USE_PCH` | `ON` | builds the tests with a precompiled header |
| `KYOSU_BUILD_DOCUMENTATION` | `OFF` | adds the target `kyosu-doxygen` |
| `KYOSU_ENABLE_SANITIZERS` | `OFF` | builds the tests with ASan and UBSan |
| `KYOSU_ENABLE_COVERAGE` | `OFF` | adds the target `kyosu-coverage-report` |
| `KYOSU_COMPILE_COST` | `OFF` | measures the peak memory and the CPU time that each test takes to compile |
| `KYOSU_BUILD_DEMOS` | `OFF` | adds the target `kyosu-demos` |
| `KYOSU_EXTERNAL_DEPENDENCIES` | `OFF` | uses the installed dependencies, and **COPACABANA** from `COPACABANA_SOURCE_DIR`, without fetching them |

Options are passed on the configure line, as in
`cmake -S . -B build-sanitize -G Ninja -DKYOSU_ENABLE_SANITIZERS=ON`.

# Documentation {#testing-documentation}

The target `kyosu-doxygen` writes the documentation in `build/doc`:

```bash
cmake -S . -B build -G Ninja -DKYOSU_BUILD_TEST=OFF -DKYOSU_BUILD_DOCUMENTATION=ON
cmake --build build --target kyosu-doxygen
```

The configure step downloads the EVE tag file, which gives the `eve::` references their links. Without a network, these
references are plain text, and a warning reports it.

# Test layout {#testing-layout}

The `test` directory has four kinds of sources:

- `test/unit`: each source file is a [TTS](https://jfalcou.github.io/tts/) program, compiled to the test
  `unit.<directory>.<file>.exe`.
- `test/doc`: each source file is a documentation example, compiled to the test `doc.<file>.exe`.
- `test/benchmarks`: each source file is a benchmark, which the target `kyosu-bench` builds.
- `test/integration`: the projects that the integration workflow builds. Each gets **KYOSU** in one of three ways: by
  CPM, by FetchContent, or as an installed package.

A source file added to `test/unit`, `test/doc`, or `test/benchmarks` becomes a target at the next build, which collects
the `.cpp` files of these directories again. A unit test source file begins with the license banner, as
`test/unit/infra/version.cpp` does:

@include unit/infra/version.cpp
