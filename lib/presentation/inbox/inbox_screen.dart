import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rafigni_navigation_app/core/styles/app_colors.dart';
import 'package:rafigni_navigation_app/core/styles/app_text_style.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/custom_list_tile.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/fade_in_slide.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:rafigni_navigation_app/core/routes/app_router.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_bloc.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_event.dart';
import 'package:rafigni_navigation_app/presentation/inbox/bloc/chat_state.dart';
import 'package:rafigni_navigation_app/l10n/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:rafigni_navigation_app/presentation/widgets/ui_elements/skeleton_inbox_tile.dart';
import 'package:rafigni_navigation_app/core/services/haptic_service.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({super.key});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<ChatBloc>();
    if (bloc.state.conversationStatus == ChatBlocStatus.initial) {
      bloc.add(ChatConversationsSubscriptionRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80.h), // Space for AppBar from MainShell
            _buildHeader(),
            SizedBox(height: 16.h),
            Expanded(child: _buildMessagesList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: FadeInSlide(
        duration: const Duration(milliseconds: 600),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Inbox',
              style: AppTextStyle.getStyle(
                28.sp,
                FontWeight.w900,
                AppColors.onSurface,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Messages from drivers and passengers.',
              style: AppTextStyle.getStyle(
                14.sp,
                FontWeight.w500,
                AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessagesList() {
    return BlocConsumer<ChatBloc, ChatState>(
      listener: (context, state) {
        if (state.conversationStatus == ChatBlocStatus.error && state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        }
      },
      builder: (context, state) {
        if (state.conversationStatus == ChatBlocStatus.loading && state.conversations.isEmpty) {
          return ListView.builder(
            padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 120.h),
            itemCount: 5,
            itemBuilder: (_, __) => const SkeletonInboxTile(),
          );
        }

        if (state.conversations.isEmpty) {
          return _buildEmptyState();
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<ChatBloc>().add(ChatConversationsRequested());
          },
          child: ListView.separated(
            padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 120.h),
            clipBehavior: Clip.none,
            itemCount: state.conversations.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) {
              final message = state.conversations[index];
              final otherUser = message.senderId == Supabase.instance.client.auth.currentUser?.id 
                  ? message.receiverId 
                  : message.senderId;

              return FadeInSlide(
                duration: Duration(milliseconds: 400 + (index * 80)),
                direction: FadeInSlideDirection.btt,
                child: CustomListTile(
                  title: message.senderName ?? 'User',
                  subtitle: message.content,
                  icon: message.senderAvatarUrl != null ? null : Icons.person_rounded,
                  iconColor: AppColors.primary,
                  onTap: () {
                    HapticService.light();
                    context.push(
                      AppRouter.chatScreen,
                      extra: {
                        'userId': otherUser,
                        'userName': message.senderName ?? 'User',
                      },
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: FadeInSlide(
        duration: const Duration(milliseconds: 600),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.network(
              'https://lottie.host/808b2611-64d7-4632-a9b0-95bda39a4441/5L6rU5G6M5.json',
              width: 200.w,
              height: 200.w,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.chat_bubble_outline_rounded,
                size: 64.sp,
                color: AppColors.outlineVariant.withOpacity(0.4),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              l10n.noMessages,
              style: AppTextStyle.getStyle(
                18.sp,
                FontWeight.w800,
                AppColors.onSurface,
              ),
            ),
            SizedBox(height: 6.h),
            Text(
              l10n.contactDriverHint,
              style: AppTextStyle.getStyle(
                14.sp,
                FontWeight.w500,
                AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
