import 'package:flutter/material.dart';

class MyHomePageVentanaLogin extends StatefulWidget {
  const MyHomePageVentanaLogin({super.key});

  @override
  State<MyHomePageVentanaLogin> createState() => _MyHomePageVentanaLoginState();
}

class _MyHomePageVentanaLoginState extends State<MyHomePageVentanaLogin> {
  String correo = "";
  String clave = "";

  final String correoValido = "admin@ug.edu.ec";
  final String claveValida = "admin123";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/fondo_login.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          padding: EdgeInsets.all(25),
          margin: EdgeInsets.symmetric(horizontal: 40, vertical: 150),
          decoration: BoxDecoration(
            color: const Color.fromARGB(177, 252, 253, 254),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: const Color.fromARGB(0, 246, 246, 250),
                blurRadius: 10,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person,
                  size: 100,
                  color: const Color.fromARGB(255, 46, 130, 221),
                ),
                Text(
                  "Gabriela Solange Gonzalez Román",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 12, 41, 71),
                  ),
                ),
                Text(
                  "Dominica Lilibeth Torres Bohorquez",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 12, 41, 71),
                  ),
                ),
                Text(
                  "Eduardo Emanuel Chavez Miranda",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 12, 41, 71),
                  ),
                ),
                Text(
                  "Leandro René Palacios Moriel",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 12, 41, 71),
                  ),
                ),
                Text(
                  "Emerson Ariel Noboa Chipre",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 12, 41, 71),
                  ),
                ),
                Text(
                  "Grupo 4",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                ),
                SizedBox(height: 30),
                TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Correo electrónico",
                    icon: Icon(Icons.email_outlined, color: Colors.blue),
                  ),
                  onChanged: (value) {
                    correo = value;
                  },
                ),
                SizedBox(height: 15),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Contraseña",
                    icon: Icon(Icons.lock_outline, color: Colors.blue),
                  ),
                  onChanged: (value) {
                    clave = value;
                  },
                ),
                SizedBox(height: 25),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {
                          validaInicioSesion();
                        },
                        child: Text("Ingresar", style: TextStyle(fontSize: 16)),
                      ),
                    ),
                    SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            67,
                            201,
                            71,
                          ),
                          foregroundColor: const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ),
                          padding: EdgeInsets.symmetric(vertical: 12),
                          //side: BorderSide(color: Colors.green, width: 2),
                        ),
                        onPressed: () {
                          registrarUsuario();
                        },
                        child: Text(
                          "Registrar",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              //),
              //],
            ),
          ),
        ),
      ),
    );
  }

  void validaInicioSesion() {
    if (correo.isEmpty || clave.isEmpty) {
      print("Por favor, ingrese correo y contraseña");
      mostrarMensaje(context, "Por favor, ingrese correo y contraseña");
      return;
    }
    if (correo == correoValido && clave == claveValida) {
      print("Acceso concedido");
      mostrarMensaje(context, "Acceso concedido");
      Navigator.pushNamed(context, 'principal');
    } else {
      print("Correo o contraseña incorrectos");
      mostrarMensaje(
        context,
        "Acceso denegado: Correo o contraseña incorrectos",
      );
    }
  }

  void registrarUsuario() {
    print("Va a registrar un nuevo usuario...");
    Navigator.pushNamed(context, 'registro');
  }

  void mostrarMensaje(BuildContext context, String mensaje) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Mensaje"),
          content: Text(mensaje),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Aceptar"),
            ),
          ],
        );
      },
    );
  }
}
