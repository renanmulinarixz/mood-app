import 'package:flutter/material.dart';
import '../models/humor.dart';
import '../widgets/botoes_humor.dart';
import '../widgets/painel_humor.dart';
import '../widgets/mensagem_humor.dart';

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  Humor? _humorSelecionado;
  bool _mensagemVisivel = false;

  void _selecionarHumor(Humor humor) {
    setState(() {
      _humorSelecionado = humor;
      _mensagemVisivel = false; // some primeiro
    });

    // aparece suavemente após 200ms
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() => _mensagemVisivel = true);
      }
    });
  }

  Color get _corFundo {
    if (_humorSelecionado == null) return const Color(0xFFFAFAFA);
    return Color.lerp(_humorSelecionado!.cor, Colors.white, 0.75)!;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      color: _corFundo,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ── Cabeçalho ──────────────────────────────────────────────
                const Text(
                  'Mood App',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Escolha seu humor e veja a tela ganhar vida!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[600],
                  ),
                ),

                const SizedBox(height: 32),

                // ── Painel animado ──────────────────────────────────────────
                PainelHumor(humor: _humorSelecionado),

                const SizedBox(height: 32),

                // ── Botões de humor ─────────────────────────────────────────
                BotoesHumor(
                  humorSelecionado: _humorSelecionado,
                  aoSelecionar: _selecionarHumor,
                ),

                const SizedBox(height: 28),

                // ── Mensagem animada ────────────────────────────────────────
                MensagemHumor(
                  humor: _humorSelecionado,
                  visivel: _mensagemVisivel,
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
