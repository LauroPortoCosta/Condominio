unit condominio_menu;

interface

uses
 System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
 FMX.Types, FMX.Controls,  FMX.Forms,  FMX.Graphics,  FMX.Dialogs,  FMX.Controls.Presentation,
 FMX.Edit,  FMX.Objects,  FMX.Layouts,  FMX.StdCtrls,  FMX.Ani,   FMX.ScrollBox,
 FMX.Memo,  FMX.TabControl,  FMX.Grid,  FMX.ListView.Types,  FMX.ListView.Appearances,
 FMX.ListView.Adapters.Base,  FMX.ListView,  FMX.VirtualKeyboard,  FMX.Platform, System.Actions,
 FMX.ActnList,  Fmx.Bind.Editors,  REST.Types,  FireDAC.Stan.Intf,  FireDAC.Stan.Option,
 FireDAC.Stan.Param,  FireDAC.Stan.Error,  FireDAC.DatS,  FireDAC.Phys.Intf,  FireDAC.DApt.Intf,
 REST.Client,  REST.Authenticator.Basic,  Data.DB,  FireDAC.Comp.DataSet,  FireDAC.Comp.Client,
 REST.Response.Adapter,  Data.Bind.Components,  Data.Bind.ObjectScope,  System.Json.Types,
 System.Json.Readers,  System.Json.Writers,  System.Json,
 System.Rtti,   FMX.Grid.Style,  Data.Bind.EngExt,  Fmx.Bind.DBEngExt,  Fmx.Bind.Grid,
 System.Bindings.Outputs,  Data.Bind.Grid,   Data.Bind.DBScope, FMX.DialogService;


    {$IFDEF ANDROID}
//  FMX.VirtualKeyboard, FMX.Platform;
  {$ENDIF}

  // System.Actions,  FMX.ActnList,


type
  Tmenu = class(TForm)
    Layout1: TLayout;
    Layout2: TLayout;
    Lay_caixa_botoes: TLayout;
    Lay_esquerdo: TLayout;
    Lay_direito: TLayout;
    Lay_centro: TLayout;
    Layout7: TLayout;
    Layout8: TLayout;
    Layout9: TLayout;
    Layout10: TLayout;
    Layout11: TLayout;
    Layout12: TLayout;
    Layout13: TLayout;
    Layout14: TLayout;
    Layout15: TLayout;
    Image1: TImage;
    Image2: TImage;
    Image3: TImage;
    Image4: TImage;
    Image5: TImage;
    Image6: TImage;
    Image7: TImage;
    Image8: TImage;
    Image9: TImage;
    Rectangle1: TRectangle;
    Rectangle2: TRectangle;
    Image10: TImage;
    Animation_menu_branco: TFloatAnimation;
    Lay_lateral: TLayout;
    Rec_lateral: TRectangle;
    Rec_lateral_menu: TRectangle;
    Animation_lateral: TFloatAnimation;
    Rectangle3: TRectangle;
    Layout3: TLayout;
    Layout4: TLayout;
    Layout5: TLayout;
    Layout6: TLayout;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Animation_esconde_lateral: TFloatAnimation;
    Lay_construcao: TLayout;
    Rect_construcao: TRectangle;
    Layout_cabecalho: TLayout;
    Layout_rodape: TLayout;
    Layout_miolo: TLayout;
    List_construcao: TListView;
    Rectangle8: TRectangle;
    Image14: TImage;
    Label9: TLabel;
    Rectangle9: TRectangle;
    TabControl1: TTabControl;
    TabItem_menu: TTabItem;
    TabItem_relatorio: TTabItem;
    ActionList1: TActionList;
    chama_menu: TChangeTabAction;
    chama_relatorio: TChangeTabAction;
    Label3: TLabel;
    Label11: TLabel;
    Rectangle10: TRectangle;
    Image11: TImage;
    Label2: TLabel;
    Image12: TImage;
    Label12: TLabel;
    Image13: TImage;
    Image15: TImage;
    Image16: TImage;
    Image17: TImage;
    Image18: TImage;
    Label1: TLabel;
    Layout16: TLayout;
    Label4: TLabel;
    Image19: TImage;
    Layout17: TLayout;
    Label13: TLabel;
    Image20: TImage;
    Image21: TImage;
    Rectangle4: TRectangle;
    Rectangle5: TRectangle;
    Rectangle6: TRectangle;
    Rectangle7: TRectangle;
    Rectangle11: TRectangle;
    Rectangle12: TRectangle;
    Layout18: TLayout;
    Image25: TImage;
    Label14: TLabel;
    Rectangle13: TRectangle;
    Image26: TImage;
    Label15: TLabel;
    Label10: TLabel;
    Image22: TImage;
    Lay_lateral_d: TLayout;
    Rect_lat_d_fundo: TRectangle;
    Rec_lat_d_menu: TRectangle;
    FloatAnimation2: TFloatAnimation;
    FloatAnimation1: TFloatAnimation;
    Image23: TImage;
    Label16: TLabel;
    Image24: TImage;
    Label17: TLabel;
    Image27: TImage;
    Label18: TLabel;
    Image28: TImage;
    Label19: TLabel;
    Image29: TImage;
    Label20: TLabel;
    Image30: TImage;
    Label21: TLabel;
    Image31: TImage;
    Label22: TLabel;
    Image32: TImage;
    Label23: TLabel;
    Rectangle14: TRectangle;
    Image33: TImage;
    Label24: TLabel;
    Image34: TImage;
    Label25: TLabel;
    Image35: TImage;
    Label26: TLabel;
    Label27: TLabel;
    Rectangle15: TRectangle;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    procedure Image2Click(Sender: TObject);
    procedure Image3Click(Sender: TObject);
    procedure Image4Click(Sender: TObject);
    procedure Image5Click(Sender: TObject);
    procedure Image6Click(Sender: TObject);
    procedure Image7Click(Sender: TObject);
    procedure Image8Click(Sender: TObject);
    procedure Image9Click(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure Image10Click(Sender: TObject);
    procedure Rec_lateralClick(Sender: TObject);
    procedure Rec_lateral_menuClick(Sender: TObject);
    procedure Rectangle3Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Image14Click(Sender: TObject);
    procedure Label11Click(Sender: TObject);
    procedure List_construcaoDblClick(Sender: TObject);
    procedure List_construcaoItemClickEx(const Sender: TObject;
      ItemIndex: Integer; const LocalClickPos: TPointF;
      const ItemObject: TListItemDrawable);
    procedure Rectangle4Click(Sender: TObject);
    procedure Rectangle6Click(Sender: TObject);
    procedure Rectangle5Click(Sender: TObject);
    procedure Rectangle7Click(Sender: TObject);
    procedure Rectangle11Click(Sender: TObject);
    procedure Rectangle12Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
      Shift: TShiftState);
    procedure List_construcaoItemClick(const Sender: TObject;
      const AItem: TListViewItem);
    procedure Rectangle13Click(Sender: TObject);
    procedure Image26Click(Sender: TObject);
    procedure Image22Click(Sender: TObject);
    procedure Rec_lat_d_menuClick(Sender: TObject);
    procedure Rect_lat_d_fundoClick(Sender: TObject);
    procedure Lay_lateral_dClick(Sender: TObject);
    procedure Label16Click(Sender: TObject);
    procedure Label17Click(Sender: TObject);
    procedure Label18Click(Sender: TObject);
    procedure Label19Click(Sender: TObject);
    procedure Label20Click(Sender: TObject);
    procedure Label21Click(Sender: TObject);
    procedure Label22Click(Sender: TObject);
    procedure Label23Click(Sender: TObject);
    procedure Image34Click(Sender: TObject);
    procedure Image35Click(Sender: TObject);
    procedure Label25Click(Sender: TObject);
    procedure Rectangle15Click(Sender: TObject);
  private
    procedure muda;
    procedure Abre;
    procedure Fecha;
    procedure addcategoria(var1, var2, var3, var4, var5, var6, var7: string);
    procedure chama_digitacao;
    procedure mostra_diplay;
    procedure apaga_deleta;
    procedure vai_para_tela_relatorio;
    procedure Fecha2;
    procedure Abre2;
    procedure url_atual;
    { Private declarations }
  public

    { Public declarations }
     var escuro, claro : integer;
                 xvar1 : String;
                 xvar2 : String;
                 xvar3 : String;   // controla as variaveis do relatorio
                 xvar4 : String;
                 xvar5 : String;
                 xvar6 : String;
                 xvar7 : String;
                 xstatusx: String; // Controla o icone na tela verde ou vermelho para mensagens autorizadas ou nao STATUSX = S ou N
                 qual_arquivo:string;   // controla qual arquivo esta sendo usado // variável tambem usado no formulario condominio_reserva
                 valor_tag:string;
  end;

