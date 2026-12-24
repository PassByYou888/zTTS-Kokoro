program _1642_ZTTS_Kokoro_Teleprompter;
{ _1642_ZTTS_Kokoro_Teleprompter - zTTS-Kokoro Teleprompter (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSTeleprompter.Form;

var
  ZTTSTeleprompterForm: TZTTSTeleprompterForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Kokoro Storybook - Cue Prompter';
  Application.CreateForm(TZTTSTeleprompterForm, ZTTSTeleprompterForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.