program _1602_ZTTS_Kokoro_Batch;
{ _1602_ZTTS_Kokoro_Batch - zTTS-Kokoro Batch (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSBatch.Form;

var
  ZTTSBatchForm: TZTTSBatchForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Kokoro Storybook - Chapter Queue';
  Application.CreateForm(TZTTSBatchForm, ZTTSBatchForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.