var
  menu: Tmenu;

implementation

{$R *.fmx}

uses condominio_lista, condominio_reserva, dm, condominio_senha, condominio_comuni,
  condominio_start;



  procedure Tmenu.Image10Click(Sender: TObject);
begin
   if senha.transportec='sindico' then                // senha de sindico
      begin
       if Image10.Tag=0 then
       abre     // fecha a cortina do menu lateral
       else
       fecha;  // abre a cortina do menu lateral

       end;
end;


procedure Tmenu.Image14Click(Sender: TObject);
begin
chama_menu.Execute;
end;


procedure Tmenu.Image22Click(Sender: TObject);
begin
   if senha.transportec='sindico' then                // senha de sindico
      begin
       if Image22.Tag=0 then
       abre2     // fecha a cortina do menu lateral
       else
       fecha2;  // abre a cortina do menu lateral
       end;

end;

procedure Tmenu.Image26Click(Sender: TObject);
begin
close;
end;

//_____________________________________________________________________________________________________________________________________________________________________________//
//___LE TABELA - MANDA PARA O LIST VIEW________________________________________________________________________________________________________________________________________//

//    Retira registros do banco de dados e manda para a list view atravez do ADDCATEGORIA
//    muda ...................... = > muda a cor do botao opacidade
//    mostra_dispay ............. = > xvar2 := 'Codigo.:  ' ; carrega a variável que ficará no relatorio
//    chama_relatiorio.executa... = > ativado pelo ActionList1 o chama_relatório faz parta de TABcontrol

// 2 ENCOMENDAS
procedure Tmenu.Image5Click(Sender: TObject); // E N C O M E N D A S  - 2 -
begin
claro:=5;
muda;                                                                             // muda o icone no display
qual_arquivo:='encomenda';
vai_para_tela_relatorio;
 end;



