import 'package:material_ui/material_ui.dart';

import '../../data/service_data.dart';
import '../../models/service_model.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_text_styles.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/home_header.dart';
import '../../widgets/popular_service_card.dart';
import '../../widgets/promotional_banner.dart';
import '../../widgets/provider_card.dart';
import '../../widgets/search_bar_widget.dart';
import '../../widgets/service_category_card.dart';
import '../../widgets/service_list_tile.dart';
import '../../widgets/top_rated_service_card.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({
    required this.location,
    required this.searchController,
    required this.searchQuery,
    required this.activeCategoryId,
    required this.onLocationTap,
    required this.onNotificationsTap,
    required this.onProfileTap,
    required this.onSearchChanged,
    required this.onFilterTap,
    required this.onViewAllCategories,
    required this.onCategoryTap,
    required this.onBookTap,
    required this.onPromoTap,
    required this.isFavorite,
    required this.onFavoriteTap,
    super.key,
  });

  final String location;
  final TextEditingController searchController;
  final String searchQuery;
  final String? activeCategoryId;
  final VoidCallback onLocationTap;
  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onFilterTap;
  final VoidCallback onViewAllCategories;
  final ValueChanged<ServiceCategory> onCategoryTap;
  final ValueChanged<ServiceModel> onBookTap;
  final VoidCallback onPromoTap;
  final bool Function(String) isFavorite;
  final ValueChanged<String> onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth < 480 ? 18.0 : 28.0;
        final categoryColumns = constraints.maxWidth >= 980
            ? 4
            : constraints.maxWidth >= 650
            ? 3
            : 2;
        final categoryAspectRatio = constraints.maxWidth >= 980
            ? 1.65
            : constraints.maxWidth >= 650
            ? 1.4
            : 1.12;

        return SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  20,
                  horizontalPadding,
                  36,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HomeHeader(
                      location: location,
                      onLocationTap: onLocationTap,
                      onNotificationsTap: onNotificationsTap,
                      onProfileTap: onProfileTap,
                    ),
                    const SizedBox(height: 22),
                    SearchBarWidget(
                      controller: searchController,
                      query: searchQuery,
                      onChanged: onSearchChanged,
                      onFilterTap: onFilterTap,
                      hasActiveFilter: activeCategoryId != null,
                    ),
                    const SizedBox(height: 28),
                    if (searchQuery.trim().isNotEmpty ||
                        activeCategoryId != null)
                      _buildSearchResults()
                    else
                      _buildHomeSections(
                        categoryColumns: categoryColumns,
                        categoryAspectRatio: categoryAspectRatio,
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHomeSections({
    required int categoryColumns,
    required double categoryAspectRatio,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(
          title: 'Explore Categories',
          subtitle: 'Find the right expert for every corner of your home.',
          actionLabel: 'View All',
          onAction: onViewAllCategories,
        ),
        const SizedBox(height: 15),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: ServiceData.categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: categoryColumns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: categoryAspectRatio,
          ),
          itemBuilder: (context, index) {
            final category = ServiceData.categories[index];
            return ServiceCategoryCard(
              category: category,
              onTap: () => onCategoryTap(category),
            );
          },
        ),
        const SizedBox(height: 28),
        _SectionHeading(
          title: 'Top-Rated Services',
          subtitle: 'Loved by homeowners near you.',
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 366,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: ServiceData.topRatedServices.length,
            itemBuilder: (context, index) {
              final service = ServiceData.topRatedServices[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: index == ServiceData.topRatedServices.length - 1
                      ? 0
                      : 14,
                ),
                child: TopRatedServiceCard(
                  service: service,
                  isFavorite: isFavorite(service.id),
                  onFavoriteTap: () => onFavoriteTap(service.id),
                  onBookTap: () => onBookTap(service),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 28),
        _SectionHeading(
          title: 'Popular Services',
          subtitle: 'Frequently booked by customers like you.',
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 216,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: ServiceData.popularServices.length,
            itemBuilder: (context, index) {
              final service = ServiceData.popularServices[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: index == ServiceData.popularServices.length - 1
                      ? 0
                      : 12,
                ),
                child: PopularServiceCard(
                  service: service,
                  onTap: () => onBookTap(service),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 28),
        PromotionalBanner(onBookTap: onPromoTap),
        const SizedBox(height: 28),
        _SectionHeading(
          title: 'Recommended Professionals',
          subtitle: 'Trusted, verified experts ready to help.',
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 167,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: ServiceData.providers.length,
            itemBuilder: (context, index) {
              final provider = ServiceData.providers[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: index == ServiceData.providers.length - 1 ? 0 : 12,
                ),
                child: ProviderCard(provider: provider),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSearchResults() {
    final query = searchQuery.trim().toLowerCase();
    final categoryId = activeCategoryId;
    final activeCategory = categoryId == null
        ? null
        : ServiceData.categories.firstWhere(
            (category) => category.id == categoryId,
          );
    final services = ServiceData.allServices.where((service) {
      final matchesCategory =
          categoryId == null || service.categoryId == categoryId;
      final matchesQuery =
          query.isEmpty ||
          service.name.toLowerCase().contains(query) ||
          service.categoryName.toLowerCase().contains(query) ||
          service.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
    final providers = ServiceData.providers.where((provider) {
      if (query.isEmpty) {
        return activeCategory == null ||
            provider.specialization.toLowerCase().contains(
              activeCategory.name.toLowerCase(),
            );
      }
      return provider.name.toLowerCase().contains(query) ||
          provider.specialization.toLowerCase().contains(query);
    }).toList();
    final title = query.isNotEmpty
        ? 'Search results'
        : 'Services in ${activeCategory?.name ?? 'all categories'}';

    if (services.isEmpty && providers.isEmpty) {
      return EmptyState(
        icon: Icons.search_off_rounded,
        title: 'No matches found',
        message:
            'Try another service name or provider, or clear the category filter.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(
          title: title,
          subtitle:
              '${services.length} services and ${providers.length} '
              'professionals found.',
        ),
        if (services.isNotEmpty) ...[
          const SizedBox(height: 15),
          for (final service in services)
            ServiceListTile(
              service: service,
              trailing: TextButton(
                onPressed: () => onBookTap(service),
                child: const Text('Book'),
              ),
            ),
        ],
        if (providers.isNotEmpty) ...[
          const SizedBox(height: 16),
          _SectionHeading(title: 'Professionals'),
          const SizedBox(height: 12),
          SizedBox(
            height: 167,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: providers.length,
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.only(
                  right: index == providers.length - 1 ? 0 : 12,
                ),
                child: ProviderCard(provider: providers[index]),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.sectionTitle),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            ),
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}
