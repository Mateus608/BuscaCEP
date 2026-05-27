class EnderecoModel {
  final String logradouro;
  final String bairro;
  final String cidade;
  final String estado;

  EnderecoModel({
    required this.logradouro,
    required this.bairro,
    required this.cidade,
    required this.estado
  });

  factory EnderecoModel.fromJson(Map<String, dynamic> json){
    return EnderecoModel(
      logradouro: json["logradouro"] ?? "",
      bairro: json["bairro"] ?? "",
      cidade: json["localidade"] ?? "",
      estado: json["estado"] ?? "",
    );
  }

}