// 3 COMUNICADO
procedure Tmenu.Image7Click(Sender: TObject); // C O M U N I C A D O  - 3 -
begin
claro:=7; //--------------------------------------------------------------------------------------------------------------------------------------------------------------------
muda;
   if senha.transportec='sindico' then
       begin
           label9.Text:='comunicado';
           qual_arquivo:='comunicado';
           mostra_diplay;                                                                   // mostra o display de infromacoes
           url_atual;
           DM1.RESTRequest3.Execute;
           while Not DM1.FDMemTable3.Eof  do
           begin
             if DM1.FDMemTable3statusx.value <> '' then
             begin
                xstatusx:=    DM1.FDMemTable3statusx.Value; // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n
                addcategoria(
                DM1.FDMemTable3.FieldByName('id').AsString,
                DM1.FDMemTable3.FieldByName('aptx').AsString,
                DM1.FDMemTable3.FieldByName('datax').AsString,
                DM1.FDMemTable3.FieldByName('comunicado').AsString,
                DM1.FDMemTable3.FieldByName('contexto').AsString,
                DM1.FDMemTable3.FieldByName('operador').AsString,
                DM1.FDMemTable3.FieldByName('statusx').AsString  );
             end;
            DM1.FDMemTable3.Next;
           end ;
       chama_relatorio.Execute;  // comando deste formulario que chama uma aba lateral
       end
       else
       showmessage('sem acesso');

end;


















// 4 RESERVA
procedure Tmenu.Image1Click(Sender: TObject); // R E S E R V A        - 4 -
begin
List_construcao.Items.Clear;
claro:=1;
muda;
qual_arquivo:='reserva';
vai_para_tela_relatorio;
end;
// 5 FALE COMIGO
procedure Tmenu.Image6Click(Sender: TObject); // F A L E  C O M I G O - 5 - // no mural
begin
claro:=6;
muda;
label9.Text:='falecomigo';
qual_arquivo:='falecomigo';
vai_para_tela_relatorio;
end;
// 6 BOLETOS
procedure Tmenu.Image34Click(Sender: TObject);
begin
////////////////////// suporte

end;

procedure Tmenu.Image35Click(Sender: TObject);
begin
  //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// SUPORTE BOTAO
   with Rectangle15 do
        Rectangle15.Visible:=true;
        Rectangle15.Tag:=1;
end;

procedure Tmenu.Image3Click(Sender: TObject); // B O L E T O S        - 6 -
begin
claro:=3;
muda;
label9.Text:='boleto';
qual_arquivo:='boleto';
vai_para_tela_relatorio;
end;
// 7 ELEVADOR
procedure Tmenu.Image2Click(Sender: TObject); // E L E V A D O R      - 7 -
begin
claro:=2;
muda;
qual_arquivo:='elevador';
vai_para_tela_relatorio;
end;
// 8 ASSEMBLEIA
procedure Tmenu.Image4Click(Sender: TObject); // A S S E M B L E I A  - 8 -
begin
claro:=4;
muda;
label9.Text:='Assembleia';
qual_arquivo:='assembleia';
vai_para_tela_relatorio;
end;

procedure Tmenu.Rec_lateralClick(Sender: TObject);                               // caixa vazia dentro do formulario lateral
begin
fecha;  // é um retangulo que ocupa a tela inteira ( transparente ) quando clicado fecha o menu lateral
end;


procedure Tmenu.Image8Click(Sender: TObject);  // moradores relatorio proprio  _________________________________________________________________________ MORADORES
begin
claro:=8;
muda;

  if senha.transportec='sindico' then
    begin
    if  Assigned(menu) then
        Application.CreateForm(Tlista_usuario, lista_usuario);
        Application.MainForm := lista_usuario;
        lista_usuario.Show;
    end
    else
    showmessage('sem acesso');


end;


procedure Tmenu.Image9Click(Sender: TObject);                                   // fale comigo entrada de dados // relatório proprio
begin
claro:=9;
muda;
    if   not Assigned(condominio_comunicado) then
           Application.CreateForm(Tcondominio_comunicado, condominio_comunicado);
           Application.MainForm := condominio_comunicado;
           condominio_comunicado.Show;                                          // formulario de digitação de recados
end;


procedure Tmenu.Label11Click(Sender: TObject);
begin
Label11.Text:='teste';                                                          // armazena o numero do apartamento que aparece na tela
end;


procedure Tmenu.Label16Click(Sender: TObject);
begin
claro:=4;
muda;
label9.Text:='Assembleia';
mostra_diplay;                                                                   // mostra o display de infromacoes
    DM1.RESTRequest8.Execute;
    while Not DM1.FDMemTable8.Eof  do
    begin
//        if DM1.FDMemTable8statusx.value = 's' then
          if DM1.FDMemTable8statusx.value <> '' then

        begin
        xstatusx:=    DM1.FDMemTable8statusx.Value;                              // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n

        addcategoria(
                      DM1.FDMemTable8.FieldByName('id').AsString,
                      DM1.FDMemTable8.FieldByName('data').AsString,
                      DM1.FDMemTable8.FieldByName('assunto').AsString,
                      DM1.FDMemTable8.FieldByName('convidado').AsString,
                      DM1.FDMemTable8.FieldByName('descricao').AsString,
                      DM1.FDMemTable8.FieldByName('unidade').AsString ,
                      DM1.FDMemTable8.FieldByName('statusx').AsString );
        end;
      DM1.FDMemTable8.Next;
    end ;
      chama_relatorio.Execute;
////////////////////////// assembleia


end;

