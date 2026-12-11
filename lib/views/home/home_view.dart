import 'package:material_ui/material_ui.dart';

import '../../data/service_data.dart';
import '../../models/service_model.dart';
import '../../utils/app_colors.dart';
import '../../widgets/bottom_navigation.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/service_category_card.dart';
import '../../widgets/service_list_tile.dart';
import '../registration/registration_view.dart';
import 'home_dashboard.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _searchController = TextEditingController();
  final _favoriteIds = <String>{};
  final _bookings = <ServiceModel>[];

  String _searchQuery = '';
  String _location = 'Indiranagar, Bengaluru';
  String? _activeCategoryId;
  int _selectedIndex = 0;
  bool _firstBookingOfferApplied = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            HomeDashboard(
              location: _location,
              searchController: _searchController,
              searchQuery: _searchQuery,
              activeCategoryId: _activeCategoryId,
              onLocationTap: _showLocationPicker,
              onNotificationsTap: _showNotifications,
              onProfileTap: () => _selectTab(4),
              onSearchChanged: (value) => setState(() {
                _searchQuery = value;
              }),
              onFilterTap: _showCategoryFilter,
              onViewAllCategories: () => _selectTab(1),
              onCategoryTap: _showCategoryServices,
              onBookTap: _bookService,
              onPromoTap: _activateFirstBookingOffer,
              isFavorite: _favoriteIds.contains,
              onFavoriteTap: _toggleFavorite,
            ),
            _buildCategoriesPage(),
            _buildBookingsPage(),
            _buildFavoritesPage(),
            _buildProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomNavigation(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
      ),
    );
  }

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleFavorite(String serviceId) {
    setState(() {
      if (!_favoriteIds.add(serviceId)) {
        _favoriteIds.remove(serviceId);
      }
    });
  }

  void _bookService(ServiceModel service) {
    final offerWasApplied = _firstBookingOfferApplied;
    setState(() {
      _bookings.insert(0, service);
      _firstBookingOfferApplied = false;
    });
    final offerMessage = offerWasApplied
        ? ' Your 20% first-booking offer is applied.'
        : '';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${service.name} added to your bookings.$offerMessage'),
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(label: 'View', onPressed: () => _selectTab(2)),
        ),
      );
  }

  void _activateFirstBookingOffer() {
    setState(() {
      _firstBookingOfferApplied = true;
      _searchController.clear();
      _searchQuery = '';
      _activeCategoryId = null;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('20% off your first booking is ready to use.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _showLocationPicker() async {
    const locations = [
      'Indiranagar, Bengaluru',
      'Koramangala, Bengaluru',
      'Whitefield, Bengaluru',
      'HSR Layout, Bengaluru',
    ];

    final selectedLocation = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose service location',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              for (final location in locations)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.primary,
                  ),
                  title: Text(location),
                  trailing: location == _location
                      ? const Icon(
                          Icons.check_rounded,
                          color: AppColors.primary,
                        )
                      : null,
                  onTap: () => Navigator.pop(context, location),
                ),
            ],
          ),
        ),
      ),
    );

    if (selectedLocation != null && mounted) {
      setState(() {
        _location = selectedLocation;
      });
    }
  }

  Future<void> _showCategoryFilter() async {
    final selectedCategoryId = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SizedBox(
          height: 440,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Filter by category',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.apps_rounded),
                      title: const Text('All services'),
                      trailing: _activeCategoryId == null
                          ? const Icon(
                              Icons.check_rounded,
                              color: AppColors.primary,
                            )
                          : null,
                      onTap: () => Navigator.pop(context, ''),
                    ),
                    for (final category in ServiceData.categories)
                      ListTile(
                        leading: Icon(category.icon, color: AppColors.primary),
                        title: Text(category.name),
                        trailing: _activeCategoryId == category.id
                            ? const Icon(
                                Icons.check_rounded,
                                color: AppColors.primary,
                              )
                            : null,
                        onTap: () => Navigator.pop(context, category.id),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (selectedCategoryId != null && mounted) {
      setState(() {
        _activeCategoryId = selectedCategoryId.isEmpty
            ? null
            : selectedCategoryId;
      });
    }
  }

  Future<void> _showCategoryServices(ServiceCategory category) async {
    final selectedService = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                category.name,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Choose a service to see matching professionals.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.55,
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: category.subServices.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final name = category.subServices[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(name),
                      trailing: const Icon(Icons.arrow_forward_rounded),
                      onTap: () => Navigator.pop(context, name),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (selectedService != null && mounted) {
      setState(() {
        _searchController.text = selectedService;
        _searchQuery = selectedService;
        _activeCategoryId = category.id;
        _selectedIndex = 0;
      });
    }
  }

  void _showNotifications() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text("You're all caught up on notifications."),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Widget _buildCategoriesPage() {
    return _pageLayout(
      title: 'All Categories',
      subtitle: 'Browse trusted help for every home project.',
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = constraints.maxWidth >= 900
              ? 4
              : constraints.maxWidth >= 620
              ? 3
              : 2;
          final aspectRatio = constraints.maxWidth >= 900
              ? 1.65
              : constraints.maxWidth >= 620
              ? 1.4
              : 1.12;

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: ServiceData.categories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: aspectRatio,
            ),
            itemBuilder: (context, index) {
              final category = ServiceData.categories[index];
              return ServiceCategoryCard(
                category: category,
                onTap: () => _showCategoryServices(category),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBookingsPage() {
    final bookings = _bookings.toList();

    return _pageLayout(
      title: 'My Bookings',
      subtitle: 'Keep track of your home service requests.',
      child: bookings.isEmpty
          ? EmptyState(
              icon: Icons.calendar_month_outlined,
              title: 'No bookings yet',
              message:
                  'Your service requests will appear here once you book a professional.',
              actionLabel: 'Explore services',
              onAction: () => _selectTab(0),
            )
          : Column(
              children: [
                for (final service in bookings)
                  ServiceListTile(
                    service: service,
                    trailing: const Chip(
                      label: Text('Requested'),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: AppColors.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                      side: BorderSide(color: AppColors.border),
                      backgroundColor: Color(0xFFEAF4F3),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildFavoritesPage() {
    final favorites = ServiceData.allServices
        .where((service) => _favoriteIds.contains(service.id))
        .toList();

    return _pageLayout(
      title: 'Your Favorites',
      subtitle: 'Services you have saved for later.',
      child: favorites.isEmpty
          ? EmptyState(
              icon: Icons.favorite_border_rounded,
              title: 'No favorites saved',
              message:
                  'Tap the heart on a service card to keep your favorites close.',
              actionLabel: 'Discover services',
              onAction: () => _selectTab(0),
            )
          : Column(
              children: [
                for (final service in favorites)
                  ServiceListTile(
                    service: service,
                    trailing: IconButton(
                      tooltip: 'Remove ${service.name} from favorites',
                      onPressed: () => _toggleFavorite(service.id),
                      icon: const Icon(
                        Icons.favorite_rounded,
                        color: Color(0xFFE45D70),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildProfilePage() {
    return _pageLayout(
      title: 'Your Profile',
      subtitle: 'Manage your account and preferences.',
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEAF4F3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    color: AppColors.primary,
                    size: 36,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Welcome, Guest',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Create an account to manage your details.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const RegistrationView(),
                      ),
                    );
                  },
                  child: const Text('Create an account'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            margin: EdgeInsets.zero,
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(color: AppColors.border),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.primary,
                  ),
                  title: const Text('Service location'),
                  subtitle: Text(_location),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: _showLocationPicker,
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(
                    Icons.notifications_none_rounded,
                    color: AppColors.primary,
                  ),
                  title: const Text('Notifications'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: _showNotifications,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pageLayout({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth < 480 ? 18.0 : 28.0;

        return SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  26,
                  horizontalPadding,
                  36,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 22),
                    child,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
