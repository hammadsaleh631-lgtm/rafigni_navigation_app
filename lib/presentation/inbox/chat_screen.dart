import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_bloc.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_event.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_state.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/glass_container.dart';

class ChatScreen extends StatefulWidget {
  final String otherUserId;
  final String otherUserName;

  const ChatScreen({
    super.key,
    required this.otherUserId,
    required this.otherUserName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<ChatBloc>().add(ChatMessagesSubscriptionRequested(widget.otherUserId));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0.0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18.r,
              backgroundColor: AppColors.primaryContainer,
              child: Icon(Icons.person_rounded, color: AppColors.primary, size: 20.sp),
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.otherUserName,
                  style: AppTextStyle.getStyle(16.sp, FontWeight.bold, AppColors.onSurface),
                ),
                Text(
                  'Online',
                  style: AppTextStyle.getStyle(12.sp, FontWeight.w500, AppColors.primary),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<ChatBloc, ChatState>(
              listener: (context, state) {
                if (state.messageStatus == ChatBlocStatus.success) {
                  WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
                }
                if (state.messageStatus == ChatBlocStatus.error && state.errorMessage != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.errorMessage!)),
                  );
                }
              },
              builder: (context, state) {
                if (state.messageStatus == ChatBlocStatus.loading && state.messages.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                return ListView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.all(16.w),
                  reverse: true,
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) {
                    final message = state.messages[state.messages.length - 1 - index];
                    final isMe = message.senderId != widget.otherUserId;
                    return _buildMessageBubble(message.content, isMe, index);
                  },
                );
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(String content, bool isMe, int index) {
    return FadeInSlide(
      duration: const Duration(milliseconds: 400),
      direction: isMe ? FadeInSlideDirection.rtl : FadeInSlideDirection.ltr,
      child: Align(
        alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.only(bottom: 8.h, left: isMe ? 64.w : 0, right: isMe ? 0 : 64.w),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: isMe ? AppColors.primary : AppColors.surfaceVariant,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
              bottomLeft: Radius.circular(isMe ? 20.r : 4.r),
              bottomRight: Radius.circular(isMe ? 4.r : 20.r),
            ),
          ),
          child: Text(
            content,
            style: AppTextStyle.getStyle(
              14.sp,
              FontWeight.w500,
              isMe ? Colors.white : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: GlassContainer(
                borderRadius: 24.r,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: TextField(
                  controller: _messageController,
                  decoration: const InputDecoration(
                    hintText: 'Type your message...',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            GestureDetector(
              onTap: _sendMessage,
              child: CircleAvatar(
                radius: 24.r,
                backgroundColor: AppColors.primary,
                child: const Icon(Icons.send_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    if (_messageController.text.isNotEmpty) {
      context.read<ChatBloc>().add(
            ChatMessageSent(
              receiverId: widget.otherUserId,
              content: _messageController.text,
            ),
          );
      _messageController.clear();
    }
  }
}
