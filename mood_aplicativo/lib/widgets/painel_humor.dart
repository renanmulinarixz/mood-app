import 'package:flutter/material.dart';
import '../models/humor.dart';

class PainelHumor extends StatelessWidget {
  final Humor? humor;

  const PainelHumor({super.key, required this.humor});

  @override
  Widget build(BuildContext context) {
    final cor = humor?.cor ?? const Color(0xFFF5F5F5);
    final tamanho = humor?.tamanho ?? 180.0;
    final radius = humor?.borderRadius ?? 24.0;
    final icone = humor?.icone ?? Icons.mood;
    final texto = humor?.texto ?? 'Como você está hoje?';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.elasticOut,
      width: tamanho,
      height: tamanho,
      decoration: BoxDecoration(
        color: cor,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: cor.withOpacity(0.6),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icone, size: 56, color: Colors.black54),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              texto,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
