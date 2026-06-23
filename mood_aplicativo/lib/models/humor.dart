import 'package:flutter/material.dart';

class Humor {
  final String nome;
  final String emoji;
  final IconData icone;
  final Color cor;
  final Color corBotao;
  final String texto;
  final String mensagem;
  final double tamanho;
  final double borderRadius;

  const Humor({
    required this.nome,
    required this.emoji,
    required this.icone,
    required this.cor,
    required this.corBotao,
    required this.texto,
    required this.mensagem,
    required this.tamanho,
    required this.borderRadius,
  });
}

final List<Humor> humores = [
  Humor(
    nome: 'Feliz',
    emoji: '😄',
    icone: Icons.sentiment_very_satisfied,
    cor: const Color(0xFFFFF176),
    corBotao: const Color(0xFFF9A825),
    texto: 'Hoje estou feliz!',
    mensagem: 'Você escolheu o humor Feliz.\nQue bom ver essa energia positiva!',
    tamanho: 260,
    borderRadius: 80,
  ),
  Humor(
    nome: 'Triste',
    emoji: '😢',
    icone: Icons.sentiment_very_dissatisfied,
    cor: const Color(0xFF90CAF9),
    corBotao: const Color(0xFF1565C0),
    texto: 'Hoje não é meu melhor dia...',
    mensagem: 'Você escolheu o humor Triste.\nTudo bem, dias assim também passam.',
    tamanho: 200,
    borderRadius: 20,
  ),
  Humor(
    nome: 'Animado',
    emoji: '⚡',
    icone: Icons.bolt,
    cor: const Color(0xFFFFCC80),
    corBotao: const Color(0xFFE65100),
    texto: 'Energia total!',
    mensagem: 'Você escolheu o humor Animado.\nNada vai te parar hoje!',
    tamanho: 280,
    borderRadius: 12,
  ),
  Humor(
    nome: 'Calmo',
    emoji: '☁️',
    icone: Icons.cloud,
    cor: const Color(0xFFB3E5FC),
    corBotao: const Color(0xFF0277BD),
    texto: 'Momento de tranquilidade.',
    mensagem: 'Você escolheu o humor Calmo.\nRespire fundo e aproveite a paz.',
    tamanho: 230,
    borderRadius: 60,
  ),
  Humor(
    nome: 'Bravo',
    emoji: '😤',
    icone: Icons.local_fire_department,
    cor: const Color(0xFFEF9A9A),
    corBotao: const Color(0xFFB71C1C),
    texto: 'Cuidado, estou pegando fogo!',
    mensagem: 'Você escolheu o humor Bravo.\nRespira... vai passar!',
    tamanho: 250,
    borderRadius: 8,
  ),
  Humor(
    nome: 'Surpreso',
    emoji: '😲',
    icone: Icons.stars,
    cor: const Color(0xFFCE93D8),
    corBotao: const Color(0xFF6A1B9A),
    texto: 'Uau, não esperava por isso!',
    mensagem: 'Você escolheu o humor Surpreso.\nA vida sempre reserva novidades!',
    tamanho: 245,
    borderRadius: 50,
  ),
];
