import 'dart:convert';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class ApiCadastroUserCall {
  static Future<ApiCallResponse> call({
    String? cNome = '',
    String? cEmail = '',
    String? cSenha = '',
    String? cNumero = '',
  }) async {
    final ffApiRequestBody = '''
{
  "nome": "${escapeStringForJson(cNome)}",
  "email": "${escapeStringForJson(cEmail)}",
  "senha": "${escapeStringForJson(cSenha)}",
  "numero": "${escapeStringForJson(cNumero)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ApiCadastroUser',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/auth/signup',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? idUser(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.api1.id''',
      ));
  static String? token(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
}

class ApiCadasEnderCall {
  static Future<ApiCallResponse> call({
    String? cLongradouro = '',
    String? cNumero = '',
    String? cComplemento = '',
    String? cBairro = '',
    String? cReferencia = '',
    String? cep = '',
    int? clienteId,
  }) async {
    final ffApiRequestBody = '''
{
  "cep_end": "${escapeStringForJson(cep)}",
  "logradouro": "${escapeStringForJson(cLongradouro)}",
  "numero": "${escapeStringForJson(cNumero)}",
  "complemento": "${escapeStringForJson(cComplemento)}",
  "bairro": "${escapeStringForJson(cBairro)}",
  "referencia": "${escapeStringForJson(cReferencia)}",
  "padrao": "1",
  "cliente_id": ${clienteId}
 
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ApiCadasEnder',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:bQLUlOV-/endereco',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.result1.id''',
      ));
}

class OtpCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? code = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'OTP',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/auth/email',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'email': email,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].email''',
      ));
  static String? code(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].verification_code''',
      ));
}

class ApiCadasCLIENTECall {
  static Future<ApiCallResponse> call({
    String? celular = '',
    String? cpf = '',
    String? userId = '',
    String? nome = '',
  }) async {
    final ffApiRequestBody = '''
{
  "nome": "${escapeStringForJson(nome)}",
  "celular": "${escapeStringForJson(celular)}",
  "cpf": "${escapeStringForJson(cpf)}",
  "user_id": "${escapeStringForJson(userId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ApiCadasCLIENTE',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:bQLUlOV-/cliente',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? idCliente(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
}

class AtualizarSTATUSclienteCall {
  static Future<ApiCallResponse> call({
    String? status = '',
    String? id = '',
  }) async {
    final ffApiRequestBody = '''
{
  "cliente_id": "${escapeStringForJson(id)}",
  "status_cliente_id": 2
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AtualizarSTATUScliente',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:bQLUlOV-/cliente/{cliente_id}',
      callType: ApiCallType.PATCH,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class LoginCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? senha = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": "${escapeStringForJson(email)}",
  "password": "${escapeStringForJson(senha)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'login',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/auth/login',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? token(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
  static String? erro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
  static int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.id''',
      ));
  static String? nome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.nome''',
      ));
  static String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.email''',
      ));
}

class AuthmeCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'authme',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/auth/me',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ReenvioDeEmailCall {
  static Future<ApiCallResponse> call({
    String? emailR = '',
  }) async {
    final ffApiRequestBody = '''
{
"email":"${escapeStringForJson(emailR)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ReenvioDeEmail',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/ReenvioEmail',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CardapioCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'CARDAPIO',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:bQLUlOV-/produto',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? nomeCardapio(dynamic response) => (getJsonField(
        response,
        r'''$[:].nome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? descricaoCardapio(dynamic response) => (getJsonField(
        response,
        r'''$[:].descricao''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<double>? precoCardapio(dynamic response) => (getJsonField(
        response,
        r'''$[:].preco''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<double>(x))
          .withoutNulls
          .toList();
  static List<int>? idCardapio(dynamic response) => (getJsonField(
        response,
        r'''$[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? urlImagem(dynamic response) => (getJsonField(
        response,
        r'''$[:].url_imagem''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? prato(dynamic response) => (getJsonField(
        response,
        r'''$[:].categoria_produto''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class PedidoCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'PEDIDO',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:bQLUlOV-/pedido',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CarrinhoCall {
  static Future<ApiCallResponse> call({
    int? clienteId,
    int? produtoId,
    int? quantidade = 1,
  }) async {
    final ffApiRequestBody = '''
{
  "produto_id": ${produtoId},
  "cliente_id": ${clienteId},
  "quantidade": ${quantidade}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Carrinho',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:L_jDbGgQ/pedido_carrinho',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RetornoCarrinhosCall {
  static Future<ApiCallResponse> call({
    int? clienteId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'RetornoCarrinhos',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:L_jDbGgQ/retorne_pedidos_carrinho',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'cliente_id': clienteId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? nomePrato(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.produtio[:].nome''',
      ));
  static String? descPRato(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.produtio[:].descricao''',
      ));
  static String? urlPRato(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.produtio[:].url_imagem''',
      ));
  static double? totalPEDIDO(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.PEDIDO1.total''',
      ));
  static int? totalQTD(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.RETORN.ITEM_qtd1''',
      ));
  static int? clienteid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.PEDIDO1.cliente_id''',
      ));
  static int? pedidoid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.PEDIDO_ID''',
      ));
  static double? subtotal(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.item1.subtotal''',
      ));
  static double? valorUnitPrato(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.item1.valor_unit''',
      ));
  static int? itemprodutoid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.item1.produto_id''',
      ));
}

class RetornoEnderecoPadraoCall {
  static Future<ApiCallResponse> call({
    int? clienteId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'RetornoEnderecoPadrao',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/EnderecoPadrao',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'cliente_id': clienteId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? logradouro(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].logradouro''',
      ));
  static String? numero(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].numero''',
      ));
  static String? bairro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].bairro''',
      ));
  static String? cep(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:]._cep.cep''',
      ));
  static String? uf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:]._cep.uf''',
      ));
  static String? cidade(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:]._cep.cidade''',
      ));
}

class RetornarEnderecosNaoPadraoCall {
  static Future<ApiCallResponse> call({
    int? clienteId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'RetornarEnderecosNaoPadrao',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/RetornarEnderecosNaoPadrao',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'cliente_id': clienteId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? logradouro(dynamic response) => (getJsonField(
        response,
        r'''$[:].longradouro''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? numero(dynamic response) => (getJsonField(
        response,
        r'''$[:].numero''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? bairro(dynamic response) => (getJsonField(
        response,
        r'''$[:].bairro''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? uf(dynamic response) => (getJsonField(
        response,
        r'''$[:]._cep.uf''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? cidade(dynamic response) => (getJsonField(
        response,
        r'''$[:]._cep.cidade''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? cep(dynamic response) => (getJsonField(
        response,
        r'''$[:]._cep.cep''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class MarcarEnderecoPadraoCall {
  static Future<ApiCallResponse> call({
    int? enderecoId,
  }) async {
    final ffApiRequestBody = '''
{
"endereco_id": ${enderecoId}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'MarcarEnderecoPadrao',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:zh4DA7Of/marcarEnderecoPadrao',
      callType: ApiCallType.PATCH,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ReturnIdCall {
  static Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ReturnId',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/returnClienteId',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'user_id': userId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].id''',
      ));
}

class ViaCEPCall {
  static Future<ApiCallResponse> call({
    String? cep = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ViaCEP',
      apiUrl: 'viacep.com.br/ws/${cep}/json/',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? cep(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cep''',
      ));
  static String? logradouro(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.logradouro''',
      ));
  static String? bairro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.bairro''',
      ));
  static String? localidade(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.localidade''',
      ));
  static String? uf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uf''',
      ));
}

class RetornoENDERECOCall {
  static Future<ApiCallResponse> call({
    int? clienteId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'RetornoENDERECO',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:bQLUlOV-/endereco',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'cliente_id': clienteId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? bairro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.bairro''',
      ));
  static String? referencia(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.referencia''',
      ));
  static String? cep(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$._cep.cep''',
      ));
  static String? uf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$._cep.uf''',
      ));
  static String? cidadde(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$._cep.cidade''',
      ));
  static String? numero(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.numero''',
      ));
  static String? complemento(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.complemento''',
      ));
  static String? logradouro(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.logradouro''',
      ));
}

class RetornoApiPratosPrincipaisCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'RetornoApiPratosPrincipais',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/RetornoPratosPrincipais',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? nome(dynamic response) => (getJsonField(
        response,
        r'''$[:].nome''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? descricao(dynamic response) => (getJsonField(
        response,
        r'''$[:].descricao''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? url(dynamic response) => (getJsonField(
        response,
        r'''$[:].url_imagem''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<double>? preco(dynamic response) => (getJsonField(
        response,
        r'''$[:].preco''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<double>(x))
          .withoutNulls
          .toList();
}

class RetornoBebidasCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'RetornoBebidas',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:yNjbB5PN/RetornoBebida',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CadasatroClienteASAASCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final ffApiRequestBody = '''
{
  "authtoken": "${escapeStringForJson(token)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'CadasatroClienteASAAS',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:KYD_JUDn/criarclienteasaas',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? costumer(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.api2.result.id''',
      ));
}

class ToknzCartaoCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? nomeTitular = '',
    String? numerocartao = '',
    String? mesExp = '',
    String? anoExp = '',
    String? ccv = '',
  }) async {
    final ffApiRequestBody = '''
{
  "creditCardHolderName": "${escapeStringForJson(nomeTitular)}",
  "creditCardNumber": "${escapeStringForJson(numerocartao)}",
  "creditCardExpiryMonth": "${escapeStringForJson(mesExp)}",
  "creditCardExpiryYear": "${escapeStringForJson(anoExp)}",
  "creditCardCcv": "${escapeStringForJson(ccv)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'toknzCartao',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:KYD_JUDn/toknzcartao',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? ultimosDigitos(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.api1.creditCardNumber''',
      ));
  static String? bandeira(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.api1.creditCardBrand''',
      ));
  static String? tokenCard(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.api1.creditCardToken''',
      ));
}

class CriarCobrancaCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? valor = '',
    String? dataVenc = '',
  }) async {
    final ffApiRequestBody = '''
{
  "tipo": "UNDEFINED",
  "valor": "${escapeStringForJson(valor)}",
  "datavenc": "${escapeStringForJson(dataVenc)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'criarCobranca',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:KYD_JUDn/criarcobrancao',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? id(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.api1.response.result.id''',
      ));
}

class PagcobrancacartaocredCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? idCobranca = 'pay_ixgevu7fiyaacd9z',
    int? idPedido,
  }) async {
    final ffApiRequestBody = '''
{
  "idcobrancao": "${escapeStringForJson(idCobranca)}",
  "id_pedido": ${idPedido}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'pagcobrancacartaocred',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:KYD_JUDn/pagcobrancacartaocred',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeletarProdutoCall {
  static Future<ApiCallResponse> call({
    int? produtoId,
    String? clienteId = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'DeletarProduto',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:L_jDbGgQ/item',
      callType: ApiCallType.DELETE,
      headers: {},
      params: {
        'produto_id': produtoId,
        'cliente_id': clienteId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
