unit condominio_reserva;

interface

// ESTA SENDO USADO PARA DAR ENTRADA NAS JANELAS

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


  // para trabalhar com json, foi inserido varios system.json ...


type
  Tcondominio_reserv = class(TForm)
    Layout_cabecalho: TLayout;
    Layout_caixa: TLayout;
    Layout_rodape: TLayout;
    Rectangle1: TRectangle;
    Image14: TImage;
    Label1: TLabel;
    Label4: TLabel;
    Rectangle2: TRectangle;
    Image11: TImage;
    Label2: TLabel;
    Layout4: TLayout;
    RoundRect1: TRoundRect;
    Label5: TLabel;
    Layout9: TLayout;
    RoundRect4: TRoundRect;
    Label8: TLabel;
    Edit3: TEdit;
    Layout11: TLayout;
    RoundRect6: TRoundRect;
    Edit5: TEdit;
    Layout8: TLayout;
    RoundRect3: TRoundRect;
    Edit2: TEdit;
    Layout7: TLayout;
    RoundRect2: TRoundRect;
    Edit1: TEdit;
    Layout10: TLayout;
    RoundRect5: TRoundRect;
    Edit4: TEdit;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label6: TLabel;
    procedure Image14Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure RoundRect1Click(Sender: TObject);
    procedure Label5Click(Sender: TObject);
    procedure Label6Click(Sender: TObject);
    procedure RoundRect3Click(Sender: TObject);
  private
    procedure addcategoria(ambiente, aptx, datax, hora, requisitante,
      statusX: string);
    procedure mecanismo;
    procedure roda;
    procedure fim;
    { Private declarations }
  public
    { Public declarations }
    var
    numerador :integer; // conta quantos registros tem no arquivo
  end;

var
  condominio_reserv: Tcondominio_reserv;

implementation

{$R *.fmx}

uses dm, condominio_menu, condominio_senha;


// procedure que jogará dentro da list view os dados recolhidos dantro da tab
procedure Tcondominio_reserv.addcategoria(ambiente, aptx, datax, hora, requisitante, statusX: string );
begin

end;

// limpa todas os EDIT e LABEL - o formulário é encerrado LIMPO
procedure Tcondominio_reserv.FormClose(Sender: TObject;  //_________________________________________________________________________________ ON CLOSE -- FECHADO O FORMULARIO
  var Action: TCloseAction);
begin



//     Action := TcloseAction.caFree;
//     condominio_reserv:=nil;



end;

procedure Tcondominio_reserv.FormCreate(Sender: TObject);                       // ON CREATE NA FORMACAO DO FORMULARIO
begin



//     label4.Text:= senha.transporteb;
//     Label6.Text:= menu.qual_arquivo;



end;

procedure Tcondominio_reserv.FormShow(Sender: TObject);                          // On Show   TODA VEZ QUE O FORMULARIO FORM MOSTRADO
begin
        mecanismo;                                                               // este porcedure faz com que a tela fique TEMÁTICA, de acordo com quem chama
        label4.Text:= senha.transporteb;                                         // pertence ao cabecalho  // apt  puxado do formulario SENHA.FORM variavel transporteb
        Label6.Text:= menu.qual_arquivo;                                         // pertence ao cabecalho // em que arquivo vou solicitar
end;


procedure Tcondominio_reserv.Image14Click(Sender: TObject);
begin
       fim; // finaliza o formulario e vai para o menu
 end;


procedure Tcondominio_reserv.Label5Click(Sender: TObject);
begin
 RoundRect1Click(Sender);   // botao de confirma
end;

procedure Tcondominio_reserv.Label6Click(Sender: TObject);
begin

end;

//________________________________________________________CRIA_UM_JSON________//
//
//    Retira registros do banco de dados na nuve
//    O comando rmPATCH  altera e inclui registros
//    roda = >  gera um número sequencial de registros
//    fim  = >  fecha o formulario e vai para o MENU

