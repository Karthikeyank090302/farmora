// lib/features/chatbot/widgets/chat_bubble.dart
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/chat_message_model.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;
  final bool showAvatar;

  const ChatBubble({
    super.key,
    required this.message,
    required this.showAvatar,
  });

  bool get _isUser => message.role == MessageRole.user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        mainAxisAlignment:
            _isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!_isUser && showAvatar) ...[
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryLight],
                ),
                borderRadius: BorderRadius.circular(AppRadius.xs),
              ),
              child: const Center(
                child: Text('🤖', style: TextStyle(fontSize: 14)),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
          ] else if (!_isUser) ...[
            const SizedBox(width: 38),
          ],
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: _isUser
                    ? AppColors.primary
                    : (isDark ? AppColors.darkSurface : AppColors.surface),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(AppRadius.md),
                  topRight: const Radius.circular(AppRadius.md),
                  bottomLeft: Radius.circular(_isUser ? AppRadius.md : 0),
                  bottomRight: Radius.circular(_isUser ? 0 : AppRadius.md),
                ),
                border: !_isUser
                    ? Border.all(
                        color: isDark
                            ? AppColors.darkBorder
                            : AppColors.border,
                      )
                    : null,
                boxShadow: _isUser ? null : AppShadows.soft,
              ),
              child: _isUser
                  ? Text(
                      message.content,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    )
                  : _MarkdownText(content: message.content),
            ),
          ),
          if (_isUser) ...[
            const SizedBox(width: AppSpacing.xs),
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.primarySurface,
                borderRadius: BorderRadius.circular(AppRadius.xs),
              ),
              child: const Center(
                child: Text('👤', style: TextStyle(fontSize: 14)),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// Simple markdown-like text renderer for bold and line breaks
class _MarkdownText extends StatelessWidget {
  final String content;

  const _MarkdownText({required this.content});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textColor =
        isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;

    // Parse **bold** text and render as RichText
    final spans = <TextSpan>[];
    final regex = RegExp(r'\*\*(.*?)\*\*');
    int lastEnd = 0;

    for (final match in regex.allMatches(content)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: content.substring(lastEnd, match.start),
          style: TextStyle(fontSize: 14, height: 1.5, color: textColor),
        ));
      }
      spans.add(TextSpan(
        text: match.group(1),
        style: TextStyle(
          fontSize: 14,
          height: 1.5,
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ));
      lastEnd = match.end;
    }

    if (lastEnd < content.length) {
      spans.add(TextSpan(
        text: content.substring(lastEnd),
        style: TextStyle(fontSize: 14, height: 1.5, color: textColor),
      ));
    }

    return RichText(
      text: TextSpan(children: spans.isEmpty
          ? [TextSpan(
              text: content,
              style: TextStyle(fontSize: 14, height: 1.5, color: textColor),
            )]
          : spans),
    );
  }
}
