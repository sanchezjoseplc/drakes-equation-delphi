{
  DrakesEquationFPC.pas
  ---------------------
  Simulates the Drake Equation to estimate the number of detectable
  extraterrestrial civilizations in the Milky Way galaxy.

  The Drake Equation (formulated by Frank Drake in 1961) is:
    N = R* x fp x ne x fl x fi x fc x L

  Where:
    R*  = Average rate of star formation per year in the galaxy
    fp  = Fraction of those stars that have planetary systems
    ne  = Average number of planets per star that can support life
    fl  = Fraction of those planets where life actually appears
    fi  = Fraction of life-bearing planets where intelligent life evolves
    fc  = Fraction of civilizations that develop detectable technology
    L   = Length of time (in years) such civilizations release detectable signals

  Two scenarios are provided:
    - Optimistic (Standard):    Uses high/best-case values for each factor
    - Conservative (Realistic): Uses low/cautious values for each factor

  Compiled with Free Pascal (FPC). Requires SysUtils for number formatting.
}
program DrakesEquationFPC;

{$mode objfpc}{$H+}

uses
  SysUtils;

const
  { Total estimated number of stars in the Milky Way galaxy }
  TotalStarsInGalaxy = 300000000000; // 300 billion stars

{ StandardDrakeEquation
  ----------------------
  Calculates N using optimistic (best-case) values for each Drake factor.

  Out parameter:
    EarthLikePlanets - Total number of planets estimated to be capable of
                       supporting life (TotalStarsInGalaxy * fp * ne).

  Returns:
    N - Estimated number of civilizations with detectable signals right now. }
function StandardDrakeEquation(out EarthLikePlanets: Double): Double;
var
  RStar, fp, ne, fl, fi, fc, L: Double;
begin
  // Optimistic values
  RStar := 2.0;   // 2 new stars formed per year
  fp    := 1.0;   // All stars have planets
  ne    := 1.0;   // 1 habitable planet per star on average
  fl    := 1.0;   // Life arises on every habitable planet
  fi    := 1.0;   // Intelligence always evolves where there is life
  fc    := 1.0;   // All intelligent species develop detectable technology
  L     := 10000; // Civilizations broadcast for 10,000 years

  EarthLikePlanets := TotalStarsInGalaxy * fp * ne;
  Result := RStar * fp * ne * fl * fi * fc * L;
end;

{ ConservativeDrakeEquation
  -------------------------
  Calculates N using conservative (realistic/cautious) values for each Drake factor.

  Out parameter:
    EarthLikePlanets - Total number of planets estimated to be capable of
                       supporting life (TotalStarsInGalaxy * fp * ne).

  Returns:
    N - Estimated number of civilizations with detectable signals right now. }
function ConservativeDrakeEquation(out EarthLikePlanets: Double): Double;
var
  RStar, fp, ne, fl, fi, fc, L: Double;
begin
  // More conservative values
  RStar := 2.0;   // 2 new stars formed per year
  fp    := 1.0;   // Most stars still assumed to have planets
  ne    := 0.3;   // Fewer habitable planets per star
  fl    := 0.01;  // Life arises on only 1% of habitable planets
  fi    := 0.01;  // Intelligence evolves on only 1% of life-bearing planets
  fc    := 0.1;   // Only 10% of intelligent species become detectable
  L     := 100;   // Short civilization lifespan of 100 years

  EarthLikePlanets := TotalStarsInGalaxy * fp * ne;
  Result := RStar * fp * ne * fl * fi * fc * L;
end;

{ PrintResults
  ------------
  Displays the Drake Equation results in a human-readable format.

  Parameters:
    N               - Number of estimated detectable civilizations (from Drake Equation)
    EarthLikePlanets - Number of planets capable of supporting life
    LabelText       - Heading label to display above the results section

  Outputs to console:
    - Estimated Earth-like planets
    - Estimated detectable civilizations (N)
    - Fraction of Earth-like planets with a detectable civilization
    - "1 in X planets" representation
    - Percentage of Earth-like planets with detectable civilizations }
procedure PrintResults(N: Double; EarthLikePlanets: Double; LabelText: String);
var
  Fraction: Double;
  OneInX: Double;
  HumanTerm: String;
  { HumanReadableNumber
    -------------------
    Converts a large floating-point number into a human-friendly string
    with a suffix (trillion / billion / million) for easier reading.

    Parameter:
      Value - The numeric value to format

    Returns:
      A formatted string such as "1.5 billion" or "300 trillion". }
  function HumanReadableNumber(Value: Double): String;
  begin
    if Value >= 1e12 then
      Result := FormatFloat('0.##', Value / 1e12) + ' trillion'
    else if Value >= 1e9 then
      Result := FormatFloat('0.##', Value / 1e9) + ' billion'
    else if Value >= 1e6 then
      Result := FormatFloat('0.##', Value / 1e6) + ' million'
    else
      Result := FormatFloat('0.#####', Value);
  end;
begin

  Writeln('--- ', LabelText, ' ---');
  Writeln('Estimated Earth-like planets: ', HumanReadableNumber(EarthLikePlanets));
  Writeln('Estimated detectable civilizations: N = ', HumanReadableNumber(N));

  if EarthLikePlanets > 0 then
  begin
    // Calculate what fraction of Earth-like planets currently host a detectable civilization
    Fraction := N / EarthLikePlanets;
    Writeln('Fraction of Earth-like planets with a detectable civilization:');
    Writeln('  ', FormatFloat('0.#########################', Fraction));
    if Fraction > 0 then
    begin
      // Express as "1 in X planets" for intuitive scale
      OneInX := 1 / Fraction;
      if OneInX >= 1e12 then
        HumanTerm := ' trillion'
      else if OneInX >= 1e9 then
        HumanTerm := ' billion'
      else if OneInX >= 1e6 then
        HumanTerm := ' million'
      else
        HumanTerm := '';
      Writeln('  (That''s 1 in ', FormatFloat('0', OneInX), HumanTerm, ' planets)');

      // Show percentage of Earth-like planets with intelligent life
      Writeln('  Percentage of Earth-like planets with detectable civilizations: ',
        FormatFloat('0.###############', Fraction * 100), '%');
    end;
  end;

  Writeln;
end;

{ Main program entry point.
  Runs both the optimistic and conservative Drake Equation estimates,
  then prints results for each scenario. Output is rendered in bright
  green using an ANSI escape code for improved readability in terminals
  that support ANSI colors. }
var
  NStandard, NConservative: Double;
  EarthsStandard, EarthsConservative: Double;
begin
  // ANSI escape code for bright green (high contrast) text
  Write(#27'[92m');

  Writeln('=== Drake Equation Simulator (Free Pascal) ===');
  Writeln;

  NStandard := StandardDrakeEquation(EarthsStandard);
  PrintResults(NStandard, EarthsStandard, 'Standard Drake Equation (Optimistic) Estimate');

  NConservative := ConservativeDrakeEquation(EarthsConservative);
  PrintResults(NConservative, EarthsConservative, 'Conservative Input Numbers Drake Equation(Realistic) Estimate');

  Write('Press ENTER to exit...');
  Readln;

  // Reset color
  Write(#27'[0m');
end.

