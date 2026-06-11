import 'package:flutter/material.dart';

class MyHomePageVentanaRegistro extends StatefulWidget {
  const MyHomePageVentanaRegistro({super.key});

  @override
  State<MyHomePageVentanaRegistro> createState() =>
      _MyHomePageVentanaRegistroState();
}

class _MyHomePageVentanaRegistroState extends State<MyHomePageVentanaRegistro> {
  final _formKey = GlobalKey<FormState>();
  String nombre = "";
  String correo = "";
  String clave = "";
  String confirmarClave = "";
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
          padding: EdgeInsets.all(40),
          margin: EdgeInsets.symmetric(horizontal: 40, vertical: 100),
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
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.person,
                  size: 100,
                  color: const Color.fromARGB(255, 46, 130, 221),
                ),
                Text(
                  "Registro de Usuario",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 19, 81, 151),
                  ),
                ),
                SizedBox(height: 20),

                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Nombre completo",
                    icon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese su nombre';
                    }
                    return null;
                  },
                  onSaved: (value) => nombre = value!,
                ),
                SizedBox(height: 15),

                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Correo electrónico",
                    icon: Icon(Icons.email_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese su correo';
                    }
                    if (!value.contains('@')) {
                      return 'Ingrese un correo válido';
                    }
                    return null;
                  },
                  onSaved: (value) => correo = value!,
                ),
                SizedBox(height: 15),

                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Contraseña",
                    icon: Icon(Icons.lock_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingrese una contraseña';
                    }
                    if (value.length < 6) {
                      return 'La contraseña debe tener al menos 6 caracteres';
                    }
                    return null;
                  },
                  onSaved: (value) => clave = value!,
                ),
                SizedBox(height: 15),

                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Confirmar contraseña",
                    icon: Icon(Icons.lock_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor confirme su contraseña';
                    }
                    return null;
                  },
                  onSaved: (value) => confirmarClave = value!,
                ),
                SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 15),
                        ),
                        onPressed: () {
                          _registrarUsuario();
                        },
                        child: Text(
                          "Registrarse",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: 15),
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text("Cancelar", style: TextStyle(fontSize: 16)),
                      ),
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

  void _registrarUsuario() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      if (clave != confirmarClave) {
        mostrarMensaje("Error", "Las contraseñas no coinciden");
        return;
      }

      print("Nuevo usuario registrado:");
      print("Nombre: $nombre");
      print("Correo: $correo");
      print("Clave: $clave");

      mostrarMensaje("Éxito", "Usuario registrado correctamente");

      Future.delayed(Duration(seconds: 2), () {
        Navigator.pop(context);
      });
    }
  }

  void mostrarMensaje(String titulo, String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: titulo == "Error" ? Colors.red : Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }
}
