import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

class RagAssistantScreen extends StatefulWidget {
  const RagAssistantScreen({super.key});

  @override
  State<RagAssistantScreen> createState() => _RagAssistantScreenState();
}

class _RagAssistantScreenState extends State<RagAssistantScreen> {
  final TextEditingController _textController = TextEditingController();
  final List<_ChatMessage> _messages = [
    _ChatMessage(
      text: '¡Hola! Soy el **Asistente Virtual de la Junta de Regadío Quito**.\n\nPuedo responder tus dudas sobre:\n* Estatutos de la Junta y Reglamento Interno.\n* Ley Orgánica de Recursos Hídricos (SENAGUA / MAATE).\n* Normativas tributarias SRI para facturación de riego.\n* Trámites, derechos de agua y tarifas por m³.',
      isUser: false,
      citation: 'Base de Conocimientos Oficial DMQ - 2026',
    ),
  ];

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true));
      _textController.clear();
    });

    // Simulate RAG LLM Response
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          _ChatMessage(
            text: 'De acuerdo con el **Artículo 28 del Estatuto de la Junta de Regadío del DMQ**:\n\n1. El turno de riego es intransferible sin previa autorización del Directorio.\n2. Los regantes que registren más de 2 meses de mora en el pago de consumo m³ estarán sujetos a suspensión temporal del caudal.\n3. El comprobante de pago emitido cuenta con la autorización electrónica del **SRI Ecuador**.',
            isUser: false,
            citation: 'Estatuto de Regadío Art. 28 & Ley de Agua Art. 104',
          ),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: const [
            Icon(Icons.auto_awesome_outlined, size: 22),
            SizedBox(width: 8),
            Text('Asistente IA - RAG Regadío'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Suggested Questions Chips
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _SuggestionChip(
                    label: '¿Requisitos para nuevo medidor?',
                    onTap: () => _sendMessage('¿Cuáles son los requisitos para solicitar un nuevo medidor de riego?'),
                  ),
                  const SizedBox(width: 8),
                  _SuggestionChip(
                    label: '¿Multa por mora de pago?',
                    onTap: () => _sendMessage('¿Cuál es la multa o consecuencia de no pagar a tiempo la factura de agua?'),
                  ),
                  const SizedBox(width: 8),
                  _SuggestionChip(
                    label: '¿Normativa SRI en riego?',
                    onTap: () => _sendMessage('¿Qué régimen SRI aplica para la facturación de servicios de agua de regadío?'),
                  ),
                ],
              ),
            ),
          ),

          // Chat Messages List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _ChatBubble(message: msg);
              },
            ),
          ),

          // Input Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, -2)),
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      onSubmitted: _sendMessage,
                      decoration: const InputDecoration(
                        hintText: 'Pregunta sobre estatutos, pagos o reglamentos...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send_rounded, color: Color(0xFF007791)),
                    onPressed: () => _sendMessage(_textController.text),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;
  final String? citation;

  _ChatMessage({required this.text, required this.isUser, this.citation});
}

class _ChatBubble extends StatelessWidget {
  final _ChatMessage message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
        decoration: BoxDecoration(
          color: message.isUser ? theme.colorScheme.primary : theme.cardColor,
          borderRadius: BorderRadius.circular(16).copyWith(
            bottomRight: message.isUser ? const Radius.circular(0) : const Radius.circular(16),
            bottomLeft: !message.isUser ? const Radius.circular(0) : const Radius.circular(16),
          ),
          border: !message.isUser ? Border.all(color: Colors.grey.withOpacity(0.2)) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MarkdownBody(
              data: message.text,
              styleSheet: MarkdownStyleSheet(
                p: TextStyle(color: message.isUser ? Colors.white : Colors.black87, fontSize: 14),
                listBullet: TextStyle(color: message.isUser ? Colors.white : Colors.teal),
              ),
            ),
            if (message.citation != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.bookmark_outline_rounded, size: 12, color: Colors.teal),
                    const SizedBox(width: 4),
                    Text(message.citation!, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.teal)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _SuggestionChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label, style: const TextStyle(fontSize: 12)),
      onPressed: onTap,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }
}