procedure Tmenu.Label17Click(Sender: TObject);
begin
claro:=5;
muda;                                                                             // muda o icone no display
mostra_diplay;                                                                   // mostra o display de infromacoes   xvar1 := 'Ordem.....: ';
label9.Text:='encomendas';
       Lay_construcao.Visible:=true;                                             // este lay out é que esta o formulario da listview (ele fica escondido )
       DM1.RESTRequest2.Execute;                                                 // executo no modulo DM o request das encomendas
       while Not DM1.FDMemTable2.Eof  do                                         // criado pelo REQUEST busco na tabela os dados do inicio ao fim
           begin
//           if DM1.FDMemTable2statusx.value = 's' then                          // elimino registros em branco
             if DM1.FDMemTable2statusx.value <> '' then                          // elimino registros em branco

              begin
                   xstatusx:=    DM1.FDMemTable2statusx.Value; // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n

                   addcategoria(
                                 DM1.FDMemTable2.FieldByName('id').AsString ,
                                 DM1.FDMemTable2.FieldByName('aptx').AsString,   // vou coloar este registro APTX que está na tabela dentro de um list_view atraves do addcategoria
                                 DM1.FDMemTable2.FieldByName('datax').AsString,
                                 DM1.FDMemTable2.FieldByName('destinatario').AsString,
                                 DM1.FDMemTable2.FieldByName('remetente').AsString,
                                 DM1.FDMemTable2.FieldByName('protocolo').AsString,
                                 DM1.FDMemTable2.FieldByName('statusx').AsString );
           end;
                      DM1.FDMemTable2.Next;                                      // faz o banco de dados procurar o proximo registro.
       end ;
     chama_relatorio.Execute;
///////////////// encomenda


end;

procedure Tmenu.Label18Click(Sender: TObject);   //boleto
begin
claro:=3;
muda;
label9.Text:='boleto';
mostra_diplay;                                                                   // mostra o display de infromacoes
    DM1.RESTRequest6.Execute;
    while Not DM1.FDMemTable6.Eof  do
    begin
//        if DM1.FDMemTable6statusx.value = 'S' then
          if DM1.FDMemTable6statusx.value <> '' then

        begin
        xstatusx:=    DM1.FDMemTable6statusx.Value;

        addcategoria( DM1.FDMemTable6.FieldByName('id').AsString,
                      DM1.FDMemTable6.FieldByName('aptx').AsString, // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n
                      DM1.FDMemTable6.FieldByName('datax').AsString,
                      DM1.FDMemTable6.FieldByName('codigo').AsString,
                      DM1.FDMemTable6.FieldByName('valor').AsString ,
                      DM1.FDMemTable6.FieldByName('unidade').AsString,
                      DM1.FDMemTable6.FieldByName('statusx').AsString );

        end;
      DM1.FDMemTable6.Next;
    end;
     chama_relatorio.Execute; // chama a aba relatorio deste formulario

end;



procedure Tmenu.Label19Click(Sender: TObject); // ELEVADOR
begin
claro:=2;
muda;
label9.Text:='elevador';
mostra_diplay;                                                                   // mostra o display de infromacoes
    DM1.RESTRequest7.Execute;
    while Not DM1.FDMemTable7.Eof  do
    begin
//          if DM1.FDMemTable7statusx.value = 's' then
          if DM1.FDMemTable7statusx.value <> '' then

        begin
        xstatusx:=    DM1.FDMemTable7statusx.Value; // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n

        addcategoria(
                      DM1.FDMemTable7.FieldByName('id').AsString,
                      DM1.FDMemTable7.FieldByName('aptx').AsString,
                      DM1.FDMemTable7.FieldByName('datax').AsString,
                      DM1.FDMemTable7.FieldByName('hora').AsString ,
                      DM1.FDMemTable7.FieldByName('ambiente').AsString,
                      DM1.FDMemTable7.FieldByName('drequisitante').AsString,
                      DM1.FDMemTable7.FieldByName('statusx').AsString );
        end;
      DM1.FDMemTable7.Next;
    end;
     chama_relatorio.Execute;
//////////////// elevador


end;

procedure Tmenu.Label20Click(Sender: TObject);
begin
claro:=6;
muda;
label9.Text:='falecomigo';
mostra_diplay;                                                                   // mostra o display de infromacoes
    DM1.RESTRequest5.Execute;
    while Not DM1.FDMemTable5.Eof  do
    begin
//        if DM1.FDMemTable5statusx.value = 's' then
          if DM1.FDMemTable5statusx.value <> '' then

        begin
        xstatusx:=    DM1.FDMemTable5statusx.Value; // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n

        addcategoria(
                      DM1.FDMemTable5.FieldByName('id').AsString,
                      DM1.FDMemTable5.FieldByName('aptx').AsString,
                      DM1.FDMemTable5.FieldByName('datax').AsString,
                      DM1.FDMemTable5.FieldByName('assuntoa').AsString,
                      DM1.FDMemTable5.FieldByName('assuntob').AsString,
                      DM1.FDMemTable5.FieldByName('assuntoc').AsString,
                      DM1.FDMemTable5.FieldByName('statusx').AsString   );
        end;
      DM1.FDMemTable5.Next;
    end ;
     chama_relatorio.Execute;


////////////////// mural



end;

procedure Tmenu.Label21Click(Sender: TObject);
begin
showmessage( 'recado' );

////////////////// recado



end;

procedure Tmenu.Label22Click(Sender: TObject); //______________________________________________________________________________________________________  RESERVA
begin
List_construcao.Items.Clear;
claro:=1;
muda;
label9.Text:='reserva';
mostra_diplay;                                                                   // mostra o display de infromacoes
    DM1.RESTRequest4.Execute;
    while Not DM1.FDMemTable4.Eof  do
    begin
