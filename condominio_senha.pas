unit condominio_senha;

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
  Data.Bind.Grid, Data.Bind.DBScope, FMX.Grid, FMX.VirtualKeyboard,FMX.Platform;

// quando eu coloquei no celular deu problema em linques do tipo u..... / apaguei esteste e o DW... do formulario
//  Data.Bind.Components, Data.Bind.ObjectScope, uDWAbout, uRESTDWServerEvents,
//  uDWJSONObject,   System.Json.Types,   System.Json.Readers,   System.Json.Writers,
//  System.Json, uDWAbout, uRESTDWServerEvents   ;



type
  Tsenha = class(TForm)
    StyleBook1: TStyleBook;
    Image4: TImage;
    FloatAnimation2: TFloatAnimation;
    FloatAnimation3: TFloatAnimation;
    TabControl1: TTabControl;
    TabItem1: TTabItem;
    TabItem2: TTabItem;
    TabItem3: TTabItem;
    Layout1: TLayout;
    Layout5: TLayout;
    Layout6: TLayout;
    Lay_caixa1: TLayout;
    Layout8: TLayout;
    Rectangle3: TRectangle;
    Image8: TImage;
    Edit1: TEdit;
    Layout9: TLayout;
    Rectangle4: TRectangle;
    Image9: TImage;
    Edit2: TEdit;
    Rectangle5: TRectangle;
    Label4: TLabel;
    Layout10: TLayout;
    Label5: TLabel;
    Label6: TLabel;
    FloatAnimation4: TFloatAnimation;
    Lay_caixa3: TLayout;
    Layout16: TLayout;
    Rectangle9: TRectangle;
    Image12: TImage;
    Edit5: TEdit;
    Layout17: TLayout;
    Rectangle10: TRectangle;
    Image13: TImage;
    Edit6: TEdit;
    Layout18: TLayout;
    FloatAnimation6: TFloatAnimation;
    ActionList1: TActionList;
    ChangeTabAction1: TChangeTabAction;
    ChangeTabAction2: TChangeTabAction;
    ChangeTabAction3: TChangeTabAction;
    Image14: TImage;
    Image15: TImage;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit7: TEdit;
    Lay2_segundo: TLayout;
    Lay3_terceiro: TLayout;
    Lay4_quartp: TLayout;
    Lay1_primeiro: TLayout;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Button1: TButton;
    Image10: TImage;
    Lay_caixa: TLayout;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Rectangle1: TRectangle;
    Label7: TLabel;
    Label8: TLabel;
    Image5: TImage;
    Label9: TLabel;
    Label10: TLabel;
    Lay2_seg_par: TLayout;
    Image6: TImage;
    senha_repete: TEdit;
    Lay3_ter_par: TLayout;
    Edit9: TEdit;
    Image7: TImage;
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter;
    FDMemTable1: TFDMemTable;
    FDMemTable1aptx: TWideStringField;
    FDMemTable1email: TWideStringField;
    FDMemTable1id: TWideStringField;
    FDMemTable1nivel: TWideStringField;
    FDMemTable1nomex: TWideStringField;
    FDMemTable1senha: TWideStringField;
    FDMemTable1sequencia: TWideStringField;
    FDMemTable1statusx: TWideStringField;
    procedure rect_botaoMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);
    procedure rect_botaoMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Single);
    procedure rect_botaoClick(Sender: TObject);
    procedure Label5Click(Sender: TObject);
    procedure Label6Click(Sender: TObject);
    procedure Image14Click(Sender: TObject);
    procedure roda;
    procedure Button1Click(Sender: TObject);
    procedure Edit1Click(Sender: TObject);
    procedure Edit2Click(Sender: TObject);
    procedure Edit5Click(Sender: TObject);
    procedure Edit6Click(Sender: TObject);
    procedure Image5Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure senha_repeteExit(Sender: TObject);
  private
    procedure grava(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);
    { Private declarations }
  public
    { Public declarations }
    email    : string;           // o que foi digitado
    senha    : string;          // o que foi digitado
    controle : integer ;       // finalidade é controlar em que registro estou
    w        : integer;    // um controle para erro de digitacao
    var
    transportea : string; // SENHA
    transporteb : string; // APT
    transportec : string; // NIVEL
  end;

