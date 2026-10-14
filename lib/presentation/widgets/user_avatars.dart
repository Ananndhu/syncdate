import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../providers/app_providers.dart';

class UserAvatars extends ConsumerWidget {
  final String roomId;
  final String currentUserId;

  const UserAvatars({
    super.key,
    required this.roomId,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(roomMembersProvider(roomId));

    return membersAsync.when(
      data: (members) {
        // Filter to show max 3 avatars + count
        final displayMembers = members.take(3).toList();
        final extraCount = members.length - displayMembers.length;

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...displayMembers.asMap().entries.map((entry) {
              final index = entry.key;
              final member = entry.value;
              final isCurrentUser = member.userId == currentUserId;
              final user = member.user;

              return _buildAvatar(user, isCurrentUser, index);
            }),
            if (extraCount > 0) _buildExtraCount(extraCount),
          ],
        );
      },
      loading: () => const SizedBox(),
      error: (_, __) => const SizedBox(),
    );
  }

  Widget _buildAvatar(User? user, bool isCurrentUser, int index) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.only(left: index == 0 ? 0 : -12),
      child: Stack(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isCurrentUser
                    ? theme.colorScheme.primary
                    : theme.colorScheme.surface,
                width: 2,
              ),
              gradient: user?.avatarUrl != null
                  ? null
                  : LinearGradient(
                      colors: [
                        theme.colorScheme.primary.withValues(alpha: 0.8),
                        theme.colorScheme.secondary.withValues(alpha: 0.8),
                      ],
                    ),
              image: user?.avatarUrl != null
                  ? DecorationImage(
                      image: NetworkImage(user!.avatarUrl!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: user?.avatarUrl == null
                ? Center(
                    child: Text(
                      user?.username.isNotEmpty == true
                          ? user!.username[0].toUpperCase()
                          : '?',
                      style: GoogleFonts.spaceGrotesk(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  )
                : null,
          ),
          // Online indicator
          if (user?.status == 'online')
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.green,
                  border: Border.all(
                    color: theme.colorScheme.surface,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildExtraCount(int count) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(left: -12),
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: theme.colorScheme.surfaceContainerHighest,
        border: Border.all(
          color: theme.colorScheme.surface,
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          '+$count',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      ),
    );
  }
}