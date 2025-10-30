import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/cast_member.dart';
import '../core/resources/app_text_styles.dart';
import '../core/resources/app_colors.dart'; //

class CastList extends StatelessWidget {
  final List<CastMember> cast;

  const CastList({
    super.key,
    required this.cast,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cast.length > 10 ? 10 : cast.length,
        itemBuilder: (context, index) {
          final member = cast[index];
          return _CastCard(member: member);
        },
      ),
    );
  }
}

class _CastCard extends StatelessWidget {
  final CastMember member;

  const _CastCard({required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          // Profile Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: member.profileUrl,
              height: 100,
              width: 100,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                height: 100,
                width: 100,
                color: AppColors.backgroundLight, //
                child: const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                    strokeWidth: 2,
                  ),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                height: 100,
                width: 100,
                color: AppColors.backgroundDark, //
                child: const Icon(
                  Icons.person,
                  color: AppColors.textSecondary,
                  size: 40,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Cast Name
          Text(
            member.name,
            style: AppTextStyles.castName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
