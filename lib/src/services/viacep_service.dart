import 'dart:convert';

import 'package:app_buscacep/src/models/endereco_model.dart';
import 'package:http/http.dart' as http;

class ViacepService {
  static Future<EnderecoModel?> buscaCep(String cep) async {
    try {
      final response = await http.get(
        Uri.parse("https://viacep.com.br/ws/$cep/json/")
      );
      final dados = jsonDecode(response.body);
      return EnderecoModel.fromJson(dados);
    } catch (e) {
      return null;
    }
  }
}