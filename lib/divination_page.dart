import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_theme.dart';
import '../../../shared/widgets/common_widgets.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/option_chips.dart';
import '../widgets/tarot_card_reveal.dart';

enum DivinationState { idle, chatting, divining, result }

class DivinationPage extends ConsumerStatefulWidget {
  const DivinationPage({super.key});

  @override
  ConsumerState<DivinationPage> createState() => _DivinationPageState();
}

class _DivinationPageState extends ConsumerState<DivinationPage> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  final List<ChatMessage> _messages = [];
  DivinationState _state = DivinationState.idle;
  bool _isAiTyping = false;
  int _remainingCount = 3;
  int _questionRound = 0;

  @override
  void initState() {
    super.initState();
    _messages.add(ChatMessage(
      isUser: false,
      text: '你好呀~ 我是你的AI占卜师 ✨\n\n'
          '有什么困惑想问我？可以直接输入，也可以点击下方的快捷话题开始~',
    ));
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(isUser: true, text: text));
      _textController.clear();
      _focusNode.unfocus();
      _state = DivinationState.chatting;
      _isAiTyping = true;
      _questionRound++;
    });
    _scrollToBottom();
    _simulateAiResponse();
  }

  void _selectOption(String option) {
    setState(() {
      _messages.add(ChatMessage(isUser: true, text: option));
      _isAiTyping = true;
      _questionRound++;
    });
    _scrollToBottom();
    _simulateAiResponse();
  }

  void _simulateAiResponse() {
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() {
        _isAiTyping = false;
        if (_questionRound >= 3) {
          _startDivination();
        } else if (_questionRound == 1) {
          _messages.add(ChatMessage(
            isUser: false,
            text: '我理解你的困惑。先问你几个问题~\n\n现在最让你纠结的是什么？',
            options: ['A. 薪资待遇', 'B. 发展空间', 'C. 人际关系', 'D. 工作内容'],
          ));
        } else {
          _messages.add(ChatMessage(
            isUser: false,
            text: '明白了，新的机会已经有了吗？',
            options: ['已经有offer', '还在看机会', '只是想想', '刚开始面试'],
          ));
        }
      });
      _scrollToBottom();
    });
  }

  void _startDivination() {
    setState(() {
      _state = DivinationState.divining;
      _messages.add(ChatMessage(
        isUser: false,
        text: '好的，我已经了解你的情况了~\n\n'
            '我为你选择了【事业决策牌阵】，正在为你抽牌...',
        showTarot: true,
      ));
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 200,
          duration: AppDurations.normal,
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return StarryBackground(
      starCount: 25,
      child: Column(
        children: [
          // ── 顶部栏 ────────────
          _buildAppBar(topPadding),

          // ── 消息列表 ──────────
          Expanded(
            child: GestureDetector(
              onTap: () => _focusNode.unfocus(),
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                itemCount: _messages.length + (_isAiTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _messages.length && _isAiTyping) {
                    return const AiTypingBubble();
                  }
                  final msg = _messages[index];
                  return ChatBubbleWidget(
                    message: msg,
                    onOptionSelected: _selectOption,
                  );
                },
              ),
            ),
          ),

          // ── 输入区域 ──────────
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildAppBar(double topPadding) {
    return Container(
      padding: EdgeInsets.only(
        top: topPadding + 8, left: 16, right: 16, bottom: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.bgDarkStart.withOpacity(0.85),
        border: Border(
          bottom: BorderSide(color: AppColors.primary.withOpacity(0.1)),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.style_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'AI占卜',
                style: TextStyle(
                  fontSize: 17, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '今日剩余 $_remainingCount 次',
                style: const TextStyle(fontSize: 12, color: AppColors.textTertiary),
              ),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: _startDivination,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(AppRadius.pill),
                border: Border.all(color: AppColors.primary.withOpacity(0.3)),
              ),
              child: const Text(
                '直接占卜',
                style: TextStyle(
                  fontSize: 12, color: AppColors.primaryLight,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: EdgeInsets.only(
        left: 16, right: 16, top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 80,
      ),
      decoration: BoxDecoration(
        color: AppColors.bgDarkStart.withOpacity(0.9),
        border: Border(
          top: BorderSide(color: AppColors.primary.withOpacity(0.1)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.bgInput,
                borderRadius: BorderRadius.circular(AppRadius.xxl),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.15),
                ),
              ),
              child: TextField(
                controller: _textController,
                focusNode: _focusNode,
                style: AppTextStyles.bodyLarge.copyWith(fontSize: 15),
                decoration: InputDecoration(
                  hintText: '说点什么...',
                  hintStyle: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textTertiary,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onSubmitted: _sendMessage,
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _sendMessage(_textController.text),
            child: Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.send_rounded,
                color: Colors.white, size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
