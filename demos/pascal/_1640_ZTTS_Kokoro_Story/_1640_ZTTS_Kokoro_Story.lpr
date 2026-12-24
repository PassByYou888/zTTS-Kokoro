program _1640_ZTTS_Kokoro_Story;
{ _1640_ZTTS_Kokoro_Story - zTTS-Kokoro Story (Lazarus + FPC + LCL).
  UI is defined in the paired .lfm design file; this program only boots it.
  Command line: --auto  --endpoint=ipc:tts  --shot=<png path> }
{$mode objfpc}{$H+}
{$CODEPAGE UTF8}

uses
  {$IFDEF UNIX}
  cthreads,
  {$ENDIF}
  SysUtils, Interfaces, Forms, ZTTSStory.Form;

var
  ZTTSStoryForm: TZTTSStoryForm;
begin
  RequireDerivedFormResource := True;
  Application.Scaled := True;
  Application.Initialize;
  Application.Title := 'Kokoro Storybook - Storyboard Sequencer';
  Application.CreateForm(TZTTSStoryForm, ZTTSStoryForm);
  Application.Run;
  ExitCode := GDemoExitCode;
end.