//        if DM1.FDMemTable4statusx.value = 's' then
          if DM1.FDMemTable4statusx.value <> '' then

        begin
        xstatusx:=    DM1.FDMemTable4statusx.Value; // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n

        addcategoria(
                      DM1.FDMemTable4.FieldByName('id').AsString,
                      DM1.FDMemTable4.FieldByName('aptx').AsString,
                      DM1.FDMemTable4.FieldByName('hora').AsString,
                      DM1.FDMemTable4.FieldByName('datax').AsString,
                      DM1.FDMemTable4.FieldByName('ambiente').AsString,
                      DM1.FDMemTable4.FieldByName('drequisitante').AsString,  // errei ao digitar no banco de dados REQUISITANTE e digitei DREQUISITANTE
                      DM1.FDMemTable4.FieldByName('statusx').AsString  );

        end;
      DM1.FDMemTable4.Next;
    end ;
     chama_relatorio.Execute;
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// boleto
end;

procedure Tmenu.Label23Click(Sender: TObject);
begin
Lay_lateral_dClick(Sender);
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// morador
end;

procedure Tmenu.Label25Click(Sender: TObject);
begin
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// suporte
end;

procedure Tmenu.Lay_lateral_dClick(Sender: TObject);
begin
   if senha.transportec='sindico' then                // senha de sindico
      begin
       if Image22.Tag=0 then
       abre2     // fecha a cortina do menu lateral
       else
       fecha2;  // abre a cortina do menu lateral
       end;
end;


procedure Tmenu.List_construcaoDblClick(Sender: TObject);                       // DUPLO CLIQUE => vamos usar na listiview para apagar registro
begin
//showmessage('ola um duplo clique ');
end;

//_____________________________________________________________________________________________________________________________________________________________________________//
//_____________________________________________________________________________________________________________________________________________________O_N__C_L_I_C_K__________//

procedure Tmenu.List_construcaoItemClick(const Sender: TObject;
  const AItem: TListViewItem);
  begin
    valor_tag := Aitem.TagString; // valor da tag string
  end;


//_____________________________________________________________________________________________________________________________________________________________________________//
//___________________________________________________________________________________________________________________________________________________________M_ U_ D_ A________//

procedure Tmenu.muda; // está procedure é para destacar os botoes
begin
    Image1.Opacity:=0.3;
    Image2.Opacity:=0.3;
    Image3.Opacity:=0.3;
    Image4.Opacity:=0.3;
    Image5.Opacity:=0.3;
    Image6.Opacity:=0.3;
    Image7.Opacity:=0.3;
    Image8.Opacity:=0.3;
    Image9.Opacity:=0.3;

    if claro=1 then Image1.Opacity:=1
    else if claro=2 then Image2.Opacity:=1
    else if claro=3 then Image3.Opacity:=1
    else if claro=4 then Image4.Opacity:=1
    else if claro=5 then Image5.Opacity:=1
    else if claro=6 then Image6.Opacity:=1
    else if claro=7 then Image7.Opacity:=1
    else if claro=8 then Image8.Opacity:=1
    else  if claro=9 then Image9.Opacity:=1;
end;

//_____________________________________________________________________________________________________________________________________________________________________________//
//___CHAMA DIGITACAO _____________________________________________________________________________________________________________________________OPÇÕES DA CORTINA ___________//
//
//  identifica que arquivo vou abrir ao  chamar o formulario de digitacao   ( condominio_reserva )
procedure Tmenu.Rectangle11Click(Sender: TObject);                               // elevador  // LAY OUT lateral
begin
     qual_arquivo:='elevador';
     chama_digitacao;
end;
procedure Tmenu.Rectangle12Click(Sender: TObject);                               // boleto  // LAY OUT lateral
begin
     qual_arquivo:='boleto';
     chama_digitacao;
end;
procedure Tmenu.Rectangle13Click(Sender: TObject);                              // falecomigo // LAY OUT lateral
begin
     qual_arquivo:='falecomigo';
     chama_digitacao;
end;
procedure Tmenu.Rectangle15Click(Sender: TObject);
begin
      begin
       if Rectangle15.Tag = 0 then
          begin
          Rectangle15.Visible:=true;
          showmessage('');
          Rectangle15.Tag:=1;
          end
          else
          Rectangle15.Visible:=false;
          Rectangle15.Tag:=0;
       end;
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////// SUPORTE BOTAO
end;

procedure Tmenu.Rectangle4Click(Sender: TObject);                               // reserva // LAY OUT lateral
begin
     qual_arquivo:='reserva';
     chama_digitacao;
end;
procedure Tmenu.Rectangle5Click(Sender: TObject);                               // encomenda  // LAY OUT lateral
begin
     qual_arquivo:='encomenda';
     chama_digitacao;                                                           //  procedure para facilitar a chamada do formulario
end;
procedure Tmenu.Rectangle6Click(Sender: TObject);                               // usuario  // LAY OUT lateral
begin
     qual_arquivo:='usuario';
     chama_digitacao;
end;
procedure Tmenu.Rectangle7Click(Sender: TObject);                               // assembleia  // LAY OUT lateral
begin
     qual_arquivo:='assembleia';
     chama_digitacao;
end;

procedure Tmenu.Rect_lat_d_fundoClick(Sender: TObject);
begin
fecha2;
end;

procedure Tmenu.Rec_lateral_menuClick(Sender: TObject);
begin
fecha;  // fecha cortina
end;

