# SETUP

## C/C++ requirements

* Raylib. This project was made with Raylib 6.2.
* Mingw64. I worked with MSYS2. Idk if that matters.
* C++17 standard.

### Mingw64 packages

| `pacman` Package        | Command            | Purpose                                       |  
| ----------------------- | ------------------ | --------------------------------------------- |  
| `mingw-w64-x86_64-gcc`  | `g++` (also `gcc`) | Compiling & linking                           |  
| `mingw-w64-x86_64-gdb`  | `gdb`              | Debugging                                     |  
| `mingw-w64-x86_64-make` | `mingw32-make`     | Running the makefile                          |  
| `mingw-w64-x86_64-zlib` | None               | Provides `libz-1.dll`, which is needed by GDB |  

You also need the `rm` command (which is used in the makefile's `clean` rule), which for MSYS2 comes from the `coreutil` package&mdash;but MSYS2 comes with that package already installed.

I chose NOT to use mingw64/pacman's Raylib package. In hindsight, that probably would have been easier, but oh well&hellip;

### Makefile config set up

**In the project root, you must make your own `config.mk` to set a `RAYLIB_DIR` variable specifying the path to the folder that contains Raylib** on your machine. (This is the folder w/ the `include/` and `lib/` subfolders.)

Example:

```
RAYLIB_DIR = C:/libs/raylib-6.2
```

## Set up for VS Code

Here are the (bare minimum) options I'm using for this project, as I work in VS Code.

I've replaced some machine-specific paths with some "variables" of sorts. Replace instances of these in the files below with the correct path for your machine:

* `RAYLIB_DIR`: Path to your folder w/ Raylib. (This is the folder w/ `include/` and `lib/` subdirectories.) 
* `MSYS64_DIR`: Path to the folder with `mingw64/`. e.g., `C:/msys64/`.

### `c_cpp_properties.json`

```json
{
  "configurations": [
    {
      "name": "Win32",
      "includePath": [
        "${workspaceFolder}/**",
        "RAYLIB_DIR/include",                        // change: Raylib location
      ],
    "cppStandard": "c++17",                          // match makefile -std
    "intelliSenseMode": "windows-gcc-x64",
    "compilerPath": "MSYS64_DIR/mingw64/bin/g++.exe" // change
    }
  ],
  "version": 4
}
```

**NOTE**: As of right now, the makefile in this directory specifies the C++17 standard. But idk I may change it and forget to change this README so who knows.

### `tasks.json`

```json
{
  "version": "2.0.0",
  "tasks": [{
    "label": "build",
    "type": "process",
    "command": "MSYS64_DIR/mingw64/bin/mingw32-make.exe",
    "options": { "env": "MSYS64_DIR/mingw64/bin;${env:PATH}" },
    "group": { "kind": "build", "isDefault": true },
    "problemMatcher": "$gcc"
  }]
}
```

`group` and `problemMatcher` aren't strictly required, but they give you `CTRL`+`SHIFT`+`B` to build and clickable compiler errors. The `PATH` entry in `options` also isn't strictly required, but it lets `make` find `g++` even if `MSYS2` isn't on your system path.

### `launch.json`

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "(gdb) Launch",
      "type": "cppdbg",
      "request": "launch",
      "preLaunchTask": "build",
      "program": "${workspaceFolder}/game.exe",   // match makefile's .exe
      "cwd": "${workspaceFolder}",                // (where relative asset paths start)
      "environment": [
        { "name": "PATH", "value": "MSYS64_DIR/mingw64/bin;${env:PATH}" }
      ],
      "MIMode": "gdb",
      "miDebuggerPath": "MSYS64_DIR/mingw64/bin/gdb.exe",
      "setupCommands": [
        {
          "description": "Enable pretty-printing for gdb",
          "text": "-enable-pretty-printing",
          "ignoreFailures": true
        },
      ]
    }
  ]
}
```
