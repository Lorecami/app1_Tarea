import 'package:flutter/material.dart';

class FormularioPage extends StatefulWidget {
  const FormularioPage({super.key});

  @override
  State<FormularioPage> createState() => _FormularioPageState();
}

class _FormularioPageState extends State<FormularioPage> {
  String _genero = 'Femenino';
  String _provincia = 'Azuay';

  final List<String> _provincias = [
    'Azuay',
    'Bolívar',
    'Cañar',
    'Carchi',
    'Chimborazo',
    'Cotopaxi',
    'El Oro',
    'Esmeraldas',
    'Galápagos',
    'Guayas',
    'Imbabura',
    'Loja',
    'Los Ríos',
    'Manabí',
    'Morona Santiago',
    'Napo',
    'Orellana',
    'Pastaza',
    'Pichincha',
    'Santa Elena',
    'Santo Domingo de los Tsáchilas',
    'Sucumbíos',
    'Tungurahua',
    'Zamora Chinchipe'
  ];

  final Color fondo = const Color(0xFFFCE4EC);
  final Color rosadoPastel = const Color(0xFFF8BBD0);
  final Color moradoPastel = const Color(0xFFD1C4E9);
  final Color lila = const Color(0xFFB39DDB);
  final Color moradoOscuro = const Color(0xFF7E57C2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondo,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: moradoOscuro,
        title: const Text(
          "Registro de Usuario",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            width: 700,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.15),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// TITULO
                Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.person_add_alt_1_rounded,
                        size: 70,
                        color: moradoOscuro,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Formulario de Registro",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: moradoOscuro,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "Complete los datos solicitados",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// FILA 1
                Row(
                  children: [
                    Expanded(child: _campoTexto("N° Control")),
                    const SizedBox(width: 15),
                    Expanded(child: _campoTexto("Cédula")),
                    const SizedBox(width: 15),

                    ElevatedButton.icon(
                      icon: const Icon(Icons.verified),
                      label: const Text("Validar"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: moradoOscuro,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: moradoOscuro,
                            content: const Text("Cédula validada"),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// FILA 2
                Row(
                  children: [
                    Expanded(child: _campoTexto("Nombre(s)")),
                    const SizedBox(width: 15),
                    Expanded(child: _campoTexto("Usuario")),
                  ],
                ),

                const SizedBox(height: 20),

                /// FILA 3
                Row(
                  children: [
                    Expanded(child: _campoTexto("Apellido Paterno")),
                    const SizedBox(width: 15),

                    Expanded(
                      child: TextField(
                        obscureText: true,
                        decoration: _decoracionCampo(
                          "Contraseña",
                          Icons.lock_outline,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                /// FILA 4
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _campoTexto("Apellido Materno")),
                    const SizedBox(width: 20),

                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: moradoPastel.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Text(
                              "Género",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: moradoOscuro,
                                fontSize: 16,
                              ),
                            ),

                            RadioListTile(
                              activeColor: moradoOscuro,
                              title: const Text("Femenino"),
                              value: "Femenino",
                              groupValue: _genero,
                              onChanged: (value) {
                                setState(() {
                                  _genero = value!;
                                });
                              },
                            ),

                            RadioListTile(
                              activeColor: moradoOscuro,
                              title: const Text("Masculino"),
                              value: "Masculino",
                              groupValue: _genero,
                              onChanged: (value) {
                                setState(() {
                                  _genero = value!;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                /// FECHA
                Text(
                  "Fecha de nacimiento",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: moradoOscuro,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: "1",
                        decoration:
                            _decoracionCampo("Día", Icons.calendar_today),
                        items: List.generate(
                          31,
                          (i) => (i + 1).toString(),
                        )
                            .map(
                              (dia) => DropdownMenuItem(
                                value: dia,
                                child: Text(dia),
                              ),
                            )
                            .toList(),
                        onChanged: (_) {},
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: "Enero",
                        decoration:
                            _decoracionCampo("Mes", Icons.date_range),
                        items: [
                          'Enero',
                          'Febrero',
                          'Marzo',
                          'Abril',
                          'Mayo',
                          'Junio',
                          'Julio',
                          'Agosto',
                          'Septiembre',
                          'Octubre',
                          'Noviembre',
                          'Diciembre'
                        ]
                            .map(
                              (mes) => DropdownMenuItem(
                                value: mes,
                                child: Text(mes),
                              ),
                            )
                            .toList(),
                        onChanged: (_) {},
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: "2000",
                        decoration:
                            _decoracionCampo("Año", Icons.event),
                        items: List.generate(
                          80,
                          (i) => (1950 + i).toString(),
                        )
                            .map(
                              (anio) => DropdownMenuItem(
                                value: anio,
                                child: Text(anio),
                              ),
                            )
                            .toList(),
                        onChanged: (_) {},
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                /// PROVINCIA
                Text(
                  "Provincia",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: moradoOscuro,
                  ),
                ),

                const SizedBox(height: 10),

                DropdownButtonFormField<String>(
                  value: _provincia,
                  decoration:
                      _decoracionCampo("Seleccione", Icons.location_on),
                  items: _provincias.map((String valor) {
                    return DropdownMenuItem<String>(
                      value: valor,
                      child: Text(valor),
                    );
                  }).toList(),
                  onChanged: (nuevo) {
                    setState(() {
                      _provincia = nuevo!;
                    });
                  },
                ),

                const SizedBox(height: 35),

                /// BOTONES
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    ElevatedButton.icon(
                      icon: const Icon(Icons.save),
                      label: const Text("Guardar"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: moradoOscuro,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: moradoOscuro,
                            content: const Text("Datos guardados"),
                          ),
                        );
                      },
                    ),

                    const SizedBox(width: 20),

                    ElevatedButton.icon(
                      icon: const Icon(Icons.exit_to_app),
                      label: const Text("Salir"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: rosadoPastel,
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 18,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// CAMPOS REUTILIZABLES
  Widget _campoTexto(String label) {
    return TextField(
      decoration: _decoracionCampo(label, Icons.edit),
    );
  }

  /// DECORACIÓN
  InputDecoration _decoracionCampo(String texto, IconData icono) {
    return InputDecoration(
      labelText: texto,

      prefixIcon: Icon(
        icono,
        color: moradoOscuro,
      ),

      filled: true,
      fillColor: moradoPastel.withOpacity(0.2),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: lila,
          width: 1.5,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: moradoOscuro,
          width: 2,
        ),
      ),
    );
  }
}