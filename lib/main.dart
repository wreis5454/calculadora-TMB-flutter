import 'package:flutter/material.dart';
import 'dart:math';
import 'page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const LoginHome(),
    );
  }
}

class LoginHome extends StatefulWidget {
  const LoginHome({super.key});

  @override
  State<LoginHome> createState() => _LoginHomeState();
}

class _LoginHomeState extends State<LoginHome> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  void _toggleTheme() {
    // Função para toggle de tema (pode ser implementada depois)
  }

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2563EB), // blue-600
                  Color(0xFF1D4ED8), // blue-700
                  Color(0xFF1E293B), // slate-800
                ],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),

          // Particle Background
          const ParticleBackground(),

          // Content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo Container with Hover-like effect (using MouseRegion or just static for mobile)
                      const LogoContainer(),

                      const SizedBox(height: 32),

                      // Title
                      const AnimatedText(
                        text: "Calculadora TMB",
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        delay: Duration(milliseconds: 300),
                      ),

                      const SizedBox(height: 12),

                      // Subtitle
                      const AnimatedText(
                        text:
                            "Calcule sua Taxa Metabólica Basal e acompanhe sua evolução",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFFDBEAFE), // blue-100
                        ),
                        delay: Duration(milliseconds: 500),
                      ),

                      const SizedBox(height: 48),

                      // Button to navigate to Login
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  LoginPage(onThemeToggle: _toggleTheme),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF2563EB),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 48,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Começar",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LogoContainer extends StatefulWidget {
  const LogoContainer({super.key});

  @override
  State<LogoContainer> createState() => _LogoContainerState();
}

class _LogoContainerState extends State<LogoContainer> {
  // Controla o estado de hover do widget
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    // MouseRegion: Detecta quando o mouse entra/sai da área do widget
    return MouseRegion(
      // Quando o mouse entra, ativa o hover
      onEnter: (_) => setState(() => _isHovered = true),
      // Quando o mouse sai, desativa o hover
      onExit: (_) => setState(() => _isHovered = false),
      // AnimatedScale: Anima a escala do widget suavemente
      child: AnimatedScale(
        // Aumenta 5% quando em hover, volta ao normal quando não
        scale: _isHovered ? 1.05 : 1.0,
        // Duração da animação em milissegundos
        duration: const Duration(milliseconds: 300),
        // Tipo de animação (efeito elástico)
        curve: Curves.elasticOut,
        // Widget filho que será animado
        child: Container(
          // Espaço interno do container
          padding: const EdgeInsets.all(40),
          // Decoração visual do container
          decoration: _buildDecoration(),
          // Logo dentro do container
          child: Image.asset(
            'assets/logo_wr_somente.png',
            height: 80,
            width: 80,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  /// Constrói a decoração visual do container com cores, bordas e sombras
  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      // Cor de fundo branca com 95% de opacidade
      color: Colors.white.withOpacity(0.95),
      // Cantos arredondados com raio de 32
      borderRadius: BorderRadius.circular(32),
      // Borda azul do container
      border: _buildBorder(),
      // Sombra do container
      boxShadow: [_buildBoxShadow()],
    );
  }

  /// Constrói a borda do container
  Border _buildBorder() {
    return Border.all(
      // Cor azul com transparência de 30%
      color: Colors.blue.withOpacity(0.3),
      // Espessura da borda em pixels
      width: 4,
    );
  }

  /// Constrói a sombra do container
  BoxShadow _buildBoxShadow() {
    return BoxShadow(
      // Cor da sombra (preta com 25% de opacidade)
      color: Colors.black.withOpacity(0.25),
      // Quanto maior, mais suave a sombra
      blurRadius: 25,
      // Posição da sombra (10 pixels para baixo)
      offset: const Offset(0, 10),
    );
  }
}

class AnimatedText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration delay;
  final TextAlign? textAlign;

  const AnimatedText({
    super.key,
    required this.text,
    required this.style,
    required this.delay,
    this.textAlign,
  });

  @override
  State<AnimatedText> createState() => _AnimatedTextState();
}

class _AnimatedTextState extends State<AnimatedText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _opacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: Text(
        widget.text,
        style: widget.style,
        textAlign: widget.textAlign,
      ),
    );
  }
}

class ParticleBackground extends StatefulWidget {
  const ParticleBackground({super.key});

  @override
  State<ParticleBackground> createState() => _ParticleBackgroundState();
}

class _ParticleBackgroundState extends State<ParticleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> particles = List.generate(30, (index) => Particle());

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        for (var particle in particles) {
          particle.update();
        }
        return CustomPaint(
          painter: ParticlePainter(particles),
          size: Size.infinite,
        );
      },
    );
  }
}

class Particle {
  double x = Random().nextDouble();
  double y = Random().nextDouble();
  double size = Random().nextDouble() * 3 + 1;
  double speedX = (Random().nextDouble() - 0.5) * 0.002;
  double speedY = (Random().nextDouble() - 0.5) * 0.002;
  double opacity = Random().nextDouble() * 0.5 + 0.2;

  void update() {
    x += speedX;
    y += speedY;

    if (x < 0 || x > 1) speedX *= -1;
    if (y < 0 || y > 1) speedY *= -1;
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;

    for (var particle in particles) {
      paint.color = Colors.white.withOpacity(particle.opacity);
      canvas.drawCircle(
        Offset(particle.x * size.width, particle.y * size.height),
        particle.size,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
