unit condominio_abertura;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Ani,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts, FMX.Objects ;

type
  Tcondominio1 = class(TForm)
    Label1: TLabel;
    FloatAnimation1: TFloatAnimation;
    Layout1: TLayout;
    Rectangle1: TRectangle;
    Rectangle2: TRectangle;
    Image1: TImage;
    Label2: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure Rectangle1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  condominio1: Tcondominio1;

implementation

{$R *.fmx}

uses condominio_senha;

procedure Tcondominio1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
// LIMPAR O FORMULARIO DA MEMORIA , JA QUE É SO PARA APRESENTACAO NA ENTRADA

        Action     := TCloseAction.caFree;
       condominio1 := nil;

end;

procedure Tcondominio1.FormCreate(Sender: TObject);
begin
FloatAnimation1.Start;
end;


procedure Tcondominio1.Rectangle1Click(Sender: TObject);
begin
    if  NOT Assigned(senha) then
           Application.CreateForm(Tsenha, senha);
           Application.MainForm := senha;
           senha.Show;
           condominio1.Close;
end;

end.

//             ESQUEMA DO PROGRAMA DE CONDOMINIO
//
//                     ____________________
//                    |     ABERTURA       |
//                    ----------+-----------
//                              |
//                     ____________________
//                    |       SENHA        |
//                    ----------+-----------
//                              |
//                     ____________________       _______________
//                    |       MENU         |     | cortina       |
//                    +------+-------+-----+     |               |
//                    |  1   |  2    |  3  |     | 1 mural       |
//                    +------+-------+-----+     | 2 reservas    |
//                    |  4   |  5    |  6  |     | 3 condominios |   __________
//                    +------+-------+-----+     | 4 encomendas  +--| ENTRADA  |
//                    |  7   |  8    |  9  |     | 5 assembleia  |  +----------+
//                    ---+------+-----------     | 6 elevadores  |
//                       |       |       |       | 7 boletos     |
//                      /        |        \      |               |
//                     /         |         \     +---------------+
//             +------+-----+ +-------+ +------------+
//             | tab_control | | lista | | comunicado |
//             +------------+ +-------+ +------------+
//

// 01 - ABERTURA - condominio_ abertura
// 02 - SENHA    - condominio_ senha
// 03 - MENU     - condominio_ menu
// 03 - MENU 1   - condominio_ start  ( reserva    ) form5
// 03 - MENU 2   - condominio_ start  ( elevador   ) form5
// 03 - MENU 3   - condominio_ start  ( boleto     ) form5
// 03 - MENU 4   - condominio_ start  ( assembleia ) form5
// 03 - MENU 5   - condominio_ start  ( encomenda  ) form5
// 03 - MENU 6   - condominio_ start  ( mural      ) falecomigo
// 03 - MENU 7   - condominio_ comuni ( comunicado )
// 03 - MENU 8   - condominio_ lista  ( moradores  )
// 03 - MENU 9   - condominio_ tab_control/tabitem_relatorio  (deixe o seu recado)
// 04 - CORTINA  - condominio_ tab_control/tabitem_relatorio
// 05 - ENTRADA  - condominio_ reserva (todas as entrada de dados

//           CADASTRADA NO CONDOMINIO_SENHA
//    email    : string;           // o que foi digitado
//    senha    : string;          // o que foi digitado
//    controle : integer ;       // finalidade é controlar em que registro estou
//    w        : integer;       // um controle para erro de digitacao
//    transportea : string;    // SENHA
//    transporteb : string;   // APT
//    transportec : string;  // NIVEL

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






