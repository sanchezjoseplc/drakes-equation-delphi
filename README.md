# Drake Equation Pascal Sources

This repository contains two console programs that estimate the number of detectable extraterrestrial civilizations in the Milky Way using the Drake Equation:

`N = R* x fp x ne x fl x fi x fc x L`

Both programs print two scenarios:

- Standard Drake Equation (optimistic)
- Conservative Drake Equation (realistic)

## Files

- `DrakesEquation.pas` - Delphi version
- `DrakesEquationfpc.pas` - Free Pascal version

## What The Program Shows

For each scenario, the program prints:

- estimated Earth-like planets
- estimated detectable civilizations
- fraction of Earth-like planets with detectable civilizations
- a "1 in X planets" style comparison
- percentage of Earth-like planets with detectable civilizations

## Build And Run

### Delphi

Compile `DrakesEquation.pas` with Delphi from the project folder:

```bat
dcc32 DrakesEquation.pas
DrakesEquation.exe
```

If you are using a 64-bit Delphi toolchain, use the matching Delphi compiler command available in your installation.

### Free Pascal

Compile `DrakesEquationfpc.pas` with Free Pascal:

```bat
fpc DrakesEquationfpc.pas
DrakesEquationfpc.exe
```

## Notes

- The Delphi and Free Pascal versions are kept separate because their compiler modes differ.
- Generated files such as `.exe` and `.o` are excluded from git by `.gitignore`.
- Console output uses ANSI color escape sequences for bright green text on compatible terminals.

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.