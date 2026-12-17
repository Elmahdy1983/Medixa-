import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/small_chip.dart';
import '../booking/data/booking_cart.dart';
import 'data/body_selection_model.dart';
import 'data/chat_message_model.dart';
import 'data/mock_assistant.dart';
import 'widgets/assistant_header.dart';
import 'widgets/chat_bubble.dart';
import 'widgets/chat_input_bar.dart';
import 'widgets/chat_notice_bar.dart';
import 'widgets/quick_replies.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _scroll = ScrollController();
  final List<ChatMessage> _messages = [];
  BodySelection _selection = const BodySelection();
  List<String> _quickReplies = const [];
  Timer? _replyTimer;
  int _turn = 0;
  bool _typing = false;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is BodySelection) {
      _selection = args;
    } else if (args is List<String>) {
      _selection = BodySelection(areas: args);
    }
    _messages.add(MockAssistant.greeting(_selection));
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  void _openEmergency() => Navigator.pushNamed(context, AppRoutes.emergency);

  void _startBooking() {
    // كل حجز جديد بيبدأ بسلة فاضية
    BookingCart.instance.reset();
    Navigator.pushNamed(context, AppRoutes.suggestedTests);
  }

  void _send(String raw) {
    final text = raw.trim();
    if (text.isEmpty || _typing) return;

    setState(() {
      _messages.add(ChatMessage.user(text));
      _quickReplies = const [];
    });
    _scrollToEnd();

    if (MockAssistant.isEmergency(text)) {
      _openEmergency();
      return;
    }

    setState(() => _typing = true);
    _turn++;
    final turn = _turn;
    _replyTimer = Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _messages.add(MockAssistant.reply(turn));
        _quickReplies = MockAssistant.quickRepliesAfter(turn);
        _typing = false;
      });
      _scrollToEnd();
    });
  }

  void _onQuickReply(String text) {
    if (text == MockAssistant.bookTests) {
      _startBooking();
      return;
    }
    _send(text);
  }

  void _reset() {
    _replyTimer?.cancel();
    setState(() {
      _messages
        ..clear()
        ..add(MockAssistant.greeting(_selection));
      _quickReplies = const [];
      _turn = 0;
      _typing = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: AssistantHeader(
                title: 'المساعد الذكي',
                subtitle: 'متاح لمساعدتك',
                trailing: SmallChip(text: '+ محادثة جديدة', onTap: _reset),
              ),
            ),
            ChatNoticeBar(onEmergency: _openEmergency),
            const Center(child: SmallChip(text: 'اليوم • محادثة الأعراض')),
            Expanded(
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                itemCount: _messages.length + (_typing ? 1 : 0),
                itemBuilder: (_, i) {
                  if (i == _messages.length) return const _TypingIndicator();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ChatBubble(message: _messages[i]),
                  );
                },
              ),
            ),
            QuickReplies(replies: _quickReplies, onSelected: _onQuickReply),
            ChatInputBar(onSend: _send),
          ],
        ),
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return const Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text('المساعد الذكي يكتب...',
          style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
    );
  }
}