procedure Tcondominio_reserv.RoundRect1Click(Sender: TObject);   //_________________________________________________________ BOTAO CONFIRMA - FORMULARIO DE ENTRADA
var
xnumerador : string;
cc         : string;
xx         : string;
begin

                     //01 usuario //
                     if menu.qual_arquivo = 'usuario'    then //01 usuario : *aptx email *nivel *nomex *senha *sequencia *statusx *unidade
                     begin

                     roda;                                                                                // gera o número sequencial para gerar um novo registro
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient1.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_usuario/cod_usuario/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest1.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest1.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest1.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest1.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"nivel":"'+Edit2.text+'","email":"'+Edit3.Text+'","unidade":"'+edit5.Text+'","nomex":"'+edit4.Text+'","aptx":"'+edit1.Text+'","senha":"inicial","sequencia":"'+xnumerador+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest1.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest1.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest1.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest1.Execute;                                                            // execute
                     fim; // fecha o formulario e vai para a tela de MENU
                     end
                     //02 encomenda //
                     else if menu.qual_arquivo = 'encomenda'  then   //02 encomenda : aptx datax destinatario protocolo remetente statusx
                     begin
                     roda;
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient2.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_encomenda/cod_encomenda/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest2.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest2.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest2.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest2.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"destinatario":"'+Edit2.text+'","protocolo":"'+Edit3.Text+'","remetente":"'+Edit5.Text+'","datax":"'+Edit4.Text+'","aptx":"'+Edit1.Text+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest2.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest2.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest2.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest2.Execute;                                                            // execute
                     fim;
                     end
                     //03 comunicado
                     else if menu.qual_arquivo = 'comunicado' then  //03 comunicado : aptx comunicado contexto datx orador statusx
                     begin
                     roda;
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient3.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_comunicado/cod_comunicado/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest3.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest3.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest3.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest3.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"comunicado":"'+Edit2.text+'","contexto":"'+Edit3.Text+'","orador":"'+Edit5.Text+'","datax":"'+Edit4.Text+'","aptx":"'+Edit1.Text+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest3.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest3.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest3.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest3.Execute;                                                            // execute
                     fim;
                     end
                     //04 reserva
                     else if menu.qual_arquivo = 'reserva'    then //04 reserva : ambiente aptx datax hora requisitante statusx
                     begin
                     roda;
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient4.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_reserva/cod_reserva/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest4.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest4.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest4.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest4.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"ambiente":"'+Edit2.text+'","datax":"'+Edit3.Text+'","hora":"'+Edit5.Text+'","drequisitante":"'+Edit4.Text+'","aptx":"'+Edit1.Text+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest4.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest4.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest4.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest4.Execute;                                                            // execute
                     fim;
                     end
                     //05 falecomigo


                     else if menu.qual_arquivo = 'falecomigo' then   //05 falecomigo : aptx assuntoa assuntob assuntoc datax statusx
                     begin
                     roda;
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient5.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_falecomigo/cod_falecomigo/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest5.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest5.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest5.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest5.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"assuntoa":"'+Edit2.text+'","assuntob":"'+Edit3.Text+'","assuntoc":"'+Edit5.Text+'","datax":"'+Edit4.Text+'","aptx":"'+Edit1.Text+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest5.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest5.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest5.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest5.Execute;                                                            // execute
                     fim;
                     end
                     //06 boleto
                     else if menu.qual_arquivo = 'boleto'     then   //06 boleto : aptx codigo datax statusx unidade valor
                     begin
                     roda;
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient6.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_boleto/cod_boleto/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest6.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest6.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest6.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest6.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"codigo":"'+Edit2.text+'","datax":"'+Edit3.Text+'","unidade":"'+Edit5.Text+'","valor":"'+Edit4.Text+'","aptx":"'+Edit1.Text+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest6.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest6.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest6.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest6.Execute;                                                            // execute
                     DM1.RESTRequest6.Destroy;  /////////////  EM ESTUDO //////////////////////////////////////////===============================>
                     ///
                     fim;
                     end
                    //07 elevador
                     else if menu.qual_arquivo = 'elevador'   then   //07 elevador :        statusx ambiente aptx datax drequisitante hora
                     begin
                     roda;
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient7.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_elevador/cod_elevador/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest7.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest7.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest7.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest7.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"ambiente":"'+Edit2.text+'","datax":"'+Edit3.Text+'","hora":"'+Edit5.Text+'","drequisitante":"'+Edit4.Text+'","aptx":"'+Edit1.Text+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest7.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest7.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest7.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest7.Execute;                                                            // execute
                     fim;
                     end
                    //08 assembleia
                     else if menu.qual_arquivo = 'assembleia' then //08 assembleia : assunto convidado data descricao statusx unidade
                     begin
                     roda;
                     xnumerador:=IntToStr(numerador);
                     DM1.RESTClient8.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_assembleia/cod_assembleia/'+xnumerador+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest8.Method := TRESTRequestMethod.rmPATCH;
                     DM1.RESTRequest8.Params.Clear;                                                       // limpa o RESTRequest1
                     DM1.RESTRequest8.Params.AddItem;                                                     // adiciona item
                     DM1.RESTRequest8.Params.Items[0].name  := 'param';                                   // item = param
                     cc:= '{"assunto":"'+Edit2.text+'","convidado":"'+Edit3.Text+'","data":"'+Edit5.Text+'","descricao":"'+Edit4.Text+'","unidade":"'+Edit1.Text+'","statusx":"s","id":"'+xnumerador+'"}' ;
                     DM1.RESTRequest8.Params.Items[0].value :=cc;                                         // colocado dentro do RESTRequest1 o conteudo de cc
                     DM1.RESTRequest8.Params.Items[0].ContentType := ctAPPLICATION_JSON;                  // ct application
                     DM1.RESTRequest8.Params.Items[0].Kind := TRESTRequestParameterKind.pkGETorPOST;      // recebe um pk GET ou POST ( se não existir atualize )
                     DM1.RESTRequest8.Execute;                                                            // execute
                     fim;
                     end;
                     ShowMessage('enviado');