procedure Tmenu.Rec_lat_d_menuClick(Sender: TObject);
begin
   if senha.transportec='sindico' then                // senha de sindico
      begin
       if Image22.Tag=0 then
       abre2     // fecha a cortina do menu lateral
       else
       fecha2;  // abre a cortina do menu lateral
       end;
end;

//_____________________________________________________________________________________________________________________________________________________________________________//
//_____________________________________________________________________________________________________________________________________________ABRE E FECHA  CORTINA___________//
//
procedure Tmenu.Rectangle3Click(Sender: TObject);
begin
fecha; // fecha cortina
end;


procedure Tmenu.Abre;  // A B R E   cortina  ___________________________________________________________________________________________________________________ ABRE CORTINA
begin
    Layout1.Visible:=false;
    Layout2.Visible:=false;
    Lay_lateral.Visible:=true;                                                   // dentro do Object Inspector tenho minha Tag, que armazeno o numero 1 para fechado e 0 para aberto
    Animation_menu_branco.Inverse:=False;                                        // O Inverse nasce False , isso significa que  ele vai de 0 a 90 graus
    Animation_menu_branco.Start;                                                 // o start vai fazer o botao girar de 0 a 90 graus com Duration 0,5 conforme Object Inspector
    Image10.Tag:=1;
    Animation_lateral.Inverse:=false;
    Animation_lateral.Start;
end;


procedure Tmenu.Fecha;   // F E C H A  cortina  _________________________________________________________________________________________________________________FECHA CORTINA
begin
    Layout1.Visible:=true;
    Layout2.Visible:=true;
    Animation_menu_branco.Inverse:=true;                                         // AQUI INVERTE A ESCALA =>  isso significa que  ele vai de 90 a 0 graus
    Animation_menu_branco.Start;
    Image10.Tag:=0;
    Animation_lateral.Inverse:=true;
    Animation_lateral.Start;
    Animation_esconde_lateral.Start;
//    Lay_lateral.Visible:=false;                                                  // dentro do Object Inspector tenho minha Tag, que armazeno o numero 1 para fechado e 0 para aberto
    chama_menu.Execute;                                                          // CHAMA MENU  o action list facilitou este comando //
end;

procedure Tmenu.Abre2;  // A B R E 2  cortina  ___________________________________________________________________________________________________________________ ABRE CORTINA
begin
    Lay_lateral_d.Visible:=true;

    FloatAnimation1.Inverse:=false;
    FloatAnimation2.Inverse:=false;
    FloatAnimation1.Start;
    FloatAnimation2.Start;
    Image22.Tag:=1;
end;

procedure Tmenu.Fecha2;   // F E C H A 2 cortina  _________________________________________________________________________________________________________________FECHA CORTINA
begin
    Lay_lateral_d.Visible:=true;
    Image22.Tag:=0;
    FloatAnimation1.Inverse:=true;
    FloatAnimation2.Inverse:=true;
    FloatAnimation1.Start;
    FloatAnimation2.Start;
end;

procedure Tmenu.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := TcloseAction.caFree;
     menu:=nil;
   //  I M P O R T A N T E = quando coloquei as dus expressoes, meu formulario
   // de condominio_reserva que é minha digitacao parou de funcionar
   // ele destruiu minha variavel QUAL_ARQUIVO
end;

procedure Tmenu.FormCreate(Sender: TObject);
begin
    label11.Text:= senha.transporteb;                                           // carrega na label11  o valor que esta no formulario SENHA na variavel transporteB que e o APT
    chama_menu.Execute;                                                         // CHAMA MENU  o action list facilitou este comando //
end;


//_____________________________________________________________________________________________________________________________________________________________________________//
//___BOTAO BAKC_____________________________________________________________________________________________________________________________________________________BOTAO BAKC_//

