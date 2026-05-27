import 'package:app_buscacep/src/services/viacep_service.dart';
import 'package:app_buscacep/src/widgets/textfield_widget.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final cepController = TextEditingController();

  final ruaController = TextEditingController();

  final bairroController = TextEditingController();

  final cidadeController = TextEditingController();

  final estadoController = TextEditingController();

  final numeroController = TextEditingController();

  final cepFocus = FocusNode();

  bool carregando = false;

  @override
  void initState() {
    super.initState();
    cepFocus.addListener(() {
      if (!cepFocus.hasFocus) {
        buscarCep();
      }
    });
  }

  Future<void> buscarCep() async {
    String cep = cepController.text;
    if (cep.isEmpty) return;
    setState(() {
      carregando = true;
    });
    final endereco = await ViacepService.buscaCep(cep);
    if (endereco != null) {
      ruaController.text = endereco.logradouro;
      bairroController.text = endereco.bairro;
      cidadeController.text = endereco.cidade;
      estadoController.text = endereco.estado;
    }
    setState(() {
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF4169E1),
        foregroundColor: Color(0xFFFFFFFF),
        centerTitle: true,
        title: const Text("Cadastro de Endereço"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            children: [
              TextfieldWidget(
                label: "CEP",
                controller: cepController,
                focusNode: cepFocus,
              ),
              carregando
                  ? const CircularProgressIndicator()
                  : Container(
                      child: Column(
                        children: [
                          TextfieldWidget(
                            label: "Rua",
                            controller: ruaController,
                          ),
                          TextfieldWidget(
                            label: "Bairro",
                            controller: bairroController,
                          ),
                          TextfieldWidget(
                            label: "Cidade",
                            controller: cidadeController,
                          ),
                          TextfieldWidget(
                            label: "Estado",
                            controller: estadoController,
                          ),
                          TextfieldWidget(
                            label: "Número",
                            controller: numeroController,
                          ),
                        ],
                      ),
                    ),

              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4169E1),
                    foregroundColor: const Color(0xFFFFFFFF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Cadastro Salvo"))
                    );
                  },
                  child: const Text("Salvar", style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