end;

procedure Tcondominio_reserv.RoundRect3Click(Sender: TObject);
begin

end;

//________N_O____F_O_M_U_L_A_R_I_O____E_N_T_R_A_D_A______________//
//
//   label 11.Text:='XX'; // 4 retangulo - edit 4 - layout 10
//   label 12.Text:='XX'; // 3 retangulo - edit 5 - layout 11
//   label 13.Text:='XX'; // 5 retangulo - edit 1 - layout 7
//   label 14.Text:='XX'; // 1 retangulo - edit 2 - layout 8
//   label 15.Text:='XX'; // 2 retangulo - edit 3 - layout 9
//
//    1 retangulo - label 14 - edit 2   layout 8
//    2 retangulo - label 15 - edit 3   layout 9
//    3 retangulo - label 12 - edit 5   layout 11
//    4 retangulo - label 11 - edit 4   layout 10
//    5 retangulo - label 13 - edit 1 - layout 7
//
//     edit 1 - 5 retangulo - label 13  layout 7
//     edit 2 - 1 retangulo - label 14  layout 8
//     edit 3 - 2 retangulo - label 15  layout 9
//     edit 4 - 4 retangulo - label 11  layout 10
//     edit 5 - 3 retangulo - label 12  layout 11
//
procedure Tcondominio_reserv.mecanismo; //________________________________________________________________________________________ M E C A N I S M O
begin

             //01 usuario :  aptx email nivel nomex senha sequencia statusx unidade
             if menu.qual_arquivo = 'usuario'    then
                begin
                  // showmessage('usuario');
                 //-----------------------//
                   label14.Text:='Nivel';           // 1 retangulo -
                   label15.Text:='Email';          // 2 retangulo -
                   label12.Text:='unidade';       // 3 retangulo -
                   label11.Text:='nome';         // 4 retangulo -

                end

        //02 encomenda : aptx datax destinatario protocolo remetente statusx
        else if menu.qual_arquivo = 'encomenda'  then
                begin
                  // showmessage('encomenda') ;
                 //-----------------------//
                   label14.Text:='destinatario';      // 1
                   label15.Text:='protocolo';        // 2
                   label12.Text:='remetente';       // 3
                   label11.Text:='data';           // 4

                end

        //03 comunicado : aptx comunicado contexto datx orador statusx // ESTÁ USADO NO FALA COMIGO
        else if menu.qual_arquivo = 'comunicado' then
                begin
                   //showmessage('comunicado  ')
                   label14.Text:='comunicado';      // 1
                   label15.Text:='contexto';       // 2
                   label12.Text:='operador';        // 3
                   label11.Text:='data';         // 4
                 end

        //04 reserva : ambiente aptx datax hora requisitante statusx
        else if menu.qual_arquivo = 'reserva'    then
                begin
                   //showmessage('reserva     ')
                   label14.Text:='ambiente';         // 1
                   label15.Text:='data';            // 2
                   label12.Text:='hora';           // 3
                   label11.Text:='requisitante';  // 4 retangulo - label 11 - edit 4 -

                end

        //05 falecomigo : aptx assuntoa assuntob assuntoc datax statusx
        else if menu.qual_arquivo = 'falecomigo' then
                begin
                   //showmessage('falecomigo     ')
                   label14.Text:='assunto';     // 1
                   label15.Text:=' ';          // 2
                   label12.Text:=' ';         // 3
                   label11.Text:='data';     // 4
                   Edit1.TextPrompt:= 'Apto p/ envio (Branco = todos)' ;
                   edit1.Opacity:=0.5;