var
  senha: Tsenha;

implementation

{$R *.fmx}

uses condominio_abertura, dm, condominio_menu;

//________________________________________________________________________________________________________________________________________________________________________//
//____SALVA SENHA INICIAL ________________________________________________________________________________________________________________________________________________//
/////// c o n f i r m a ///////////
procedure Tsenha.Button1Click(Sender: TObject);
var
controleS: string;
cc       : string;  // email

begin  // SALVA - POST //
  email := edit3.Text ;           // o que foi digitado
  senha := edit4.Text ;          // o que foi digitado
  roda;
  controleS:=IntToStr(Controle);

           if Edit4.Text= senha_repete.Text then
              begin
                  if w<>0 then
                   begin
                    RESTClient1.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_usuario/cod_usuario/' +controleS+ '.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                    RESTRequest1.Method := TRESTRequestMethod.rmPATCH;
                    RESTRequest1.Params.Clear;                                                       // limpa o RESTRequest1
                    RESTRequest1.Params.AddItem;                                                     // adiciona item
                    RESTRequest1.Params.Items[0].name  := 'param'; // item = param
                    //01 usuario :    aptx statusx email nivel nomex senha sequencia  unidade
                    cc:= '{"aptx":"'+Edit9.Text+'","email":"'+Edit3.text+'","nivel":"morador","nomex":"'+Edit7.Text+'","senha":"'+Edit4.Text+'","sequencia":"'+controleS+'","statusx":"s"}';   // cc é uma string composta de um Json feito na mao
                    RESTRequest1.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                    RESTRequest1.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                    RESTRequest1.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                    RESTRequest1.Execute;                                                            // execute
                  end;
                showmessage('senha cadastrada com sucesso');

               Edit1.Text:=' ';
               Edit2.Text:=' ';
               Edit3.Text:=' ';
               Edit4.Text:=' ';
               Edit9.Text:=' ';
               Edit7.Text:=' ';

               ChangeTabAction1.Execute;

            end

end;


procedure Tsenha.Image14Click(Sender: TObject);
begin
ChangeTabAction1.Execute;  // va para a primeira janela
end;

procedure Tsenha.Image5Click(Sender: TObject);
begin
close;
end;

procedure Tsenha.Label5Click(Sender: TObject);
begin
ChangeTabAction2.Execute; // abre as umas das 3 telas
end;

procedure Tsenha.Label6Click(Sender: TObject);
begin
ChangeTabAction3.Execute; // abre as umas das 3 telas
end;


procedure Tsenha.Edit1Click(Sender: TObject);
begin
Image8.Opacity:=1;
Image9.Opacity:=0.5;
end;

procedure Tsenha.Edit2Click(Sender: TObject);
begin
Image8.Opacity:=0.5;
Image9.Opacity:=1;
end;

procedure Tsenha.Edit5Click(Sender: TObject);
begin
Image13.Opacity:=0.5;
Image12.Opacity:=1;
end;

procedure Tsenha.Edit6Click(Sender: TObject);
begin
Image13.Opacity:=1;
Image12.Opacity:=0.5;
end;

procedure Tsenha.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  // destroi meu formulario na memoria
 // Action := TCloseAction.caFree;
//  senha  := nil;

end;

procedure Tsenha.grava(Sender: TObject);
var
controleS: string;
cc:string;  // email-1

