import 'package:flutter/material.dart';

// LOGIN
class LoginPage extends StatefulWidget {
  final VoidCallback onThemeToggle; // Recebe a função do MyApp
  const LoginPage({super.key, required this.onThemeToggle});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // controladores dos campos
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  bool carregando = false;
  String? erro;

  // FUNÇÃO DE LOGIN
  Future<void> fazerLogin() async {
    setState(() {
      carregando = true;
      erro = null;
    });

    // simula chamada API
    await Future.delayed(const Duration(seconds: 2));

    // CORREÇÃO DO ERRO AQUI
    if (!mounted) return;

    // validação fake
    if (emailController.text == "admin@gmail.com" &&
        senhaController.text == "1234") {
      setState(() {
        carregando = false;
      });

      // mensagem de sucesso
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login realizado com sucesso!")),
      );

      //  NAVEGA PARA HOME
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(onThemeToggle: widget.onThemeToggle),
        ),
      );
    } else {
      setState(() {
        carregando = false;
        erro = "Email ou senha inválidos";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Remove backgroundColor fixo para deixar o tema controlar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
              color: Colors.blueAccent,
            ),
            onPressed:
                widget.onThemeToggle, // Chama a função que criamos no MyApp
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ALTERAÇÃO: Logo e fundo com transparência no modo noite
                Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.light
                        ? Colors.transparent
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Opacity(
                    opacity: Theme.of(context).brightness == Brightness.light
                        ? 1.0
                        : 0.8,
                    child: Image.asset(
                      'assets/logo_wr_somente.png',
                      height: 150,
                    ),
                  ),
                ),

                const SizedBox(height: 20), // Espaço entre o logo e o texto

                const Text(
                  "Bem-vindo de Volta! Por favor, faça login para continuar.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 4, 2, 65),
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                // EMAIL
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Email",
                    labelText: "Email",
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Theme.of(context).brightness == Brightness.light
                            ? Colors.grey[300]!
                            : const Color(0xFF1E90FF),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.blueAccent,
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // SENHA
                TextField(
                  controller: senhaController,
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Password",
                    labelText: "Password",
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Theme.of(context).brightness == Brightness.light
                            ? Colors.grey[300]!
                            : const Color(0xFF1E90FF),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Colors.blueAccent,
                        width: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // FORGOT PASSWORD
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(color: Colors.blueAccent, fontSize: 12),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                if (erro != null)
                  Text(erro!, style: const TextStyle(color: Colors.red)),

                const SizedBox(height: 20),

                // BOTÃO OU LOADING
                if (carregando)
                  const CircularProgressIndicator()
                else
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: fazerLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Login",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),

                const SizedBox(height: 15),

                // SIGN UP TEXT
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Sign up",
                        style: TextStyle(color: Colors.blueAccent),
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
}

class HomePage extends StatelessWidget {
  final VoidCallback onThemeToggle; // Recebe a função do MyApp
  const HomePage({super.key, required this.onThemeToggle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        backgroundColor: Colors
            .blueAccent, // ALTERAÇÃO: Cor da barra para combinar com o logo
        actions: [
          IconButton(
            icon: Icon(
              Theme.of(context).brightness == Brightness.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
              color: Colors.white,
            ),
            onPressed: onThemeToggle, // Chama a função de toggle
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ALTERAÇÃO: Logo e fundo com transparência no modo noite
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.transparent
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.all(15),
              child: Opacity(
                opacity: Theme.of(context).brightness == Brightness.light
                    ? 1.0
                    : 0.8,
                child: Image.asset('assets/logo_wr_somente.png', height: 500),
              ),
            ),

            const SizedBox(height: 20),

            const Text("Você está logado! 🎉", style: TextStyle(fontSize: 22)),

            const SizedBox(height: 20),

            // BOTÃO SAIR
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        LoginPage(onThemeToggle: onThemeToggle),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.blueAccent,
              ),
              child: const Text("Sair"),
            ),
          ],
        ),
      ),
    );
  }
}
