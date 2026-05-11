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

## Example Output

Sample output from the Free Pascal version:

```text
=== Drake Equation Simulator (Free Pascal) ===

--- Standard Drake Equation (Optimistic) Estimate ---
Estimated Earth-like planets: 300 billion
Estimated detectable civilizations: N = 20000
Fraction of Earth-like planets with a detectable civilization:
	0.000000066666666666666668
	(That's 1 in 15 million planets)
	Percentage of Earth-like planets with detectable civilizations: 0.000006666666667%

--- Conservative Input Numbers Drake Equation(Realistic) Estimate ---
Estimated Earth-like planets: 90 billion
Estimated detectable civilizations: N = 0.0006
Fraction of Earth-like planets with a detectable civilization:
	0.0000000000000066666666667
	(That's 1 in 150 trillion planets)
	Percentage of Earth-like planets with detectable civilizations: 0.000000000000667%
```

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.