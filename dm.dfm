object DM1: TDM1
  Height = 391
  Width = 513
  PixelsPerInch = 120
  object RESTClient1: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_usuari' +
      'o/cod_usuario.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg'
    Params = <>
    SynchronizedEvents = False
    Left = 30
    Top = 50
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Params = <>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 30
    Top = 100
  end
  object RESTResponse1: TRESTResponse
    ContentType = 'application/json'
    Left = 30
    Top = 170
  end
  object RESTResponseDataSetAdapter1: TRESTResponseDataSetAdapter
    Dataset = FDMemTable1
    FieldDefs = <>
    Response = RESTResponse1
    Left = 30
    Top = 300
  end
  object FDMemTable1: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 30
    Top = 230
    object FDMemTable1aptx: TWideStringField
      FieldName = 'aptx'
      Size = 255
    end
    object FDMemTable1email: TWideStringField
      FieldName = 'email'
      Size = 255
    end
    object FDMemTable1id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable1nivel: TWideStringField
      FieldName = 'nivel'
      Size = 255
    end
    object FDMemTable1nomex: TWideStringField
      FieldName = 'nomex'
      Size = 255
    end
    object FDMemTable1senha: TWideStringField
      FieldName = 'senha'
      Size = 255
    end
    object FDMemTable1sequencia: TWideStringField
      FieldName = 'sequencia'
      Size = 255
    end
    object FDMemTable1statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
    object FDMemTable1unidade: TWideStringField
      FieldName = 'unidade'
      Size = 255
    end
  end
  object RESTClient2: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_encome' +
      'nda/cod_encomenda.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqC' +
      'krBg'
    Params = <>
    RaiseExceptionOn500 = False
    SynchronizedEvents = False
    Left = 80
    Top = 50
  end
  object RESTRequest2: TRESTRequest
    Client = RESTClient2
    Params = <>
    Response = RESTResponse2
    SynchronizedEvents = False
    Left = 80
    Top = 100
  end
  object RESTResponse2: TRESTResponse
    ContentType = 'application/json'
    Left = 80
    Top = 170
  end
  object RESTResponseDataSetAdapter2: TRESTResponseDataSetAdapter
    Dataset = FDMemTable2
    FieldDefs = <>
    Response = RESTResponse2
    Left = 80
    Top = 300
  end
  object FDMemTable2: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 90
    Top = 230
    object FDMemTable2aptx: TWideStringField
      FieldName = 'aptx'
      Size = 255
    end
    object FDMemTable2datax: TWideStringField
      FieldName = 'datax'
      Size = 255
    end
    object FDMemTable2destinatario: TWideStringField
      FieldName = 'destinatario'
      Size = 255
    end
    object FDMemTable2id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable2protocolo: TWideStringField
      FieldName = 'protocolo'
      Size = 255
    end
    object FDMemTable2remetente: TWideStringField
      FieldName = 'remetente'
      Size = 255
    end
    object FDMemTable2statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
  end
  object RESTClient3: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_comuni' +
      'cado/cod_comunicado.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuv' +
      'qCkrBg'
    Params = <>
    RaiseExceptionOn500 = False
    SynchronizedEvents = False
    Left = 130
    Top = 50
  end
  object RESTRequest3: TRESTRequest
    Client = RESTClient3
    Params = <>
    Response = RESTResponse3
    SynchronizedEvents = False
    Left = 130
    Top = 100
  end
  object RESTResponse3: TRESTResponse
    ContentType = 'application/json'
    Left = 130
    Top = 170
  end
  object RESTResponseDataSetAdapter3: TRESTResponseDataSetAdapter
    Dataset = FDMemTable3
    FieldDefs = <>
    Response = RESTResponse3
    NestedElements = True
    Left = 130
    Top = 300
  end
  object FDMemTable3: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 140
    Top = 230
    object FDMemTable3aptx: TWideStringField
      FieldName = 'aptx'
      Size = 255
    end
    object FDMemTable3comunicado: TWideStringField
      FieldName = 'comunicado'
      Size = 255
    end
    object FDMemTable3contexto: TWideStringField
      FieldName = 'contexto'
      Size = 255
    end
    object FDMemTable3datax: TWideStringField
      FieldName = 'datax'
      Size = 255
    end
    object FDMemTable3id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable3operador: TWideStringField
      FieldName = 'operador'
      Size = 255
    end
    object FDMemTable3statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
  end
  object RESTClient4: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_reserv' +
      'a/cod_reserva.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg'
    Params = <>
    RaiseExceptionOn500 = False
    SynchronizedEvents = False
    Left = 180
    Top = 50
  end
  object RESTRequest4: TRESTRequest
    Client = RESTClient4
    Params = <>
    Response = RESTResponse4
    SynchronizedEvents = False
    Left = 180
    Top = 100
  end
  object RESTResponse4: TRESTResponse
    ContentType = 'application/json'
    Left = 180
    Top = 170
  end
  object RESTResponseDataSetAdapter4: TRESTResponseDataSetAdapter
    Dataset = FDMemTable4
    FieldDefs = <>
    Response = RESTResponse4
    NestedElements = True
    Left = 180
    Top = 300
  end
  object FDMemTable4: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 190
    Top = 230
    object FDMemTable4ambiente: TWideStringField
      FieldName = 'ambiente'
      Size = 255
    end
    object FDMemTable4aptx: TWideStringField
      FieldName = 'aptx'
      Size = 255
    end
    object FDMemTable4datax: TWideStringField
      FieldName = 'datax'
      Size = 255
    end
    object FDMemTable4drequisitante: TWideStringField
      FieldName = 'drequisitante'
      Size = 255
    end
    object FDMemTable4hora: TWideStringField
      FieldName = 'hora'
      Size = 255
    end
    object FDMemTable4id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable4statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
  end
  object RESTClient5: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_faleco' +
      'migo/cod_falecomigo.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuv' +
      'qCkrBg'
    Params = <>
    RaiseExceptionOn500 = False
    SynchronizedEvents = False
    Left = 230
    Top = 50
  end
  object RESTRequest5: TRESTRequest
    Client = RESTClient5
    Params = <>
    Response = RESTResponse5
    SynchronizedEvents = False
    Left = 230
    Top = 100
  end
  object RESTResponse5: TRESTResponse
    ContentType = 'application/json'
    Left = 230
    Top = 170
  end
  object RESTResponseDataSetAdapter5: TRESTResponseDataSetAdapter
    Dataset = FDMemTable5
    FieldDefs = <>
    Response = RESTResponse5
    NestedElements = True
    Left = 230
    Top = 300
  end
  object FDMemTable5: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 230
    Top = 230
    object FDMemTable5aptx: TWideStringField
      FieldName = 'aptx'
      Size = 255
    end
    object FDMemTable5assuntoa: TWideStringField
      FieldName = 'assuntoa'
      Size = 255
    end
    object FDMemTable5assuntob: TWideStringField
      FieldName = 'assuntob'
      Size = 255
    end
    object FDMemTable5assuntoc: TWideStringField
      FieldName = 'assuntoc'
      Size = 255
    end
    object FDMemTable5datax: TWideStringField
      FieldName = 'datax'
      Size = 255
    end
    object FDMemTable5id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable5statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
  end
  object RESTClient6: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_boleto' +
      '/cod_boleto.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkrBg'
    Params = <>
    RaiseExceptionOn500 = False
    SynchronizedEvents = False
    Left = 280
    Top = 50
  end
  object RESTRequest6: TRESTRequest
    Client = RESTClient6
    Params = <>
    Response = RESTResponse6
    SynchronizedEvents = False
    Left = 280
    Top = 100
  end
  object RESTResponse6: TRESTResponse
    ContentType = 'application/json'
    Left = 280
    Top = 170
  end
  object RESTResponseDataSetAdapter6: TRESTResponseDataSetAdapter
    Dataset = FDMemTable6
    FieldDefs = <>
    Response = RESTResponse6
    NestedElements = True
    Left = 280
    Top = 300
  end
  object FDMemTable6: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 280
    Top = 230
    object FDMemTable6aptx: TWideStringField
      FieldName = 'aptx'
      Size = 255
    end
    object FDMemTable6codigo: TWideStringField
      FieldName = 'codigo'
      Size = 255
    end
    object FDMemTable6datax: TWideStringField
      FieldName = 'datax'
      Size = 255
    end
    object FDMemTable6id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable6statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
    object FDMemTable6unidade: TWideStringField
      FieldName = 'unidade'
      Size = 255
    end
    object FDMemTable6valor: TWideStringField
      FieldName = 'valor'
      Size = 255
    end
  end
  object RESTClient7: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_elevad' +
      'or/cod_elevador.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuvqCkr' +
      'Bg'
    Params = <>
    RaiseExceptionOn500 = False
    SynchronizedEvents = False
    Left = 330
    Top = 50
  end
  object RESTRequest7: TRESTRequest
    Client = RESTClient7
    Params = <>
    Response = RESTResponse7
    SynchronizedEvents = False
    Left = 330
    Top = 100
  end
  object RESTResponse7: TRESTResponse
    ContentType = 'application/json'
    Left = 330
    Top = 170
  end
  object RESTResponseDataSetAdapter7: TRESTResponseDataSetAdapter
    Dataset = FDMemTable7
    FieldDefs = <>
    Response = RESTResponse7
    NestedElements = True
    Left = 330
    Top = 300
  end
  object FDMemTable7: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 330
    Top = 230
    object FDMemTable7ambiente: TWideStringField
      FieldName = 'ambiente'
      Size = 255
    end
    object FDMemTable7aptx: TWideStringField
      FieldName = 'aptx'
      Size = 255
    end
    object FDMemTable7datax: TWideStringField
      FieldName = 'datax'
      Size = 255
    end
    object FDMemTable7drequisitante: TWideStringField
      FieldName = 'drequisitante'
      Size = 255
    end
    object FDMemTable7hora: TWideStringField
      FieldName = 'hora'
      Size = 255
    end
    object FDMemTable7id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable7statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
  end
  object RESTClient8: TRESTClient
    Accept = 'application/json, text/plain; q=0.9, text/html;q=0.8,'
    AcceptCharset = 'utf-8, *;q=0.8'
    BaseURL = 
      'https://laurolivro-606860-default-rtdb.firebaseio.com/tab_assemb' +
      'leia/cod_assembleia.json?auth=gGrjaEZca7Dld3kCnSd7oDeQ8Xi8xJkcuv' +
      'qCkrBg'
    Params = <>
    RaiseExceptionOn500 = False
    SynchronizedEvents = False
    Left = 380
    Top = 50
  end
  object RESTRequest8: TRESTRequest
    Client = RESTClient8
    Params = <>
    Response = RESTResponse8
    SynchronizedEvents = False
    Left = 380
    Top = 100
  end
  object RESTResponse8: TRESTResponse
    ContentType = 'application/json'
    Left = 380
    Top = 170
  end
  object RESTResponseDataSetAdapter8: TRESTResponseDataSetAdapter
    Active = True
    Dataset = FDMemTable8
    FieldDefs = <>
    Response = RESTResponse8
    Left = 380
    Top = 300
  end
  object FDMemTable8: TFDMemTable
    Active = True
    FieldDefs = <
      item
        Name = 'JSONNull'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'assunto'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'convidado'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'data'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'descricao'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'id'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'statusx'
        DataType = ftWideString
        Size = 255
      end
      item
        Name = 'unidade'
        DataType = ftWideString
        Size = 255
      end>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired]
    UpdateOptions.CheckRequired = False
    StoreDefs = True
    Left = 380
    Top = 230
    object FDMemTable8assunto: TWideStringField
      FieldName = 'assunto'
      Size = 255
    end
    object FDMemTable8convidado: TWideStringField
      FieldName = 'convidado'
      Size = 255
    end
    object FDMemTable8data: TWideStringField
      FieldName = 'data'
      Size = 255
    end
    object FDMemTable8descricao: TWideStringField
      FieldName = 'descricao'
      Size = 255
    end
    object FDMemTable8id: TWideStringField
      FieldName = 'id'
      Size = 255
    end
    object FDMemTable8statusx: TWideStringField
      FieldName = 'statusx'
      Size = 255
    end
    object FDMemTable8unidade: TWideStringField
      FieldName = 'unidade'
      Size = 255
    end
  end
end