//                 label11.Text:='Apto';    // 5
                end

        //06 boleto : aptx codigo datax statusx unidade valor
        else if menu.qual_arquivo = 'boleto'     then
                begin
                   //showmessage('boleto     ')
                   label14.Text:='Codigo';      // 1
                   label15.Text:='Data';       // 2
                   label12.Text:='Unidade ';  // 3
                   label11.Text:='Valor';    // 4
                end

        //07 elevador : statusx ambiente aptx datax drequisitante hora
        else if menu.qual_arquivo = 'elevador'   then
                begin
                   //showmessage('elevador  ')
                   label14.Text:='ambiente';         // 1
                   label15.Text:='data';            // 2
                   label12.Text:='hora ';          // 3
                   label11.Text:='requisitante';  // 4

                end

        //08 assembleia : assunto convidado data descricao statusx unidade
        else if menu.qual_arquivo = 'assembleia' then
                        begin
                   //showmessage('assembleia ')
                   label14.Text:='Assunto';       // 1
                   label15.Text:='Convidados';   // 2
                   label12.Text:='Data ';       // 3
                   label11.Text:='Descrição';  // 4
                   label13.Text:='Unidade';   // 4

                end

end;


//______________R_O_D_A ________________________//
//
//    varre o arquivo para encontrar o número de registro
//    devolve a variavel NUMERADOR  usada no botao de CONFIRMA
//
procedure Tcondominio_reserv.roda;
var
x:string;
y:integer;
                                              // funçao é gerar um numero sequencial
begin
numerador:= 0;

     if menu.qual_arquivo = 'usuario'  then
     begin
     DM1.RESTRequest1.Execute;                                                   // executa a URL
           while not DM1.FDMemTable1.Eof do                                            // faça enquanto nao for o fim do arquivo
           begin                                                                        // faça
                 DM1.FDMemTable1.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable1id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));

     end;
     end
     else







     if menu.qual_arquivo = 'encomenda'  then
     begin
     DM1.RESTRequest2.Execute;                                                   // executa a URL
     while not DM1.FDMemTable2.Eof do                                            // faça enquanto nao for o fim do arquivo
     begin                                                                        // faça
//     numerador:= numerador + 1 ;
     DM1.FDMemTable2.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable2id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));
     end;
     end







     else
     if menu.qual_arquivo = 'reserva'  then
     begin
     DM1.RESTRequest4.Execute;                                                   // executa a URL
     while not DM1.FDMemTable4.Eof do                                            // faça enquanto nao for o fim do arquivo
     begin                                                                        // faça
//     numerador:= numerador + 1 ;
     DM1.FDMemTable4.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable4id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));
     end;
     end
     else
     if menu.qual_arquivo = 'boleto'  then
     begin
     DM1.RESTRequest6.Execute;                                                   // executa a URL
     while not DM1.FDMemTable6.Eof do                                            // faça enquanto nao for o fim do arquivo
     begin                                                                        // faça