procedure Tmenu.FormKeyUp(Sender: TObject; var Key: Word; var KeyChar: Char;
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
            if TabControl1.ActiveTab = Tabitem_menu then
            begin
                Key := 0;
                chama_menu.Execute;   // executo no menu e vou para o relatório

            end
            else if TabControl1.ActiveTab = Tabitem_relatorio then   // executo no relatorio e vou para o menu
            begin
                Key := 0;
                chama_menu.Execute;

            end;
         end;
      end;
{$ENDIF}
end;


procedure Tmenu.FormShow(Sender: TObject);
begin
          /// livre
end;

//_____________________________________________________________________________________________________________________________________________________________________________//
//___ADDCATEGORIA_____________________________________________________________________________________________________________________________________________ADD CATEGORIA___//
//
//   carrega registro na list view     LIST_CONSTRUCAO
procedure Tmenu.addcategoria(var1, var2, var3, var4, var5, var6, var7: string ); // procedure que jogará dentro da list view os dados recolhidos dentro da tab
 begin
    with List_construcao.items.Add do
   begin
           TagString:=var1; // armazena a id para ser usada no cancelamento
           TlistItemText(objects.FindDrawable('Text1')).Text := (xvar1 + var1) ;  // FindDrawable( ?? ) => encontre algo dentro da minha lista do tipo ??
           TlistItemText(objects.FindDrawable('Text2')).Text := (xvar2 + var2) ;  // .Text              => o objeto é do tipo texto
           TlistItemText(objects.FindDrawable('Text3')).Text := (xvar3 + var3) ;  // :=                 => coloque dentro do objeto localizado o valor a frente do (:= )
           TlistItemText(objects.FindDrawable('Text4')).Text := (xvar4 + var4) ;  // xvar4              => uma variavel publica para expressar o que é o campo ( nome, endereço ... etc )
           TlistItemText(objects.FindDrawable('Text5')).Text := (xvar5 + var5) ;  // var5               =>  vou receber este valor ( DM1.FDMemTable2.FieldByName('remetente').AsString, )
           TlistItemText(objects.FindDrawable('Text6')).Text := (xvar6 + var6) ;  // o valor recebido esta em uma tabela carregada da nuvem atravez de um URL
           TlistItemText(objects.FindDrawable('Text9')).Text := (xvar7 + var7) ;
           TListItemImage(Objects.FindDrawable('Image7')).Bitmap := Image21.Bitmap ;

   end;
 end;


//_____________________________________________________________________________________________________________________________________________________________________________//
//_____________________________________________________________________________________________________________________________________________________CHAMA DIGITACAO_________//
procedure Tmenu.chama_digitacao; // chama o formulario de digitaçao e passa a variavel qual_arquivo
begin
      if  Not Assigned(condominio_reserv) then
              Application.CreateForm(Tcondominio_reserv, condominio_reserv);
              Application.MainForm := condominio_reserv;
              condominio_reserv.Show;
end;


//_____________________________________________________________________________________________________________________________________________________________________________//
//___MOSTRA DISPLAY PARA O ADDCATEGORIA________________________________________________________________________________________________________________________mostra display__//

//   TlistItemText(objects.FindDrawable('Text3')).Text := (xvar3 + var3) ;  => coloque dentro do objeto localizado o valor a frente do (:= )
//
procedure Tmenu.mostra_diplay; // monta o display na tela
begin

if label9.Text='encomendas'  then begin
List_construcao.Items.Clear;
xvar1 := 'Ordem.....: ';
xvar2 := 'Apto......: ';
xvar3 := 'Data......: ';
xvar4 := 'Destino...: ';
xvar5 := 'Protocolo.: ';
xvar6 := 'Emissário.: ';
xvar7 := 'Ativo.....: ';
label9.Text:='encomendas';
qual_arquivo:=label9.Text;
end  else if label9.Text='comunicado' then begin
List_construcao.Items.Clear;
xvar1 := 'id.........: ';
xvar2 := 'Apt........: ';
xvar3 := 'Data.......: ';
xvar4 := 'Solicitar..: ';
xvar5 := 'Referente .: ';
xvar5 := 'Obs........: ';
xvar7 := 'Ativo......: ';
label9.Text:='comunicado';
qual_arquivo:=label9.Text;
end  else if label9.Text='reserva'    then begin
xvar1 := 'id.......: ';
xvar2 := 'Apt......: ';
xvar3 := 'Data.....: ';
xvar4 := 'Hora.....: ';
xvar5 := 'Ambiente.: ';
xvar6 := 'requisão.: ';
xvar7 := 'Ativo....: ';
label9.Text:='reserva';
qual_arquivo:=label9.Text;
end  else if label9.Text='falecomigo' then begin
List_construcao.Items.Clear;
xvar1 := 'id.: ';
xvar2 := 'Apt: ';
xvar3 := 'Data.: ';
xvar4 := 'Assunto: ';
xvar5 := 'linha 1: ';
xvar6 := 'linha 2: ';
xvar7 := 'Ativo.: ';
label9.Text:='falecomigo';
qual_arquivo:=label9.Text;
end  else if label9.Text='Assembleia' then begin
List_construcao.Items.Clear;
xvar1 := 'id........: ';
xvar2 := 'data......: ';
xvar3 := 'assunto...: ';
xvar4 := 'convidados: ';
xvar5 := 'referente.: ';
xvar6 := 'unidade...: ';
xvar7 := 'ativo.....: ';
label9.Text:='Assembleia';
qual_arquivo:=label9.Text;
end  else if label9.Text='elevador'   then begin
List_construcao.Items.Clear;
xvar1 := 'id.......: ';
xvar2 := 'apt......: ';
xvar3 := 'data.....: ';
xvar4 := 'hora.....: ';
xvar5 := 'descricao: ';
xvar6 := 'requição.: ';
xvar7 := 'ativo....: ';
label9.Text:='elevador';
qual_arquivo:=label9.Text;
end  else if label9.Text='boleto'     then begin
List_construcao.Items.Clear;
xvar1 := 'id.....: ';
xvar2 := 'Apt....: ';
xvar3 := 'Data...: ';
xvar4 := 'Codigo.: ';
xvar5 := 'Valor..: ';
xvar6 := 'Unidade: ';
xvar7 := 'Ativo..: ';
label9.Text:='boleto';
qual_arquivo:=label9.Text;
end;
end;

//_____________________________________________________________________________________________________________________________________________________________________________//
//___O_N___I_T_E_M___C_L_I_C_K___E_X_______________________________________________________________________________________________________________________________ON CLIK EX__//

//   IMAGEMS NO FORMULARIO ( LATA DE LIXO E LIGA/DESLIGA  OnItemClickEx  IMAGEMS NO FORMULARIO

procedure Tmenu.List_construcaoItemClickEx(const Sender: TObject;
          ItemIndex: Integer; const LocalClickPos: TPointF;
          const ItemObject: TListItemDrawable);
var
y   : TListItemObjectClass;
cc  : string;
x   :string;
begin
   if ItemObject.Name = 'Image7' then
   begin
    TDialogService.MessageDialog('Confirma exclusão do lançamento?',   // FMX.DialogService   =>  TDialogService.MessageDialog('Confirma exclusão do lançamento?',
                     TMsgDlgType.mtConfirmation,
                     [TMsgDlgBtn.mbYes, TMsgDlgBtn.mbNo],
                     TMsgDlgBtn.mbNo,
                     0,
     procedure(const AResult: TModalResult)
     var
     erro: string;
     begin
        if AResult = mrYes then                              // label19.text = encomenda, assenbleia ... ela carrega quando a tela carrega e valor_tab é o valor que a tag esta no memento da consulta
        begin
            try
            apaga_deleta;   // apaga registro

            finally
            end;
        end;
     end);
   end;
end;


//_____________________________________________________________________________________________________________________________________________________________________________//
//__APAGA REGISTRO IMAGEM LIXEIRA_______________________________________________________________________________________________________________________________DELETA_________//

procedure Tmenu.apaga_deleta; //__________________________________________________________________________________________________________________________________ APAGA REGISTRO
var
cc:string;
begin
                      //01 usuario //
                     if qual_arquivo = 'usuario'    then //01 usuario : *aptx email *nivel *nomex *senha *sequencia *statusx *unidade
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient1.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest1.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest1.Execute;
                     end;
                     end
                     //02 encomenda //
                     else if qual_arquivo = 'encomenda'  then   //02 encomenda : aptx datax destinatario protocolo remetente statusx
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient2.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest2.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest2.Execute;
                     end;
                     end
                     //03 comunicado
                     else if qual_arquivo = 'comunicado' then  //03 comunicado : aptx comunicado contexto datx orador statusx
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient3.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest3.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest3.Execute;
                     end;
                     end
                     //04 reserva
                     else if qual_arquivo = 'reserva'    then //04 reserva : ambiente aptx datax hora requisitante statusx
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient4.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest4.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest4.Execute;
                     end;
                     end
                     //05 falecomigo
                     else if qual_arquivo = 'falecomigo' then   //05 falecomigo : aptx assuntoa assuntob assuntoc datax statusx
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient5.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest5.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest5.Execute;
                     end;
                     end
                     //06 boleto
                     else if qual_arquivo = 'boleto'     then   //06 boleto : aptx codigo datax statusx unidade valor
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient6.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest6.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest6.Execute;
                     end;
                     end
                    //07 elevador
                     else if qual_arquivo = 'elevador'   then   //07 elevador :        statusx ambiente aptx datax drequisitante hora
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient7.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest7.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest7.Execute;
                     end;
                     end
                    //08 assembleia
                     else if qual_arquivo = 'assembleia' then //08 assembleia : assunto convidado data descricao statusx unidade
                     begin
                     if valor_tag <> '' then
                     begin
                     DM1.RESTClient8.BaseURL:='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_'+Label9.Text+'/cod_'+Label9.Text+'/'+valor_tag+'.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
                     DM1.RESTRequest8.Method := TRESTRequestMethod.rmDELETE;
                     DM1.RESTRequest8.Execute;
                     end;
                     end;
                     showmessage('ok deletado');
end;

procedure Tmenu.vai_para_tela_relatorio;   //______________________________________________________________________________________________________ DIGITACAO DE RECADOS
begin
      if not Assigned(Form5)
         then
         Application.CreateForm(TForm5, Form5);
         Application.MainForm := Form5;
         Form5.Show;  // condominio_start                                        // formulario de digitação de recados
end;




procedure Tmenu.url_atual; // atualiza a URL para que o relatório saia com todas as informacoes
var
i:string;

begin
        i:= qual_arquivo;

        if i='assembleia' then
        begin
          DM1.RESTClient8.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_assembleia/cod_assembleia.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
          DM1.RESTRequest8.Method := TRESTRequestMethod.rmGET;
          DM1.RESTRequest8.Execute;
        end
        else
        if i='elevador'   then
        begin
          DM1.RESTClient7.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_elevador/cod_elevador.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
          DM1.RESTRequest7.Method := TRESTRequestMethod.rmGET;
          DM1.RESTRequest7.Execute;
        end
        else
        if i='boleto'     then
        begin
          DM1.RESTClient6.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_boleto/cod_boleto.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
          DM1.RESTRequest6.Method := TRESTRequestMethod.rmGET;
          DM1.RESTRequest6.Execute;
        end
        else
        if i='falecomigo' then
        begin
          DM1.RESTClient5.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_falecomigo/cod_falecomigo.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
          DM1.RESTRequest5.Method := TRESTRequestMethod.rmGET;
          DM1.RESTRequest5.Execute;
        end
        else
        if i='reserva'    then
        begin
         DM1.RESTClient4.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_reserva/cod_reserva.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
         DM1.RESTRequest4.Method := TRESTRequestMethod.rmGET;
         DM1.RESTRequest4.Execute;
        end
        else
        if i= 'encomenda' then
        begin
          DM1.RESTClient2.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_encomenda/cod_encomenda.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
          DM1.RESTRequest2.Method := TRESTRequestMethod.rmGET;
          DM1.RESTRequest2.Execute;
        end
        else
        if i= 'comunicado' then
        begin
          DM1.RESTClient3.BaseURL :='https://laurolivro-606860-default-rtdb.firebaseio.com/tab_comunicado/cod_comunicado.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg';
          DM1.RESTRequest3.Method := TRESTRequestMethod.rmGET;
          DM1.RESTRequest3.Execute;

end;
end;





end.

// No layout lateral está com o visible false // assim o menu irá funcionar
