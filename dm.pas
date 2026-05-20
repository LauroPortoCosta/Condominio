


unit dm;

interface

uses
  System.SysUtils, System.Classes, REST.Types, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, REST.Response.Adapter, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope;

type
  TDM1 = class(TDataModule)
    RESTClient1: TRESTClient;
    RESTRequest1: TRESTRequest;
    RESTResponse1: TRESTResponse;
    RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter;
    FDMemTable1: TFDMemTable;
    RESTClient2: TRESTClient;
    RESTRequest2: TRESTRequest;
    RESTResponse2: TRESTResponse;
    RESTResponseDataSetAdapter2: TRESTResponseDataSetAdapter;
    FDMemTable2: TFDMemTable;
    RESTClient3: TRESTClient;
    RESTRequest3: TRESTRequest;
    RESTResponse3: TRESTResponse;
    RESTResponseDataSetAdapter3: TRESTResponseDataSetAdapter;
    FDMemTable3: TFDMemTable;
    RESTClient4: TRESTClient;
    RESTRequest4: TRESTRequest;
    RESTResponse4: TRESTResponse;
    RESTResponseDataSetAdapter4: TRESTResponseDataSetAdapter;
    FDMemTable4: TFDMemTable;
    RESTClient5: TRESTClient;
    RESTRequest5: TRESTRequest;
    RESTResponse5: TRESTResponse;
    RESTResponseDataSetAdapter5: TRESTResponseDataSetAdapter;
    FDMemTable5: TFDMemTable;
    RESTClient6: TRESTClient;
    RESTRequest6: TRESTRequest;
    RESTResponse6: TRESTResponse;
    RESTResponseDataSetAdapter6: TRESTResponseDataSetAdapter;
    FDMemTable6: TFDMemTable;
    RESTClient7: TRESTClient;
    RESTRequest7: TRESTRequest;
    RESTResponse7: TRESTResponse;
    RESTResponseDataSetAdapter7: TRESTResponseDataSetAdapter;
    FDMemTable7: TFDMemTable;
    RESTClient8: TRESTClient;
    RESTRequest8: TRESTRequest;
    RESTResponse8: TRESTResponse;
    RESTResponseDataSetAdapter8: TRESTResponseDataSetAdapter;
    FDMemTable8: TFDMemTable;
    FDMemTable1aptx: TWideStringField;
    FDMemTable1email: TWideStringField;
    FDMemTable1id: TWideStringField;
    FDMemTable1nivel: TWideStringField;
    FDMemTable1nomex: TWideStringField;
    FDMemTable1senha: TWideStringField;
    FDMemTable1sequencia: TWideStringField;
    FDMemTable1statusx: TWideStringField;
    FDMemTable1unidade: TWideStringField;
    FDMemTable2aptx: TWideStringField;
    FDMemTable2datax: TWideStringField;
    FDMemTable2destinatario: TWideStringField;
    FDMemTable2id: TWideStringField;
    FDMemTable2protocolo: TWideStringField;
    FDMemTable2remetente: TWideStringField;
    FDMemTable2statusx: TWideStringField;
    FDMemTable3aptx: TWideStringField;
    FDMemTable3comunicado: TWideStringField;
    FDMemTable3contexto: TWideStringField;
    FDMemTable3datax: TWideStringField;
    FDMemTable3id: TWideStringField;
    FDMemTable3operador: TWideStringField;
    FDMemTable3statusx: TWideStringField;
    FDMemTable4ambiente: TWideStringField;
    FDMemTable4aptx: TWideStringField;
    FDMemTable4datax: TWideStringField;
    FDMemTable4drequisitante: TWideStringField;
    FDMemTable4hora: TWideStringField;
    FDMemTable4id: TWideStringField;
    FDMemTable4statusx: TWideStringField;
    FDMemTable8assunto: TWideStringField;
    FDMemTable8convidado: TWideStringField;
    FDMemTable8data: TWideStringField;
    FDMemTable8descricao: TWideStringField;
    FDMemTable8id: TWideStringField;
    FDMemTable8statusx: TWideStringField;
    FDMemTable8unidade: TWideStringField;
    FDMemTable7ambiente: TWideStringField;
    FDMemTable7aptx: TWideStringField;
    FDMemTable7datax: TWideStringField;
    FDMemTable7drequisitante: TWideStringField;
    FDMemTable7hora: TWideStringField;
    FDMemTable7id: TWideStringField;
    FDMemTable7statusx: TWideStringField;
    FDMemTable6aptx: TWideStringField;
    FDMemTable6codigo: TWideStringField;
    FDMemTable6datax: TWideStringField;
    FDMemTable6id: TWideStringField;
    FDMemTable6statusx: TWideStringField;
    FDMemTable6unidade: TWideStringField;
    FDMemTable6valor: TWideStringField;
    FDMemTable5aptx: TWideStringField;
    FDMemTable5assuntoa: TWideStringField;
    FDMemTable5assuntob: TWideStringField;
    FDMemTable5assuntoc: TWideStringField;
    FDMemTable5datax: TWideStringField;
    FDMemTable5id: TWideStringField;
    FDMemTable5statusx: TWideStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM1: TDM1;

implementation

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

end.


//01 usuario :  aptx email nivel nomex senha sequencia statusx unidade
//02 encomenda : aptx datax destinatario protocolo remetente statusx
//03 comunicado : aptx comunicado contexto datx orador statusx // ESTÁ USADO NO FALA COMIGO
//04 reserva : ambiente aptx datax hora requisitante statusx
//05 falecomigo : aptx assuntoa assuntob assuntoc datax statusx
//06 boleto : aptx codigo datax statusx unidade valor
//07 elevador : controle data_maior data_menor descricao elevador statusx unidade
//08 assembleia : assunto convidado data descricao statusx unidade
