program _1641_ZTTS_Kokoro_PhrasePad;
{ _1641_ZTTS_Kokoro_PhrasePad - zTTS-Kokoro PhrasePad (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSPhrasePad.Form;

var
  ZTTSPhrasePadForm: TZTTSPhrasePadForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Kokoro Storybook - Phrase Palette';
  Application.CreateForm(TZTTSPhrasePadForm, ZTTSPhrasePadForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.