program _1600_ZTTS_Kokoro_Studio;
{ _1600_ZTTS_Kokoro_Studio - zTTS-Kokoro Studio (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSStudio.Form;

var
  ZTTSStudioForm: TZTTSStudioForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Kokoro Storybook - Story Voice Desk';
  Application.CreateForm(TZTTSStudioForm, ZTTSStudioForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.