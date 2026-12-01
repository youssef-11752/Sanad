import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/features/sanad_assistant/presentation/manager/sanad_assistant_provider.dart';

class SanadAssistantScreen extends StatefulWidget {
  const SanadAssistantScreen({super.key, required this.role});

  final AssistantRole role;

  @override
  State<SanadAssistantScreen> createState() => _SanadAssistantScreenState();
}

class _SanadAssistantScreenState extends State<SanadAssistantScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send(SanadAssistantProvider provider) async {
    final text = _controller.text;
    _controller.clear();
    await provider.sendMessage(text);
    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final palette = context.appPalette;

    return ChangeNotifierProvider(
      create: (_) => SanadAssistantProvider(
        role: widget.role,
        languageCode: isArabic ? 'ar' : 'en',
      ),
      child: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          backgroundColor: palette.cream,
          appBar: AppBar(
            backgroundColor: palette.cream,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: palette.darkTeal),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isArabic ? 'مساعد سند' : 'Sanad Assistant',
                  style: TextStyle(
                    color: palette.darkTeal,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                Text(
                  isArabic
                      ? 'اسألني أي حاجة عن التطبيق'
                      : 'Ask me anything about the app',
                  style: TextStyle(
                    color: palette.dimGray,
                    fontSize: 11,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
          body: Consumer<SanadAssistantProvider>(
            builder: (context, provider, _) {
              if (provider.messages.isNotEmpty) {
                _scrollToBottom();
              }

              return Column(
                children: [
                  Expanded(
                    child: provider.messages.isEmpty
                        ? _EmptyState(isArabic: isArabic, role: widget.role)
                        : ListView.builder(
                            controller: _scrollController,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            itemCount: provider.messages.length +
                                (provider.isLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (provider.isLoading &&
                                  index == provider.messages.length) {
                                return _TypingBubble(palette: palette);
                              }
                              final msg = provider.messages[index];
                              return _MessageBubble(
                                message: msg,
                                palette: palette,
                                isArabic: isArabic,
                              );
                            },
                          ),
                  ),
                  _QuickSuggestions(
                    isArabic: isArabic,
                    role: widget.role,
                    enabled: !provider.isLoading,
                    onTap: (text) {
                      _controller.text = text;
                      _send(provider);
                    },
                  ),
                  _InputBar(
                    controller: _controller,
                    isArabic: isArabic,
                    isLoading: provider.isLoading,
                    onSend: () => _send(provider),
                    palette: palette,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.isArabic, required this.role});

  final bool isArabic;
  final AssistantRole role;

  @override
  Widget build(BuildContext context) {
    final palette = context.appPalette;
    final subtitle = role == AssistantRole.customer
        ? (isArabic
            ? 'أقدر أساعدك في طلب خدمة، تتبع طلب، أو أي سؤال عن التطبيق.'
            : 'I can help you request a service, track an order, or answer any app question.')
        : (isArabic
            ? 'أقدر أساعدك في قبول الطلبات، تحديث حالة الشغل، أو أي سؤال عن التطبيق.'
            : 'I can help you accept requests, update job status, or answer any app question.');

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: palette.rust.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.smart_toy_outlined,
                size: 36,
                color: palette.rust,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              isArabic ? 'أهلاً! أنا مساعد سند' : 'Hi! I’m Sanad Assistant',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: palette.darkTeal,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: palette.dimGray,
                fontSize: 13,
                fontFamily: 'Cairo',
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.palette,
    required this.isArabic,
  });

  final ChatMessage message;
  final AppPalette palette;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    return Align(
      alignment: isUser
          ? (isArabic ? Alignment.centerLeft : Alignment.centerRight)
          : (isArabic ? Alignment.centerRight : Alignment.centerLeft),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        decoration: BoxDecoration(
          color: isUser ? palette.darkTeal : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
          boxShadow: [
            BoxShadow(
              color: palette.boxshadowcolor.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: isUser ? palette.seaShell : palette.darkTeal,
            fontSize: 14,
            fontFamily: 'Cairo',
            height: 1.35,
          ),
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble({required this.palette});

  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: SizedBox(
          width: 40,
          height: 16,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              3,
              (i) => Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: palette.dimGray.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickSuggestions extends StatelessWidget {
  const _QuickSuggestions({
    required this.isArabic,
    required this.role,
    required this.enabled,
    required this.onTap,
  });

  final bool isArabic;
  final AssistantRole role;
  final bool enabled;
  final ValueChanged<String> onTap;

  List<String> get _suggestions {
    if (role == AssistantRole.customer) {
      return isArabic
          ? ['ازاي أطلب خدمة؟', 'فين طلباتي؟', 'ازاي ألغي طلب؟']
          : ['How do I request a service?', 'Where are my requests?', 'How do I cancel?'];
    }
    return isArabic
        ? ['ازاي أقبل طلب؟', 'ازاي أحدث حالة الشغل؟', 'فين تفاصيل العنوان؟']
        : ['How do I accept a request?', 'How do I update job status?', 'Where is the address?'];
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.appPalette;
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _suggestions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final text = _suggestions[index];
          return ActionChip(
            label: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: palette.darkTeal,
                fontFamily: 'Cairo',
              ),
            ),
            backgroundColor: palette.stoneWhite,
            side: BorderSide(color: palette.dimGray.withValues(alpha: 0.3)),
            onPressed: enabled ? () => onTap(text) : null,
          );
        },
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.isArabic,
    required this.isLoading,
    required this.onSend,
    required this.palette,
  });

  final TextEditingController controller;
  final bool isArabic;
  final bool isLoading;
  final VoidCallback onSend;
  final AppPalette palette;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: palette.boxshadowcolor.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                enabled: !isLoading,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
                textDirection:
                    isArabic ? TextDirection.rtl : TextDirection.ltr,
                decoration: InputDecoration(
                  hintText: isArabic ? 'اكتب سؤالك...' : 'Type your question...',
                  hintStyle: TextStyle(
                    color: palette.dimGray,
                    fontSize: 13,
                    fontFamily: 'Cairo',
                  ),
                  filled: true,
                  fillColor: palette.cream,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: TextStyle(
                  color: palette.darkTeal,
                  fontSize: 14,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
            const SizedBox(width: 8),
            Material(
              color: palette.rust,
              borderRadius: BorderRadius.circular(24),
              child: InkWell(
                onTap: isLoading ? null : onSend,
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(
                  width: 46,
                  height: 46,
                  child: Icon(
                    isArabic ? Icons.arrow_back : Icons.arrow_forward,
                    color: palette.seaShell,
                    size: 22,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