//     numerador:= numerador + 1 ;
     DM1.FDMemTable6.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable6id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));
     end;
     end
     else
    if menu.qual_arquivo = 'assembleia'  then
     begin
     DM1.RESTRequest8.Execute;                                                   // executa a URL
     while not DM1.FDMemTable8.Eof do                                            // faça enquanto nao for o fim do arquivo
     begin                                                                        // faça
//     numerador:= numerador + 1 ;
     DM1.FDMemTable8.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable8id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));
     end;
     end
     else
    if menu.qual_arquivo = 'falecomigo'  then
     begin
     DM1.RESTRequest5.Execute;                                                   // executa a URL
     while not DM1.FDMemTable5.Eof do                                            // faça enquanto nao for o fim do arquivo
     begin                                                                        // faça
//     numerador:= numerador + 1 ;
     DM1.FDMemTable5.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable5id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));
     end;
     end
     else
     if menu.qual_arquivo = 'comunicado'  then
     begin
     DM1.RESTRequest3.Execute;                                                   // executa a URL
     while not DM1.FDMemTable3.Eof do                                            // faça enquanto nao for o fim do arquivo
     begin                                                                        // faça
//     numerador:= numerador + 1 ;
     DM1.FDMemTable3.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable3id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));
     end;
     end
     else
     if menu.qual_arquivo = 'elevador'  then
     begin
     DM1.RESTRequest7.Execute;                                                   // executa a URL
     while not DM1.FDMemTable7.Eof do                                            // faça enquanto nao for o fim do arquivo
     begin                                                                        // faça
//     numerador:= numerador + 1 ;
     DM1.FDMemTable7.Next;
                 numerador:= numerador + 1 ;
                 x:=DM1.FDMemTable7id.Value ;
                 if x <> '' then  y:=StrToInt(x)+1;
                 //showmessage('passando aqui 1 ==> '+ IntToStr(numerador)+'  ' + x);
                 if y > numerador then numerador:= y;
                 //showmessage('passando aqui 2 ==> '+ IntToStr(numerador)+'  ' + IntToStr(y));
     end;
     end;
 end;


procedure Tcondominio_reserv.fim;  //__________________________________ // FINALIDADE E ENCERRAR O FORMULARIO QUANDO FOR CHAMADO FIM____________________ f i m
begin

           label14.Text:=' ';  // 1
           label15.Text:=' ';  // 2
           label12.Text:=' ';  // 3
           label11.Text:=' ';  // 4
           Label6.Text :=' ';  // contem o nome do formulario

           Edit2.Text:=' ';    // 1 retangulo - label 14 - edit 2
           Edit3.Text:=' ';    // 2 retangulo - label 15 - edit 3
           Edit5.Text:=' ';    // 3 retangulo - label 12 - edit 5
           Edit4.Text:=' ';    // 4 retangulo - label 11 - edit 4 -
           Edit1.Text:=' ';    // 5 retangulo - label 13 - edit 1 -


    if Not Assigned(menu) then
           Application.CreateForm(Tmenu, menu);
           Application.MainForm := menu;
           menu.Show;
           condominio_reserv.Close;

 end;

end.

//01 usuario :    aptx statusx email nivel nomex senha sequencia  unidade
//02 encomenda :  aptx statusx datax destinatario protocolo remetente
//03 comunicado : aptx statusx datax comunicado contexto orador // ESTÁ USADO NO FALA COMIGO
//04 reserva :    aptx statusx datax hora requisitante ambiente
//05 falecomigo : aptx statusx datax assuntoa assuntob assuntoc
//06 boleto :     aptx statusx datax codigo   unidade valor
//07 elevador :        statusx ambiente aptx datax drequisitante hora
//08 assembleia :      statusx data assunto convidado  descricao  unidade

//     DM1.RESTClient4.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_reserva/cod_reserva.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
//     DM1.RESTClient2.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_encomenda/cod_encomenda.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
//     DM1.RESTClient1.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_usuario/cod_usuario.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
//     DM1.RESTClient7.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_elevador/cod_elevador.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
//     DM1.RESTClient3.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_comunicado/cod_comunicado.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
//     DM1.RESTClient5.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_falecomigo/cod_falecomigo.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
//     DM1.RESTClient8.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_assembleia/cod_assembleia.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
//     DM1.RESTClient6.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_boleto/cod_boleto.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';

