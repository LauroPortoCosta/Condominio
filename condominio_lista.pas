unit condominio_lista;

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
  Tlista_usuario = class(TForm)
    ListView1: TListView;
    Layout1: TLayout;
    Rectangle1: TRectangle;
    Label1: TLabel;
    I_sobe: TImage;
    I_desce: TImage;
    Image14: TImage;
    Layout2: TLayout;
    Rectangle2: TRectangle;
    Image11: TImage;
    Label3: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure ListView1ItemClickEx(const Sender: TObject; ItemIndex: Integer;
      const LocalClickPos: TPointF; const ItemObject: TListItemDrawable);
    procedure ListView1UpdateObjects(const Sender: TObject;
      const AItem: TListViewItem);
    procedure Image14Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure addcategoria(email, nivel, nomex, senha, sequencia, statusx, aptx : string );

    { Private declarations }
  public
    { Public declarations }
  end;

var
  lista_usuario: Tlista_usuario;

implementation

{$R *.fmx}

uses dm, condominio_menu;


procedure Tlista_usuario.addcategoria(email, nivel, nomex, senha, sequencia, statusx, aptx : string );
var
item : TListViewItem;
 begin

   with ListView1.items.Add do
   begin
           TlistItemText(objects.FindDrawable('Text1')).Text := ('Nivel...:  '+ nivel) ;
           TlistItemText(objects.FindDrawable('Text2')).Text := (email) ;
           TlistItemText(objects.FindDrawable('Text3')).Text := ('Nome...: '+ nomex) ;
           TlistItemText(objects.FindDrawable('Text4')).Text := ('senha..: '+ senha) ;
           TlistItemText(objects.FindDrawable('Text5')).Text := ('sequenc: '+ sequencia) ;
           TlistItemText(objects.FindDrawable('Text6')).Text := ('Status.: '+ statusx) ;
           TlistItemText(objects.FindDrawable('Text8')).Text := ('Apto...: '+ aptx) ;
           TListItemImage(objects.FindDrawable('Image7')).Bitmap := i_desce.Bitmap ;

   end;

 end;


procedure Tlista_usuario.FormClose(Sender: TObject; var Action: TCloseAction);   // ON CLOSE
begin

    if  Assigned(lista_usuario) then
           Application.CreateForm(Tmenu, menu);
           Application.MainForm := menu;
           menu.Show;
           lista_usuario.Close;

end;

procedure Tlista_usuario.FormCreate(Sender: TObject);
begin
    DM1.RESTRequest1.Execute;
                                                                                 //    ListView1.BeginUpdate;
    while Not DM1.FDMemTable1.Eof do
    begin
      if DM1.FDMemTable1statusx.Value <> '' then

          begin
          addcategoria(DM1.FDMemTable1.FieldByName('email'    ).AsString,
                       DM1.FDMemTable1.FieldByName('nivel'    ).AsString,
                       DM1.FDMemTable1.FieldByName('nomex'    ).AsString,
                       DM1.FDMemTable1.FieldByName('senha'    ).AsString,
                       DM1.FDMemTable1.FieldByName('sequencia').AsString,
                       DM1.FDMemTable1.FieldByName('statusx'  ).AsString,
                       DM1.FDMemTable1.FieldByName('aptx'     ).AsString);
          end ;

      DM1.FDMemTable1.Next;
    end;
                                                                                //    ListView1.EndUpdate;
 end;



procedure Tlista_usuario.Image14Click(Sender: TObject);
begin
    if  Assigned(lista_usuario) then
           Application.CreateForm(Tmenu, menu);
           Application.MainForm := menu;
           menu.Show;
           lista_usuario.Close;
end;




procedure Tlista_usuario.ListView1ItemClickEx(const Sender: TObject; ItemIndex: Integer; // voce vai usar o OnItemClickEx da aba Events , Object Inspector sabendo que será direcionado para o intem clicada na ListView
  const LocalClickPos: TPointF; const ItemObject: TListItemDrawable);            // o OnItemClickEx indica o registro clicado na listeviw
var
 item : TListViewItem;                                                           // estou criando uma variável  Item ( sem o 's' de items ) do timpo TListViewItem ( dentro dela vai ter vários items )

  begin

    if ItemObject <> nil then                                                    // se foi clicado em um lucar nao determinado (objeto), ele evita que vem para ca
       if ItemObject.Name = 'Image7' then                                        // testa se o item (objeto) clicado e nossa image7
          begin
            item := ListView1.Items[ItemIndex];                                 // capturei o item da listiviw que foi clicado
            if item.Tag =  0 then                                                // a tag está no TListView/Properties/Object Inspector ( vamos coloar o valor de 0 ou 1 )
               item.Tag := 1                                                     // tag do meu item // estou guardando 0 ou 1
            else
               item.Tag := 0;
               ListView1.Resize;                                                 // ele chama minha PROCEDURE  UpdateObjects ( nela meu formulario abre e fecha de acordo com a tag )
          end;

end;




procedure Tlista_usuario.ListView1UpdateObjects(const Sender: TObject;                   // informa qual dos o item que foi alterado
  const AItem: TListViewItem);
  begin                                                                          // OnUpdateObjects => qualquer modificaçao que faço no objeto , ele vem parar aqui .... mudei a tela , cliquei no item etc...

     if  AItem.Tag     = 0  then                                                 // a variável AItem faz parte da procedure .... observe const AItem: TListViewItem...
         begin                                                                   // se a tag igual a zero tela fechada
         AItem.Height := 80;                                                     // tamanho da janela 80 cm
         TlistItemText(Aitem.Objects.FindDrawable('Text3')).visible := false;    // escondendo o objeto
         TlistItemText(Aitem.Objects.FindDrawable('Text4')).visible := false;    // escondendo o objeto
         TlistItemText(Aitem.Objects.FindDrawable('Text5')).visible := false;    // escondendo o objeto
         TlistItemText(Aitem.Objects.FindDrawable('Text6')).visible := false;    // escondendo o objeto
         TlistItemText(Aitem.Objects.FindDrawable('Text8')).visible := false;    // escondendo o objeto
         TListItemImage(Aitem.Objects.FindDrawable('Image7')).Bitmap := i_desce.Bitmap ;

     end
     else
     begin
         Aitem.Height := 180;                                                    // caso contrario a janela abre 180 cmm
         TListItemImage(Aitem.Objects.FindDrawable('Image7')).Bitmap := i_sobe.Bitmap ;
         TlistItemText(Aitem.Objects.FindDrawable('Text3')).visible := true;     // tornando o objeto visivel
         TlistItemText(Aitem.Objects.FindDrawable('Text4')).visible := true;     // tornando o objeto visivel
         TlistItemText(Aitem.Objects.FindDrawable('Text5')).visible := true;     // tornando o objeto visivel
         TlistItemText(Aitem.Objects.FindDrawable('Text6')).visible := true;     // tornando o objeto visivel
         TlistItemText(Aitem.Objects.FindDrawable('Text8')).visible := true;     // tornando o objeto visivel
     end;
end;

end.


