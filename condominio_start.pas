unit condominio_start;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Edit, FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.VirtualKeyboard,FMX.Platform,
  REST.Types,  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, REST.Response.Adapter,
  REST.Client, Data.Bind.Components, Data.Bind.ObjectScope, System.Rtti,

  FMX.Grid.Style,  FMX.ScrollBox,
   Data.Bind.DBScope, Data.Bind.Controls,
  Fmx.Bind.Navigator, Data.Bind.EngExt, Fmx.Bind.DBEngExt, Fmx.Bind.Grid,
  System.Bindings.Outputs, Fmx.Bind.Editors, Data.Bind.Grid, FMX.Memo,
  System.Json.Types,
  System.Json.Readers,
  System.Json.Writers,
  System.Json,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,
  FMX.ListView;

   //  FMX.StdCtrls, FMX.Controls.Presentation, FMX.Grid, FMX.Edit,  FMX.Layouts,

type
  TForm5 = class(TForm)
    img_fundo: TImage;
    layout_botoes: TLayout;
    Image1: TImage;
    rect_titulo: TRectangle;
    lbl_titulo: TLabel;
    rect_valor: TRectangle;
    Label1: TLabel;
    Edit1: TEdit;
    Line1: TLine;
    Rectangle1: TRectangle;
    Circle1: TCircle;
    Image3: TImage;
    VertScrollBox1: TVertScrollBox;
    StyleBook1: TStyleBook;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure VertScrollBox1ViewportPositionChange(Sender: TObject;
      const OldViewportPosition, NewViewportPosition: TPointF;
      const ContentSizeChanged: Boolean);
    procedure FormResize(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure SelecionaItem(Sender: TObject);
    procedure SelecionaItemTap(Sender: TObject; const Point: TPointF);
    procedure ResizeObjects;
    procedure AddDestaque(cod_item, titulo, descricao, icone: string;
      vl_estimado, vl_minimo, rentabilidade: double; prazo: integer);
    procedure AddItem(cod_item, descricao, icone: string; vl_estimado,
      vl_minimo, rentabilidade: double; prazo: integer);
    procedure carrega;
    procedure url_atual;
    { Private declarations }
  public
    { Public declarations }

  var

     xcampo11: string;
     xcampo12: string;
     xcampo13: string;
     xcampo14: string;
     xcampo15: string;
     xcampo16: string;
     xcampo17: string;

     xcampo_generico1:string;  // lentra com o opaco entre 0,5 dentro do retangulo do lado esquerdo - o primeiro
     xcampo_generico2:string;  // descricao generica para aparecer na tela - segundo campo descriçao no retangulo final do campo azul
     xcampo_generico3:string;
     xcampo_generico4:string;

     LD1:string;  // descricao *** protocolo
     LE2:string;  // id
     LC2:string;  // destinatario
     LE3:string;  // apt       *** descricao
     LC3:string;  // remetente *** descricao
     LE4:string;  // apto
     LC4:string;  // remetente
     LD2:string;  // protocolo
     n:integer ;  // contagem das linhas
  end;

var
  Form5: TForm5;

implementation

{$R *.fmx}

uses dm, condominio_menu, condominio_senha;





//____________________________________________________________________________________________________________________________________________
//_____DESTAQUE________________________________________________________________________________________________________________DESTAQUE_______

procedure TForm5.AddDestaque(cod_item, titulo, descricao, icone : string; vl_estimado, vl_minimo, rentabilidade : double; prazo : integer);
var
    rect, rect_barra, rect_icone : TRectangle;
    lbl : TLabel;
begin
    // Fundo...
    rect := TRectangle.Create(VertScrollBox1);
    with rect do
    begin
        Align := TAlignLayout.Top;
        Height := 130;
        Fill.Color := $FFFFFFFF;
        Stroke.Kind := TBrushKind.None;
        Margins.Top := 210;
        Margins.Left := 10;
        Margins.Right := 10;
        XRadius := 8;
        YRadius := 8;
        TagString := cod_item;

        {$IFDEF MSWINDOWS}
        OnClick := SelecionaItem;
        {$ELSE}
        OnTap := SelecionaItemTap;
        {$ENDIF}

    end;


    // Barra inferior...
    rect_barra := TRectangle.Create(rect);
    with rect_barra do
    begin
        Align := TAlignLayout.Bottom;
        Height := 55;
        Fill.Color := $FF685FEE;
        Stroke.Kind := TBrushKind.None;
        XRadius := 8;
        YRadius := 8;
        Corners := [TCorner.BottomLeft,TCorner.BottomRight];
        rect.AddObject(rect_barra);
        HitTest := false;
    end;


     // Label destaque...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        Align := TAlignLayout.Top;
        Height := 20;
        TextSettings.FontColor := $FF685FEE;
        Text := titulo;
        font.Size := 10;
        Margins.Left := 10;
        Margins.Right := 10;
        Margins.Top := 5;
        Font.Style := [TFontStyle.fsBold];
        rect.AddObject(lbl);
    end;


    // Caixa de Icone...
    rect_icone := TRectangle.Create(rect);
    with rect_icone do
    begin
        Height := 30;
        Width := 30;
        Fill.Color := $FF685FEE;
        Stroke.Kind := TBrushKind.None;
        XRadius := 4;
        YRadius := 4;
        Position.X := 10;
        Position.Y := 32;
        HitTest := false;
        rect.AddObject(rect_icone);
    end;


    // Label do icone...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        Align := TAlignLayout.Client;
        Height := 20;
        TextSettings.FontColor := $FFFFFFFF;
        TextSettings.VertAlign := TTextAlign.Center;
        TextSettings.HorzAlign := TTextAlign.Center;
        Text := IntToStr(n) ; //--------------------------------------------------------------------------icone subistituido por n --------------------------- n
        font.Size := 9;
        Font.Style := [TFontStyle.fsBold];
        rect_icone.AddObject(lbl);
    end;


    // Descricao...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF333333;
        Text := descricao; // na procedure ele é o 3 elemento tipo..> cod_item, titolo, descricao. Entao recebe o LC2 que e campo de dados .... descriao LC2
        font.Size := 12;
        Font.Style := [TFontStyle.fsBold];
        Position.X := 50;
        Position.Y := 40;
        rect.AddObject(lbl);
    end;

// AddDestaque ('001' , xcampo13 , LC2 , LE2     , 5271.36 , 1000 ,   99, 361 );
// AddItem     ('002' , LC2      , LE2 , 4771.36 , 5221.36 ,  122 , 1800      );
// destaque      cod_item, titulo   , descricao, icone : string; vl_estimado, vl_minimo, rentabilidade : double; prazo : integer);
// item          cod_item,            descricao, icone : string; vl_estimado, vl_minimo, rentabilidade : double; prazo : integer);
     //    _______________________________________
     //   |     xxxxxxx                          |
     // 1 |  _                              LD1  |
     // 2 | |_| LE2 icone    LC2 campo      LD2  |
     //   |--------------------------------------|
     // 3 | LE3 =apto        LC3 descricao  X1   |
     // 4 | LE4 campo        LC4 campo      X2   |
     //   |______________________________________|

    // Resultado estimado...
   lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        Anchors := [TAnchorKind.akTop,TAnchorKind.akRight];
        TextSettings.FontColor := $FFCCCCCC;
        TextSettings.HorzAlign := TTextAlign.Trailing;
        Text := LD1 ; //------------------------------------------------------------------------------------DESCRICAO DE CAMPO ------------------- LD1
        font.Size := 12;
        Width := 150;
        Position.X := -160;
        Position.Y := 27;
        rect.AddObject(lbl);
    end;
    // Valor resultado estimado..
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        Anchors := [TAnchorKind.akTop,TAnchorKind.akRight];
        TextSettings.FontColor := $FF333333;
        TextSettings.HorzAlign := TTextAlign.Trailing;
        Text := LD2 ; //-----------------------------------LADO DIREITO 2 NO PRIMEIRO QUADRO-CAMPO DE DADOS _______________________________________ LD2
 //     Text := 'R$ ' + FormatFloat('#,##0.00', vl_estimado);  <==
        font.Size := 13;
        Width := 150;
        Position.X := -160;//VertScrollBox1.Width - 180;
        Position.Y := 43;
        Font.Style := [TFontStyle.fsBold];
        rect.AddObject(lbl);
    end;

    // Texto Valor minimo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FFFFFFFF;
        Text := 'Apto';  //---------------------------------------------------CAMPO DE DESCRICAO --------------------------------------- VALOR FIXO APTO
        font.Size := 9;
        Width := 150;
        Position.X := 10;
        Position.Y := 7;
        rect_barra.AddObject(lbl);
    end;


    // Valor minimo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FFFFFFFF;
        Text :=LE4; //_____________________________________________________________________________CAMPO DE DADOS debaixo de apto ___________________ LE4
     // Text := 'R$ ' + FormatFloat('#,##0.00', vl_minimo);
        font.Size := 11;
        Width := 150;
        Position.X := 10;
        Position.Y := 23;
        Font.Style := [TFontStyle.fsBold];
        rect_barra.AddObject(lbl);
    end;


    // Texto rentabilidade...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FFFFFFFF;
        Text :=LC3;  // ............. parte inferior central cinza .....................................................campo de descricao.............LC3
        font.Size := 12;
        Width := 150;
        Position.X := 90;
        Position.Y := 7;
        rect_barra.AddObject(lbl);
    end;

    // Valor rentabilidade...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FFFFFFFF;
        Text := LC4 ;// ' ';    ESTA NO QUADRO AZUL NA 4 LINHA CENTRAL - .......................................campo de dados ........................LC4
//      Text := FormatFloat('#,##0.00', rentabilidade) + '% CDI';
        font.Size := 12;
        Width := 150;
        Position.X := 90;
        Position.Y := 23;
        Font.Style := [TFontStyle.fsBold];
        rect_barra.AddObject(lbl);
    end;

    // Texto prazo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FFFFFFFF;
      //  Text :='Status'; //----------------realizei testes para ver onde está, mas nao aparece na tela --------------------------------------------- ESTA EM BRANCO
        font.Size := 9;
        Width := 150;
        Position.X := 170;
        Position.Y := 7;
        rect_barra.AddObject(lbl);
    end;

    // Valor prazo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FFFFFFFF;
        //Text := 'estou a direita do LC4 ';  // testei e funcionou, esta a direita do LC4 , mas não coloquei nada ainda ................................ X2
//        Text := prazo.ToString + ' dias';
        font.Size := 11;
        Width := 150;
        Position.X := 170;
        Position.Y := 23;
        Font.Style := [TFontStyle.fsBold];
        rect_barra.AddObject(lbl);
    end;

    VertScrollBox1.AddObject(rect);
end;




 procedure TForm5.FormClose(Sender: TObject; var Action: TCloseAction);//____________________________________________________________________________ ON CLOSE
begin
     Action := TcloseAction.caFree;
     Form5:=nil;
   //  I M P O R T A N T E = quando coloquei as dus expressoes, meu formulario
   // de condominio_reserva que é minha digitacao parou de funcionar
   // ele destruiu minha variavel QUAL_ARQUIVO
end;

procedure TForm5.FormCreate(Sender: TObject);
begin


     xcampo11:='a';
     xcampo12:='b';
     xcampo13:='c';
     xcampo14:='d';
     xcampo15:='e';
     xcampo16:='f';
     xcampo17:='g';

     xcampo_generico1:='h';  // lentra com o opaco entre 0,5 dentro do retangulo do lado esquerdo - o primeiro
     xcampo_generico2:='i';  // descricao generica para aparecer na tela - segundo campo descriçao no retangulo final do campo azul
     xcampo_generico3:='j';
     xcampo_generico4:='k';

     LD1:='l';  // descricao *** protocolo
     LE2:='m';  // id
     LC2:='n';  // destinatario
     LE3:='o';  // apt       *** descricao
     LC3:='p';  // remetente *** descricao
     LE4:='q';  // apto
     LC4:='r';  // remetente
     LD2:='s';  // protocolo

         carrega;
         ResizeObjects;
end;


//____________________________________________________________________________________________________________________________________________

procedure TForm5.FormResize(Sender: TObject); // chamaou a procedure RESIZEOBJECTS  a partir do object inspecto events OnResize
begin
ResizeObjects;
end;


procedure TForm5.Image1Click(Sender: TObject);
begin
      if  Not Assigned(menu) then
              Application.CreateForm(Tmenu, menu);
              Application.MainForm := menu;
              menu.Show;
              Form5.Close;
end;

procedure TForm5.SelecionaItem(Sender: TObject);
begin
    showmessage('Item selecionado: ' + TRectangle(Sender).TagString);
end;

procedure TForm5.SelecionaItemTap(Sender: TObject; const Point: TPointF);
begin
    showmessage('Item selecionado: ' + TRectangle(Sender).TagString);
end;

procedure TForm5.VertScrollBox1ViewportPositionChange(Sender: TObject;
  const OldViewportPosition, NewViewportPosition: TPointF;
  const ContentSizeChanged: Boolean);
begin

    if VertScrollBox1.ViewportPosition.Y < 100 then
        rect_valor.Margins.Top := 100 - VertScrollBox1.ViewportPosition.Y
    else
        rect_valor.Margins.Top := 0;


    if VertScrollBox1.ViewportPosition.Y < 50 then
        img_fundo.Position.Y := rect_valor.Margins.Top - 100
    else
        img_fundo.Position.Y := -50;


    rect_valor.Margins.Left := trunc(rect_valor.Margins.Top / 2);
    rect_valor.Margins.Right := rect_valor.Margins.Left;

    if rect_valor.Margins.Top > 10 then
        rect_valor.XRadius := 10
    else
        rect_valor.XRadius := rect_valor.Margins.Top;

    rect_valor.YRadius := rect_valor.XRadius;
    lbl_titulo.Opacity := (rect_valor.Margins.Top / 100);

end;

//____________________________________________________________________________________________________________________________________________

procedure TForm5.ResizeObjects; // ___________________________________________vai ser chamado pelo Resize ( funçao que redimenciona tela )
begin
    img_fundo.Position.X := -80;  // uma imagem de meia lua
    img_fundo.Width := VertScrollBox1.Width + 160;
    layout_botoes.Width := VertScrollBox1.Width;  // lay out que esta no cabecalho
    rect_titulo.Width := VertScrollBox1.Width;   // retangulo
end;




//____________________________________________________________________________________________________________________________________________________________________
//_____ADD ITEM________________________________________________________________________________________________________________________________________ADD ITEM ______

procedure TForm5.AddItem(cod_item, descricao, icone : string;  vl_estimado, vl_minimo, rentabilidade : double;  prazo : integer);
var
    rect, rect_barra, rect_icone : TRectangle;
    lbl : TLabel;

begin
    // Fundo...
    rect := TRectangle.Create(VertScrollBox1);
    with rect do
    begin
        Align := TAlignLayout.Top;
        Height := 110;
        Fill.Color := $FFFFFFFF;
        Stroke.Kind := TBrushKind.Solid;
        Stroke.Color := $FFd4d5d7;
        Margins.Top := 10;
        Margins.Left := 10;
        Margins.Right := 10;
        XRadius := 8;
        YRadius := 8;
        TagString := cod_item;

        {$IFDEF MSWINDOWS}
        OnClick := SelecionaItem;
        {$ELSE}
        OnTap := SelecionaItemTap;
        {$ENDIF}
    end;


    // Barra inferior...
    rect_barra := TRectangle.Create(rect);
    with rect_barra do
    begin
        Align := TAlignLayout.Bottom;
        Height := 55;
        Fill.Color := $FFf4f4f4;
        Stroke.Kind := TBrushKind.Solid;
        Stroke.Color := $FFd4d5d7;
        Sides := [TSide.Left, TSide.Bottom, TSide.Right];
        XRadius := 8;
        YRadius := 8;
        Corners := [TCorner.BottomLeft,TCorner.BottomRight];
        HitTest := false;
        rect.AddObject(rect_barra);
    end;


    // Caixa de Icone...
    rect_icone := TRectangle.Create(rect);
    with rect_icone do
    begin
        Height := 30;
        Width := 30;
        Fill.Color := $FF08dabd;
        Stroke.Kind := TBrushKind.None;
        XRadius := 4;
        YRadius := 4;
        Position.X := 10;
        Position.Y := 12;
        HitTest := false;
        rect.AddObject(rect_icone);
    end;


    // Label do icone...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        Align := TAlignLayout.Client;
        Height := 20;
        TextSettings.FontColor := $FFFFFFFF;
        TextSettings.VertAlign := TTextAlign.Center;
        TextSettings.HorzAlign := TTextAlign.Center;
        Text := icone;//____________fica dentro do quadradinho icone __________________________________________________campo de dados ________________________ LE2
        font.Size := 9;
        Font.Style := [TFontStyle.fsBold];
        rect_icone.AddObject(lbl);
    end;


    // Descricao...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF333333;
        Text := descricao;   //____________________________2 campo do item, igual a descricao e recebe o ______________________________________________________ LC2
        font.Size :=12;
        Width := 250; // nao existia este campo,  foi colocado depois
        Font.Style := [TFontStyle.fsBold];
        Position.X := 50;
        Position.Y := 20;
        rect.AddObject(lbl);
    end;

    // AddDestaque ('001' , xcampo13 , LC2 , LE2     , 5271.36 , 1000 ,   99, 361 );
// AddItem     ('002' , LC2      , LE2 , 4771.36 , 5221.36 ,  122 , 1800      );
// destaque      cod_item, titulo   , descricao, icone : string; vl_estimado, vl_minimo, rentabilidade : double; prazo : integer);
// item          cod_item,            descricao, icone : string; vl_estimado, vl_minimo, rentabilidade : double; prazo : integer);
     //    _______________________________________
     //   |     xxxxxxx                          |
     // 1 |  _                              LD1  |
     // 2 | |_| LE2 icone    LC2 campo      LD2  |
     //   |--------------------------------------|
     // 3 | LE3 =apto        LC3 descricao  X1   |
     // 4 | LE4 campo        LC4 campo      X2   |
     //   |______________________________________|



    // Resultado estimado...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        Anchors := [TAnchorKind.akTop,TAnchorKind.akRight];
        TextSettings.FontColor := $FFCCCCCC;
        TextSettings.HorzAlign := TTextAlign.Trailing;
        Text := LD1;   //.....................................................LADO DIREITO LINHA 1 - DESCRICAO .......................................... LD1
        font.Size := 12;
        Width := 150;
        Position.X := -160;
        Position.Y := 7;
        rect.AddObject(lbl);
    end;


    // Valor resultado estimado...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        Anchors := [TAnchorKind.akTop,TAnchorKind.akRight];
        TextSettings.FontColor := $FF685FEE;
        TextSettings.HorzAlign := TTextAlign.Trailing;
        Text := LD2 ;  //-------............---------------------------------------------------------------LINHA DE CAMPO ------------,,,,,,,,,,,,,,,,,,,,,,,,,LD2
//      Text := 'R$ ' + FormatFloat('#,##0.00', vl_estimado);    //   <=== aqui ele atribui a text valor
        font.Size := 13;
        Width := 150; // AUMENTADA NO TAMANHO   .............150;
        Position.X := -160;//VertScrollBox1.Width - 180;
        Position.Y := 23;
        Font.Style := [TFontStyle.fsBold];
        rect.AddObject(lbl);
    end;


    // Texto Valor minimo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF666666;
        Text := 'Apto.';     //--------------------------------------troquei para apartamento--------------------------------------------------------  VALOR FIXO APTO
        font.Size := 9;
        Width := 150;
        Position.X := 10;
        Position.Y := 7;
        rect_barra.AddObject(lbl);
    end;

    // Valor minimo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF333333;
        Text := LE4  ;  //- - - - - - - -- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -   LE4
//      Text := 'R$ ' + FormatFloat('#,##0.00', vl_minimo);
        font.Size := 11;
        Width := 150;
        Position.X := 10;
        Position.Y := 23;
        Font.Style := [TFontStyle.fsBold];
        rect_barra.AddObject(lbl);
    end;

    // Texto rentabilidade...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF666666;
        Text := LC3;    //---------------------------------------------------------------------------------------------------------------DESCRIAO ---------------LC3
        font.Size := 12;
        Width := 150;
        Position.X := 90;
        Position.Y := 7;
        rect_barra.AddObject(lbl);
    end;

    // Valor rentabilidade...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF333333;
        Text := LC4; //___________________________________________________LADO DIREITO LINHA 2 É UM CAMPO________________________________________CAMPO_________ LC4
//      Text := FormatFloat('#,##0.00', rentabilidade) + '% CDI';
        font.Size := 13;
        Width := 150;
        Position.X := 90;
        Position.Y := 23;
        Font.Style := [TFontStyle.fsBold];
        rect_barra.AddObject(lbl);
    end;

    // Texto prazo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF666666;
 //       Text := 'teste 1234  ';    //   esta na mesma linha do APTO - e uma descricao de campo ///////////////////////////////////   ESTÁ SEM USO - B R A N C O S
        font.Size := 9;
        Width := 150;
        Position.X := 170;
        Position.Y := 7;
        rect_barra.AddObject(lbl);
    end;

    // Valor prazo...
    lbl := TLabel.Create(rect);
    with lbl do
    begin
        StyledSettings := StyledSettings - [TStyledSetting.Size, TStyledSetting.FontColor, TStyledSetting.Style];
        TextSettings.FontColor := $FF333333;
     //   Text := '';  //  este campo fica na mesma linha do valor do aptartamento    // vou deixar em branco ______________________________________________ campo em branco
//        Text := prazo.ToString + ' dias';
        font.Size := 11;
        Width := 150;
        Position.X := 170;
        Position.Y := 23;
        Font.Style := [TFontStyle.fsBold];
        rect_barra.AddObject(lbl);
    end;

    VertScrollBox1.AddObject(rect);

end;



//_____________________________________________________________________________________________________________________________________________________________________________//
//___LE TABELA - MANDA PARA O LIST VIEW________________________________________________________________________________________________________________________________________//

procedure TForm5.carrega;
var
//n:integer;  ------ coloquei o n no publico , para aproveitar e imprimir na tela em que linha estou
i:string; // quem esta chamando
begin
     n := 1;
     i := menu.qual_arquivo;
    if i= 'encomenda' then
      begin
           url_atual;
         DM1.RESTRequest2.Execute;                                                 // executo no modulo DM o request das encomendas
          label1.Text:=i;  // ocupa o retangulo azul logo a cima do formulario

                    while Not DM1.FDMemTable2.Eof  do                                         // criado pelo REQUEST busco na tabela os dados do inicio ao fim
                          begin
                             if DM1.FDMemTable2statusx.value <> '' then                          // elimino registros em branco
                                begin
                                     LE2      := DM1.FDMemTable2.FieldByName('id').AsString ;
                                     LE4      := DM1.FDMemTable2.FieldByName('aptx').AsString;   // vou coloar este registro APTX que está na tabela dentro de um list_view atraves do addcategoria
                                     LC2      := DM1.FDMemTable2.FieldByName('destinatario').AsString;
                                     LC4      := DM1.FDMemTable2.FieldByName('remetente').AsString;
                                     LD2      := DM1.FDMemTable2.FieldByName('protocolo').AsString;
                                     xcampo17 := DM1.FDMemTable2.FieldByName('statusx').AsString ;
                                     xcampo14 := DM1.FDMemTable2.FieldByName('datax').AsString;
                                     xcampo13:='               Destinatário';
                                     LD1:='Protocolo';
                                     LC3:='Remetente';
                                     Edit1.Text:='ENCOMENDAS';


                                     if n=1 then begin
                                        AddDestaque('001', xcampo13, LC2, LE2, 5271.36, 1000, 99, 361);
                                     end ;

                                     if n=2 then begin
                                        AddItem('002', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=3 then begin
                                        AddItem('003', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=4 then begin
                                        AddItem('004', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=5  then begin
                                        AddItem('005', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=6  then begin
                                        AddItem('006', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=7  then begin
                                        AddItem('007', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;
                                     n:=n+1;
                             end;
                                  DM1.FDMemTable2.Next;  // faz o banco de dados procurar o proximo registro.
                    end;
     end


     else
   if i='sindico' then
     begin
           url_atual;
           DM1.RESTRequest3.Execute;
           while Not DM1.FDMemTable3.Eof  do
           begin
           if DM1.FDMemTable3statusx.value <> '' then
                  begin
                    LE2:=   DM1.FDMemTable3.FieldByName('id').AsString;
                    LE4:=  DM1.FDMemTable3.FieldByName('aptx').AsString;
                    LC2:=  DM1.FDMemTable3.FieldByName('datax').AsString;
                    LC4:=  DM1.FDMemTable3.FieldByName('comunicado').AsString;
                    LD2:=  DM1.FDMemTable3.FieldByName('contexto').AsString;
                    xcampo17:=  DM1.FDMemTable3.FieldByName('operador').AsString;
                    xcampo14:=  DM1.FDMemTable3.FieldByName('statusx').AsString;
                      xcampo13:='               Data da paralização';
                      LD1:='Qual elevador';
                      LC3:='Previsão para retorno';
                      Edit1.Text:='ELEVADORES';
                                      if n=1 then begin
                                        AddDestaque('001', xcampo13, LC2, LE2, 5271.36, 1000, 99, 361);
                                     end ;

                                     if n=2 then begin
                                        AddItem('002', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=3 then begin
                                        AddItem('003', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=4 then begin
                                        AddItem('004', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=5  then begin
                                        AddItem('005', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=6  then begin
                                        AddItem('006', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=7  then begin
                                        AddItem('007', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;
                                     n:=n+1;

                  end;
                      DM1.FDMemTable3.Next;
           end ;
     end
else
 if i='reserva' then
    begin
           url_atual;
    DM1.RESTRequest4.Execute; // executo no modulo DM o request das encomendas
    label1.Text:=i;         // ocupa o retangulo azul logo a cima do formulario

    while Not DM1.FDMemTable4.Eof  do
    begin
       if DM1.FDMemTable4statusx.value <> '' then
        begin
                 LE2        :=  DM1.FDMemTable4.FieldByName('id').AsString;
                 LE4        :=  DM1.FDMemTable4.FieldByName('aptx').AsString;
                 LC2        :=  DM1.FDMemTable4.FieldByName('hora').AsString;
                 LC4        :=  DM1.FDMemTable4.FieldByName('datax').AsString;
                 LD2        :=  DM1.FDMemTable4.FieldByName('ambiente').AsString;
                 xcampo17   :=  DM1.FDMemTable4.FieldByName('drequisitante').AsString;  // errei ao digitar no banco de dados REQUISITANTE e digitei DREQUISITANTE
                 xcampo14   :=  DM1.FDMemTable4.FieldByName('statusx').AsString;
                 xcampo13:='               Hora de Inicio e Fim ';
                 LD1:='Ambiente';
                 LC3:='Data para reserva';
                 Edit1.Text:='RESERVAS';

                                     if n=1 then begin
                                        AddDestaque('001', xcampo13, LC2, LE2, 5271.36, 1000, 99, 361);
                                     end ;

                                     if n=2 then begin
                                        AddItem('002', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=3 then begin
                                        AddItem('003', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=4 then begin
                                        AddItem('004', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=5  then begin
                                        AddItem('005', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=6  then begin
                                        AddItem('006', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=7  then begin
                                        AddItem('007', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;
                                     n:=n+1;
        end;
      DM1.FDMemTable4.Next;

    end;

 end

    else
    if i='falecomigo' then  // tem filtro especifico para o apartamento ou mensagem geral
    begin
           url_atual;
              DM1.RESTRequest5.Execute;
              label1.Text:=i;         // ocupa o retangulo azul logo a cima do formulario
              while Not DM1.FDMemTable5.Eof  do
              begin
                if DM1.FDMemTable5statusx.value <> '' then begin                          //--------------------------------------------------------------------------------
                  if ( DM1.FDMemTable5aptx.value = senha.transporteb ) or ( DM1.FDMemTable5aptx.value = '' ) then
                  begin
                      LE2:= DM1.FDMemTable5.FieldByName('id').AsString;
                      LE4:= DM1.FDMemTable5.FieldByName('aptx').AsString;
                      LC2:= DM1.FDMemTable5.FieldByName('datax').AsString;
                      LC4:= DM1.FDMemTable5.FieldByName('assuntoa').AsString;
                      LD2:= DM1.FDMemTable5.FieldByName('assuntob').AsString;
                      xcampo17:=  DM1.FDMemTable5.FieldByName('assuntoc').AsString;
                      xcampo14:=  DM1.FDMemTable5.FieldByName('statusx').AsString;
                      xcampo13:='               Data do recado';
                      LD1:='O.B.S';
                      LC3:='comentário';
                      Edit1.Text:='R E C A D O S ';
                                      if n=1   then begin
                                        AddDestaque('001', xcampo13, LC2, LE2, 5271.36, 1000, 99, 361);
                                     end ;

                                     if n=2 then begin
                                        AddItem('002', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                     if n=3 then begin
                                        AddItem('003', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=4 then begin
                                        AddItem('004', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=5  then begin
                                        AddItem('005', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=6  then begin
                                        AddItem('006', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=7  then begin
                                        AddItem('007', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                      n:=n+1;

                  end;
                end;
                  DM1.FDMemTable5.Next;
              end;
  end
 else

      if i='boleto' then
      begin
           url_atual;
                    DM1.RESTRequest6.Execute;
                    label1.Text:=i;         // ocupa o retangulo azul logo a cima do formulario
          while Not DM1.FDMemTable6.Eof  do
           begin
                     if (DM1.FDMemTable6aptx.value = senha.transporteb) or ( senha.transportec = 'sindico') then    //  exclusivo para o boleto ... somente o dono do apartamento ve suas mensagems
                      begin
                      LE2:= DM1.FDMemTable6.FieldByName('id').AsString;
                      LE4:= DM1.FDMemTable6.FieldByName('aptx').AsString; // a imagem fica ( verde ou vermelha ) dependendo do valor desta variavel s ou n
                      LC2:= DM1.FDMemTable6.FieldByName('datax').AsString;
                      LC4:= DM1.FDMemTable6.FieldByName('codigo').AsString;
                      LD2:= DM1.FDMemTable6.FieldByName('valor').AsString;
                      xcampo17:= DM1.FDMemTable6.FieldByName('unidade').AsString;
                      xcampo14:= DM1.FDMemTable6.FieldByName('statusx').AsString;
                      xcampo13:='               Data vencimento';
                      LD1:='Valor';
                      LC3:='Codigo de barra';
                      Edit1.Text:='BOLETOS';
                                      if n=1 then begin
                                        AddDestaque('001', xcampo13, LC2, LE2, 5271.36, 1000, 99, 361);
                                     end ;

                                     if n=2 then begin
                                        AddItem('002', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                     if n=3 then begin
                                        AddItem('003', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=4 then begin
                                        AddItem('004', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=5  then begin
                                        AddItem('005', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=6  then begin
                                        AddItem('006', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=7  then begin
                                        AddItem('007', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                      n:=n+1;
                     end;
           DM1.FDMemTable6.Next;
          end;

     end
 else
    if i='elevador' then
     begin
           url_atual;
           DM1.RESTRequest7.Execute;
           label1.Text:=i;         // ocupa o retangulo azul logo a cima do formulario

           while Not DM1.FDMemTable7.Eof  do
           begin
              if DM1.FDMemTable7statusx.value <> '' then
               begin
                     begin
                      LE2:= DM1.FDMemTable7.FieldByName('id').AsString;
                      LE4:= DM1.FDMemTable7.FieldByName('aptx').AsString;
                      LC2:= DM1.FDMemTable7.FieldByName('datax').AsString;
                      LC4:= DM1.FDMemTable7.FieldByName('hora').AsString;
                      LD2:= DM1.FDMemTable7.FieldByName('ambiente').AsString;
                      xcampo17:= DM1.FDMemTable7.FieldByName('drequisitante').AsString;
                      xcampo14:= DM1.FDMemTable7.FieldByName('statusx').AsString;
                      xcampo13:='               Data da paralização';
                      LD1:='Qual elevador';
                      LC3:='Previsão para retorno';
                      Edit1.Text:='ELEVADORES';
                                      if n=1 then begin
                                        AddDestaque('001', xcampo13, LC2, LE2, 5271.36, 1000, 99, 361);
                                     end ;

                                     if n=2 then begin
                                        AddItem('002', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                     if n=3 then begin
                                        AddItem('003', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=4 then begin
                                        AddItem('004', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=5  then begin
                                        AddItem('005', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=6  then begin
                                        AddItem('006', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=7  then begin
                                        AddItem('007', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                      n:=n+1;
                     end;
                end ;
                    DM1.FDMemTable7.Next;
            end;
      end
      else
      if i='assembleia' then
      begin
           url_atual;
           DM1.RESTRequest8.Execute;
           label1.Text:=i;         // ocupa o retangulo azul logo a cima do formulario

           while Not DM1.FDMemTable8.Eof  do
           begin
                   if DM1.FDMemTable8statusx.value <> '' then
                    begin
                    LE2:=       DM1.FDMemTable8.FieldByName('id').AsString;
                    LC2:=       DM1.FDMemTable8.FieldByName('assunto').AsString;
                    LC4:=       DM1.FDMemTable8.FieldByName('convidado').AsString;
                    LD2:=       DM1.FDMemTable8.FieldByName('data').AsString;
                    xcampo17:=  DM1.FDMemTable8.FieldByName('unidade').AsString;
                    xcampo14:=  DM1.FDMemTable8.FieldByName('statusx').AsString;
                      xcampo13:='               Assunto';
                      LD1:='Data';
                      LC3:='Convidados';
                      Edit1.Text:='ASSEMBLEIA';
                                      if n=1 then begin            //     LE2=id
                                        AddDestaque('001', xcampo13, LC2, ' ', 5271.36, 1000, 99, 361);
                                     end ;

                                     if n=2 then begin
                                        AddItem('002',LC2,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                     if n=3 then begin
                                        AddItem('003', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=4 then begin
                                        AddItem('004', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=5  then begin
                                        AddItem('005', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;

                                     if n=6  then begin
                                        AddItem('006', LC2, LE2, 971.36, 5410.40, 100, 1800);
                                     end ;

                                     if n=7  then begin
                                        AddItem('007', LC2 ,LE2,4771.36, 5221.36, 122, 1800);
                                     end ;


                                      n:=n+1;
                   end;

                    DM1.FDMemTable8.Next;
           end ;
      end;
end;

procedure TForm5.url_atual;
var
i:string;

begin
        i:= menu.qual_arquivo;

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

