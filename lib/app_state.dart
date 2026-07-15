import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _ClienteID = await secureStorage.getInt('ff_ClienteID') ?? _ClienteID;
    });
    await _safeInitAsync(() async {
      _NomeCliente =
          await secureStorage.getString('ff_NomeCliente') ?? _NomeCliente;
    });
    await _safeInitAsync(() async {
      _emailCliente =
          await secureStorage.getString('ff_emailCliente') ?? _emailCliente;
    });
    await _safeInitAsync(() async {
      _Logradouro =
          await secureStorage.getString('ff_Logradouro') ?? _Logradouro;
    });
    await _safeInitAsync(() async {
      _numero = await secureStorage.getString('ff_numero') ?? _numero;
    });
    await _safeInitAsync(() async {
      _bairro = await secureStorage.getString('ff_bairro') ?? _bairro;
    });
    await _safeInitAsync(() async {
      _UF = await secureStorage.getString('ff_UF') ?? _UF;
    });
    await _safeInitAsync(() async {
      _Cidade = await secureStorage.getString('ff_Cidade') ?? _Cidade;
    });
    await _safeInitAsync(() async {
      _tokenCard = await secureStorage.getString('ff_tokenCard') ?? _tokenCard;
    });
    await _safeInitAsync(() async {
      _bandeiraCard =
          await secureStorage.getString('ff_bandeiraCard') ?? _bandeiraCard;
    });
    await _safeInitAsync(() async {
      _quatrodigitosCard =
          await secureStorage.getString('ff_quatrodigitosCard') ??
              _quatrodigitosCard;
    });
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_numb') != null) {
        try {
          final serializedData =
              await secureStorage.getString('ff_numb') ?? '{}';
          _numb = SubStruct.fromSerializableMap(jsonDecode(serializedData));
        } catch (e) {
          print("Can't decode persisted data type. Error: $e.");
        }
      }
    });
    await _safeInitAsync(() async {
      _totalCarrinho =
          await secureStorage.getDouble('ff_totalCarrinho') ?? _totalCarrinho;
    });
    await _safeInitAsync(() async {
      _Pedidos = (await secureStorage.getStringList('ff_Pedidos'))?.map((x) {
            try {
              return jsonDecode(x);
            } catch (e) {
              print("Can't decode persisted json. Error: $e.");
              return {};
            }
          }).toList() ??
          _Pedidos;
    });
    await _safeInitAsync(() async {
      _imagem = await secureStorage.getString('ff_imagem') ?? _imagem;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  int _ClienteID = 0;
  int get ClienteID => _ClienteID;
  set ClienteID(int value) {
    _ClienteID = value;
    secureStorage.setInt('ff_ClienteID', value);
  }

  void deleteClienteID() {
    secureStorage.delete(key: 'ff_ClienteID');
  }

  String _NomeCliente = '';
  String get NomeCliente => _NomeCliente;
  set NomeCliente(String value) {
    _NomeCliente = value;
    secureStorage.setString('ff_NomeCliente', value);
  }

  void deleteNomeCliente() {
    secureStorage.delete(key: 'ff_NomeCliente');
  }

  String _emailCliente = '';
  String get emailCliente => _emailCliente;
  set emailCliente(String value) {
    _emailCliente = value;
    secureStorage.setString('ff_emailCliente', value);
  }

  void deleteEmailCliente() {
    secureStorage.delete(key: 'ff_emailCliente');
  }

  String _Logradouro = '';
  String get Logradouro => _Logradouro;
  set Logradouro(String value) {
    _Logradouro = value;
    secureStorage.setString('ff_Logradouro', value);
  }

  void deleteLogradouro() {
    secureStorage.delete(key: 'ff_Logradouro');
  }

  String _numero = '';
  String get numero => _numero;
  set numero(String value) {
    _numero = value;
    secureStorage.setString('ff_numero', value);
  }

  void deleteNumero() {
    secureStorage.delete(key: 'ff_numero');
  }

  String _bairro = '';
  String get bairro => _bairro;
  set bairro(String value) {
    _bairro = value;
    secureStorage.setString('ff_bairro', value);
  }

  void deleteBairro() {
    secureStorage.delete(key: 'ff_bairro');
  }

  String _UF = '';
  String get UF => _UF;
  set UF(String value) {
    _UF = value;
    secureStorage.setString('ff_UF', value);
  }

  void deleteUF() {
    secureStorage.delete(key: 'ff_UF');
  }

  String _Cidade = '';
  String get Cidade => _Cidade;
  set Cidade(String value) {
    _Cidade = value;
    secureStorage.setString('ff_Cidade', value);
  }

  void deleteCidade() {
    secureStorage.delete(key: 'ff_Cidade');
  }

  List<dynamic> _Carrinho = [];
  List<dynamic> get Carrinho => _Carrinho;
  set Carrinho(List<dynamic> value) {
    _Carrinho = value;
  }

  void addToCarrinho(dynamic value) {
    Carrinho.add(value);
  }

  void removeFromCarrinho(dynamic value) {
    Carrinho.remove(value);
  }

  void removeAtIndexFromCarrinho(int index) {
    Carrinho.removeAt(index);
  }

  void updateCarrinhoAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    Carrinho[index] = updateFn(_Carrinho[index]);
  }

  void insertAtIndexInCarrinho(int index, dynamic value) {
    Carrinho.insert(index, value);
  }

  String _tokenCard = '';
  String get tokenCard => _tokenCard;
  set tokenCard(String value) {
    _tokenCard = value;
    secureStorage.setString('ff_tokenCard', value);
  }

  void deleteTokenCard() {
    secureStorage.delete(key: 'ff_tokenCard');
  }

  String _bandeiraCard = '';
  String get bandeiraCard => _bandeiraCard;
  set bandeiraCard(String value) {
    _bandeiraCard = value;
    secureStorage.setString('ff_bandeiraCard', value);
  }

  void deleteBandeiraCard() {
    secureStorage.delete(key: 'ff_bandeiraCard');
  }

  String _quatrodigitosCard = '';
  String get quatrodigitosCard => _quatrodigitosCard;
  set quatrodigitosCard(String value) {
    _quatrodigitosCard = value;
    secureStorage.setString('ff_quatrodigitosCard', value);
  }

  void deleteQuatrodigitosCard() {
    secureStorage.delete(key: 'ff_quatrodigitosCard');
  }

  String _idpaymentTemporario = '';
  String get idpaymentTemporario => _idpaymentTemporario;
  set idpaymentTemporario(String value) {
    _idpaymentTemporario = value;
  }

  int _idpedidoTemporario = 0;
  int get idpedidoTemporario => _idpedidoTemporario;
  set idpedidoTemporario(int value) {
    _idpedidoTemporario = value;
  }

  String _tokenTemporario = '';
  String get tokenTemporario => _tokenTemporario;
  set tokenTemporario(String value) {
    _tokenTemporario = value;
  }

  SubStruct _numb = SubStruct();
  SubStruct get numb => _numb;
  set numb(SubStruct value) {
    _numb = value;
    secureStorage.setString('ff_numb', value.serialize());
  }

  void deleteNumb() {
    secureStorage.delete(key: 'ff_numb');
  }

  void updateNumbStruct(Function(SubStruct) updateFn) {
    updateFn(_numb);
    secureStorage.setString('ff_numb', _numb.serialize());
  }

  double _totalCarrinho = 0.0;
  double get totalCarrinho => _totalCarrinho;
  set totalCarrinho(double value) {
    _totalCarrinho = value;
    secureStorage.setDouble('ff_totalCarrinho', value);
  }

  void deleteTotalCarrinho() {
    secureStorage.delete(key: 'ff_totalCarrinho');
  }

  List<dynamic> _Pedidos = [];
  List<dynamic> get Pedidos => _Pedidos;
  set Pedidos(List<dynamic> value) {
    _Pedidos = value;
    secureStorage.setStringList(
        'ff_Pedidos', value.map((x) => jsonEncode(x)).toList());
  }

  void deletePedidos() {
    secureStorage.delete(key: 'ff_Pedidos');
  }

  void addToPedidos(dynamic value) {
    Pedidos.add(value);
    secureStorage.setStringList(
        'ff_Pedidos', _Pedidos.map((x) => jsonEncode(x)).toList());
  }

  void removeFromPedidos(dynamic value) {
    Pedidos.remove(value);
    secureStorage.setStringList(
        'ff_Pedidos', _Pedidos.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromPedidos(int index) {
    Pedidos.removeAt(index);
    secureStorage.setStringList(
        'ff_Pedidos', _Pedidos.map((x) => jsonEncode(x)).toList());
  }

  void updatePedidosAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    Pedidos[index] = updateFn(_Pedidos[index]);
    secureStorage.setStringList(
        'ff_Pedidos', _Pedidos.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInPedidos(int index, dynamic value) {
    Pedidos.insert(index, value);
    secureStorage.setStringList(
        'ff_Pedidos', _Pedidos.map((x) => jsonEncode(x)).toList());
  }

  int _qtdCarrinho = 0;
  int get qtdCarrinho => _qtdCarrinho;
  set qtdCarrinho(int value) {
    _qtdCarrinho = value;
  }

  String _imagem = '';
  String get imagem => _imagem;
  set imagem(String value) {
    _imagem = value;
    secureStorage.setString('ff_imagem', value);
  }

  void deleteImagem() {
    secureStorage.delete(key: 'ff_imagem');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
