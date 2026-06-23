import 'package:flutter/material.dart';
import '../models/humor.dart';

class MensagemHumor extends StatelessWidget {
  final Humor? humor;
  final bool visivel;

  const MensagemHumor({super.key, required this.humor, required this.visivel});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: visivel ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeIn,
      child: humor == null
          ? const SizedBox.shrink()
          : Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: humor!.cor.withOpacity(0.35),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: humor!.corBotao.withOpacity(0.4)),
              ),
              child: Row(
                children: [
                  Icon(Icons.format_quote, color: humor!.corBotao, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      humor!.mensagem,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[800],
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
