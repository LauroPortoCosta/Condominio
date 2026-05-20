program condominiogv;

uses
  System.StartUpCopy,
  FMX.Forms,
  dm in 'dm.pas' {DM1: TDataModule},
  condominio_reserva in 'condominio_reserva.pas' {condominio_reserv},
  condominio_menu in 'condominio_menu.pas' {menu},
  condominio_lista in 'condominio_lista.pas' {lista_usuario},
  condominio_abertura in 'condominio_abertura.pas' {condominio1},
  condominio_senha in 'C:\AULA\Ambiente_teste\P_cuidadora\condominio_senha.pas' {senha},
  condominio_comuni in 'condominio_comuni.pas' {condominio_comunicado},
  condominio_start in 'condominio_start.pas' {Form5};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TDM1, DM1);
  Application.CreateForm(Tcondominio1, condominio1);
  Application.Run;
end.