begin  // SALVA - POT //
  email := edit3.Text ;           // o que foi digitado
  senha := edit4.Text ;          // o que foi digitado
  roda;
  controle:=controle+1;
  controleS:=IntToStr(Controle);
  if w<>0 then
          begin
          RESTClient1.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_usuario/cod_usuario/' +controleS+ '.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
          RESTRequest1.Method := TRESTRequestMethod.rmPATCH;
          RESTRequest1.Params.Clear;                                                       // limpa o RESTRequest1
          RESTRequest1.Params.AddItem;                                                     // adiciona item
          RESTRequest1.Params.Items[0].name  := 'param'; // item = param
          cc:= '{"email":"'+Edit3.text+'","nivel":"morador","nomex":"'+Edit7.Text+'","senha":"'+Edit4.Text+'","sequencia":"'+controleS+'","statusx":"s"}';   // cc é uma string composta de um Json feito na mao
          RESTRequest1.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
          RESTRequest1.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
          RESTRequest1.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
          RESTRequest1.Execute;  // execute
          showmessage('cadastro realizado ');
  end;
   if w=0 then showmessage('senha ja cadastrada'); // w é uma variável de ontrole    w = 0 ( o registro já existe )
      w:=0;  // registro cadastrado, então passa a ser w = 0 ( cadastrei )
end;


//________________________________________________________________________________________________________________________________________________________________________//
//____BOTAO DA SENHA ____ACESSO NORMAL _________________________________________________________________________________________________________________BOTAO DA SENHA____//

procedure Tsenha.rect_botaoClick(Sender: TObject);
var
  email    : string ;   // entrada do email pelo sistema edt_email.text
  senha    : string ;   // entrada da senha pelo sistema edt_senha.text
  X        : string ;   // recebe valor da tabela do email
  Y        : string ;   // receb  valor da tabela da senh
  t        : string ;   // vai armazenar o apt
  z        : integer;   // so para contar nuero de registro
  p        : string;    // statusx
  begin
   z:=0;
   w:=1;
     Image4.Visible:=true;      //  acionamento da animação
     // FloatAnimation1.Start; // aumenta a opacidade do lay_out do formulario // fazendo ele sumir
     FloatAnimation2.Start;   // aumenta a opacidade do lay_out do formulario // fazendo ele sumir
     FloatAnimation3.Start;  // aumenta a opacidade do lay_out do formulario // fazendo ele sumir


       RESTRequest1.Execute;          // executa a URL pelo REST

   if edit1.Text <> '' then   // como o botao é comum para as telas de senha mas os edit? sao diferente, faço esse if para corrigir a situaçao
        begin
        email := edit1.Text;
        senha := edit2.Text ;
        end;
   if edit5.Text <> '' then
        begin
        email := edit5.Text ;
        senha := edit6.Text ;
        end;


    begin
                         while not FDMemTable1.Eof do    // faça enquanto nao for o fim do arquivo
                          begin
                             x:=FDMemTable1email.Value; // receba a cada passagem o novo valor par x ( email )
                             y:=FDMemTable1senha.Value; // receba a cada passagem o novo valor para y ( senha )
                             t:=FDMemTable1aptx.Value;
                             p:=FDMemTable1statusx.Value;
                             z:=z+1;                    // acrescente um contador
                            if y = '' then y:='erro';

                            if  (y=senha) and (x=email) and (p='s') then  // se meu y for igual a senha  faça
                           begin

                             w:=0; // ao passar aqui o w fica zero e o controle infica que a senha foi validada


                             transportea:= senha;
                             transporteb:= FDMemTable1aptx.Value;
                             transportec:= FDMemTable1nivel.Value;

                             ///////////////// VOU PARA OUTRA TELA ////////////////////////

                             if   not Assigned(menu) then      // pergunta se o programa ja existe, se nao cria
                                      Application.CreateForm(Tmenu, menu); // cria o formulario
                                      Application.MainForm := menu;  // informa que o programa MENU se tornou o principal
                                      menu.Show;           // abre o novo formulario MENU
                           end;

                             //    showmessage('valor de x=> '+ x + ' y=> ' + y + ' email=> ' + email + ' senha=> '+senha );

                             FDMemTable1.Next;

                         end;
    end;

    if p <> 's' then  showmessage('sem autorização');
    if w <> 0   then  showmessage('senha incorreta');


    end;



procedure Tsenha.rect_botaoMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin
//     rect_botao.Opacity:=0.3; // este foi eu quem fiz
       Trectangle(Sender).Opacity:=0.3;
//     mudar o opacidade do retangulo  // da a impressao que o botao foi clicado
end;

