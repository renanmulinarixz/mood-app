import 'package:flutter/material.dart';
import '../models/humor.dart';

class BotoesHumor extends StatelessWidget {
  final Humor? humorSelecionado;
  final void Function(Humor) aoSelecionar;

  const BotoesHumor({
    super.key,
    required this.humorSelecionado,
    required this.aoSelecionar,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: humores.map((h) {
        final selecionado = humorSelecionado?.nome == h.nome;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: selecionado ? h.corBotao : Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: h.corBotao, width: 2),
            boxShadow: selecionado
                ? [BoxShadow(color: h.corBotao.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))]
                : [],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () => aoSelecionar(h),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(h.emoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 6),
                  Text(
                    h.nome,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: selecionado ? Colors.white : h.corBotao,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
