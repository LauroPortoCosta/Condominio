unit condominio_comuni;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.Edit, FMX.Objects, FMX.Layouts, FMX.StdCtrls,
  FMX.Ani, REST.Types, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, REST.Client, REST.Authenticator.Basic, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter,
  Data.Bind.Components, Data.Bind.ObjectScope,
  System.Json.Types,   System.Json.Readers,   System.Json.Writers,
  System.Json, FMX.ScrollBox, FMX.Memo, FMX.TabControl, System.Actions,
  FMX.ActnList, System.Rtti, FMX.Grid.Style, Data.Bind.EngExt,
  Fmx.Bind.DBEngExt, Fmx.Bind.Grid, System.Bindings.Outputs, Fmx.Bind.Editors,
  Data.Bind.Grid, Data.Bind.DBScope, FMX.Grid, FMX.ListView.Types,
  FMX.ListView.Appearances, FMX.ListView.Adapters.Base, FMX.ListView;

type
  Tcondominio_comunicado = class(TForm)
    Layout_cabecalho: TLayout;
    Layout_caixa_central: TLayout;
    Layout_rodape: TLayout;
    Rectangle1: TRectangle;
    Rectangle2: TRectangle;
    Image14: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Image11: TImage;
    Layout7: TLayout;
    Layout8: TLayout;
    Layout9: TLayout;
    Layout10: TLayout;
    Layout11: TLayout;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Label3: TLabel;
    RoundRect1: TRoundRect;
    Label5: TLabel;
    RoundRect2: TRoundRect;
    RoundRect3: TRoundRect;
    RoundRect4: TRoundRect;
    RoundRect5: TRoundRect;
    RoundRect6: TRoundRect;
    Rectangle3: TRectangle;
    Layout1: TLayout;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    FloatAnimation1: TFloatAnimation;
    Image1: TImage;
    Label4: TLabel;
    procedure Image14Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure RoundRect1Click(Sender: TObject);
    procedure Label5Click(Sender: TObject);
    procedure Image1Click(Sender: TObject);
  private
    procedure roda;
    { Private declarations }
  public
    { Public declarations }
    var z1: string; //vai guardar o numero de ocorrencias tem
  end;

var
  condominio_comunicado: Tcondominio_comunicado;

implementation

{$R *.fmx}
//______________________________________________________________________________________ C O M U N I C A D O _____TABELA3____________

uses dm, condominio_menu, condominio_senha;

//----------------------------------------
//////////// ON CRIATE ///////////////////
//---------------------------------------
procedure Tcondominio_comunicado.FormCreate(Sender: TObject);
begin

label3.Text:=senha.transporteb;
    edit1.Text:=senha.transporteb;
    edit4.Text:= DateToStr(Date);
    edit2.Text := '';  // comunicado
    edit3.Text := ''; // contexto
    edit5.Text := ''; // operador





//roda;
//  transportea : string; // SENHA
//  transporteb : string; // APT
//  transportec : string; // NIVEL
//  03 comunicado : aptx comunicado contexto datx orador statusx

end;

procedure Tcondominio_comunicado.Image14Click(Sender: TObject);
begin
    if Not Assigned(menu) then
           Application.CreateForm(Tmenu, menu);
           Application.MainForm := menu;
           menu.Show;
           condominio_comunicado.Close;
end;

procedure Tcondominio_comunicado.Image1Click(Sender: TObject);
begin


    if Not Assigned(menu) then
           Application.CreateForm(Tmenu, menu);
           Application.MainForm := menu;
           menu.Show;
           condominio_comunicado.Close;
end;

procedure Tcondominio_comunicado.Label5Click(Sender: TObject);
begin
RoundRect1Click(Sender); // so para chamar a tela
end;


//----------------
// vamos gravar
//----------------
procedure Tcondominio_comunicado.RoundRect1Click(Sender: TObject);
var
cc:string;
xx:string;

begin  // SALVA - POT //
FloatAnimation1.Start;
roda;  // faz o sistema rodar o numero de registro ..


DM1.RESTClient3.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_comunicado/cod_comunicado/'+z1+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
DM1.RESTRequest3.Method := TRESTRequestMethod.rmPATCH;
DM1.RESTRequest3.Params.Clear;                                                       // limpa o RESTRequest1
DM1.RESTRequest3.Params.AddItem;                                                     // adiciona item
DM1.RESTRequest3.Params.Items[0].name  := 'param';                                   // item = param
cc:= '{"aptx":"'+edit1.Text+'","comunicado":"'+edit2.Text+'","contexto":"'+edit3.Text+'","datax":"'+edit4.Text+'","operador":"'+edit5.Text+'","statusx":"s","id":"'+z1+'"}';                     // cc é uma string composta de um Json feito na mao
DM1.RESTRequest3.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
DM1.RESTRequest3.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
DM1.RESTRequest3.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
DM1.RESTRequest3.Execute;
//03 comunicado : aptx comunicado contexto datx orador statusx
showmessage('menssagem enviada');
    edit2.Text := '';  // comunicado
    edit3.Text := ''; // contexto
    edit5.Text := ''; // operador

    if Not Assigned(menu) then
           Application.CreateForm(Tmenu, menu);
           Application.MainForm := menu;
           menu.Show;
           condominio_comunicado.Close;
FloatAnimation1.Inverse:=true;

end;





//////////////////////////
///     R O D A
///////////////////////////
procedure Tcondominio_comunicado.roda;
var
z: integer;  // esta é a variavel para controlar o registros ... ficou publica a variavel   z1
begin
z:=0;

              DM1.RESTRequest3.Execute;
    while not DM1.FDMemTable3.Eof do    // faça enquanto nao for o fim do arquivo
    begin
        DM1.FDMemTable3statusx.Tag := z;
        z:=z+1;                    // acrescente um contador
        z1:=IntToStr(z);
        DM1.FDMemTable3.Next;
//        showmessage(' o valor de z1 é  => '+z1);

     end;

    if StrToInt(z1) < z then z1:=IntToStr(z+1);

end;



end.