procedure Tsenha.rect_botaoMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Single);
begin

  //  mudar o opacidade do retangulo  // da a impressao que o botao foi clicado
  Trectangle(Sender).Opacity:=1;
  //  rect_botao.Opacity:=1; // este foi eu quem fiz

end;


//--------------------------------------
//         R O D A
//--------------------------------------
procedure Tsenha.roda;
var
  x        : string ; // email    // recebe valor da tabela do email
  Y        : string ; // senha    // receb  valor da tabela da senh
  z        : integer; // sequencia  // so para contar nuero de registro

  begin
    w       := 1;
    controle:=0;  //=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=--=-=-=-= CONTROLE
    RESTRequest1.Execute;              // executa a URL
    x:=FDMemTable1email.Value;        // leva para a variavel x (email) o valor que esta na tabela FDMemTable1
    y:=FDMemTable1senha.Value;       // leva para a variavel y ( senha ) o valor que esta na tabela  FDMemTable1
    while not FDMemTable1.Eof do    // faça enquanto nao for o fim do arquivo
    begin                            // faça
        x:=FDMemTable1email.Value;    // receba a cada passagem o novo valor par x ( email )
        y:=FDMemTable1senha.Value;     // receba a cada passagem o novo valor para y ( senha )
             if y='' then y:='erro';     // vai colocar no registro em branco uma espressao de erro / evitando passar com senha valida
             if  (y=senha) and (x=email) then  // se meu y for igual a senha  faça
              begin
                 showMessage( 'email e senha já existem ');
                 w:=0; // ao passar aqui o w fica zero e o controle indica que a senha foi validada
                 close;
             end;
             FDMemTable1.Next;
             controle:=controle+1;
    end;
   end;

   procedure Tsenha.senha_repeteExit(Sender: TObject);
begin
    if senha_repete.Text <> Edit4.Text  then  showmessage('Senha não confere');
    Edit4.SetFocus;
end;


//_____________________________________________________________________________________________________________________________________________________________________________//
//___BOTAO BAKC________________________________________________________________________________________________________________________________________________BOTAO BAKC______//

procedure Tsenha.FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
Shift: TShiftState);
// esta é a parte onde o comando ANDROID será interpretado
// esta funçao ativara o botao BACK do android
{$IFDEF ANDROID}
var
    FService : IFMXVirtualKeyboardService;
{$ENDIF}
begin
{$IFDEF ANDROID}
   if (Key = vkHardwareBack) then
      begin
       TPlatformServices.Current.SupportsPlatformService(IFMXVirtualKeyboardService,IInterface(FService));
               if (FService <> nil) and
                   (TVirtualKeyboardState.Visible in FService.VirtualKeyBoardState) then
                begin
                // botao back pressionado e teclado  visivel
                // apenas fecha o teclado
              end
               else
               begin
               // botao back pressionado e tecla nao visivel
               // if TabControl.ActiveTab = TabConta Then
               // carrega_tela1.Execute : faz a tela criada do tabContro aparecer
               // TabControl : controle de tabelas, cria vario formulario
               // Tabitem1 está relacionado com carrega_tela1 no EditingFmLoginActionList
               // ActiveTab : comando do delphi ativar tabela
            if TabControl1.ActiveTab =   TabItem1 then
            begin
                Key := 0;
                ChangeTabAction1.Execute;   // executo no menu e vou para o relatório
            end

            else if TabControl1.ActiveTab = TabItem2 then   // executo no relatorio e vou para o menu
            begin
                Key := 0;
                ChangeTabAction1.Execute;
            end

            else if  TabControl1.ActiveTab = TabItem3   then
                 key :=0;
                 ChangeTabAction1.Execute;
         end;
      end;
{$ENDIF}
end;







end.


// passei por dificuldades, ao tentar colocar os campos dentro da tabela
// era somente na URL colocar o registro inicial (1) neste caso o sistema
// pegaria o primeiro registro com seus campos ... ai foi facil
// carregei na tabela os campos e o problema solucionado
// https://laurolivro-606860-default-rtdb.firebaseio.com/tab_usuario/cod_usuario.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg
// na URL foi modificado para retirar o digito do registro, ficando assim .../cod_usuario ( sem abarra e sem o numero 1 => /1 )

