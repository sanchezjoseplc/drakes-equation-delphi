{
  FindFile.pas
  ------------
  A command-line file search utility for Windows.
  Searches a drive or folder recursively for files matching a given name or
  wildcard pattern and prints each match with its size and last-modified date.

  Usage:
    FindFile <pattern> [start-folder]

  Examples:
    FindFile *.pas
    FindFile report*.txt C:\Users\Jose\Documents
    FindFile DrakesEquation.pas C:\

  Compiled with Free Pascal (FPC):
    fpc FindFile.pas

  Notes:
    - Pattern matching uses the OS wildcard rules (* and ?).
    - If no start folder is given, the search begins in the current directory.
    - Hidden and system files are included in the results.
    - The total match count is printed at the end.
}
program FindFile;

{$mode objfpc}{$H+}

uses
  SysUtils;

var
  // Command-line arguments
  SearchPattern : string;  // filename or wildcard (e.g. *.pas)
  StartFolder   : string;  // root folder to start the search from
  MatchCount    : Integer; // running total of files found

{ FormatFileSize
  --------------
  Converts a file size in bytes to a human-readable string.
  Shows bytes, KB, MB, or GB depending on magnitude. }
function FormatFileSize(Bytes: Int64): string;
begin
  if Bytes >= 1073741824 then
    Result := FormatFloat('0.## GB', Bytes / 1073741824)
  else if Bytes >= 1048576 then
    Result := FormatFloat('0.## MB', Bytes / 1048576)
  else if Bytes >= 1024 then
    Result := FormatFloat('0.# KB', Bytes / 1024)
  else
    Result := IntToStr(Bytes) + ' B';
end;

{ SearchDirectory
  ---------------
  Recursively searches a given folder for files whose name matches
  SearchPattern.  For every match it prints:
    full path | size | last-modified date+time

  Parameters:
    Folder - the directory to search in this call (sub-calls pass
             deeper directories). }
procedure SearchDirectory(const Folder: string);
var
  SR   : TSearchRec;
  Path : string;
begin
  // Ensure the folder path ends with a separator
  if (Length(Folder) > 0) and (Folder[Length(Folder)] <> PathDelim) then
    Path := Folder + PathDelim
  else
    Path := Folder;

  // --- First pass: find matching files ---
  if FindFirst(Path + SearchPattern, faAnyFile and not faDirectory, SR) = 0 then
  begin
    repeat
      if (SR.Attr and faDirectory) = 0 then
      begin
        Inc(MatchCount);
        Writeln(
          Path + SR.Name,
          '  [', FormatFileSize(SR.Size), ']',
          '  ', FormatDateTime('yyyy-mm-dd hh:nn:ss', FileDateToDateTime(SR.Time))
        );
      end;
    until FindNext(SR) <> 0;
    FindClose(SR);
  end;

  // --- Second pass: recurse into sub-directories ---
  if FindFirst(Path + '*', faDirectory, SR) = 0 then
  begin
    repeat
      if ((SR.Attr and faDirectory) <> 0) and
         (SR.Name <> '.') and (SR.Name <> '..') then
      begin
        try
          SearchDirectory(Path + SR.Name);
        except
          // Skip directories we cannot access (permission denied, etc.)
        end;
      end;
    until FindNext(SR) <> 0;
    FindClose(SR);
  end;
end;

{ Main program
  ------------
  Reads arguments, validates input, then kicks off the recursive search. }
begin
  // Require at least a search pattern
  if ParamCount < 1 then
  begin
    Writeln('FindFile - recursive file search utility');
    Writeln;
    Writeln('Usage:');
    Writeln('  FindFile <pattern> [start-folder]');
    Writeln;
    Writeln('Examples:');
    Writeln('  FindFile *.pas');
    Writeln('  FindFile report*.txt C:\Users\Jose\Documents');
    Writeln('  FindFile config.ini C:\');
    Halt(1);
  end;

  SearchPattern := ParamStr(1);

  // Default start folder is the current directory
  if ParamCount >= 2 then
    StartFolder := ParamStr(2)
  else
    StartFolder := GetCurrentDir;

  // Verify the start folder actually exists
  if not DirectoryExists(StartFolder) then
  begin
    Writeln('Error: folder not found: ', StartFolder);
    Halt(1);
  end;

  MatchCount := 0;

  Writeln('Searching for "', SearchPattern, '" in ', StartFolder);
  Writeln(StringOfChar('-', 60));

  SearchDirectory(StartFolder);

  Writeln(StringOfChar('-', 60));
  if MatchCount = 0 then
    Writeln('No files found.')
  else if MatchCount = 1 then
    Writeln('1 file found.')
  else
    Writeln(MatchCount, ' files found.');
end.
