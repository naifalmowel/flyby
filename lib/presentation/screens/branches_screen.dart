import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import '../../packages/cart/cart_notifier.dart';
import '../../packages/core/flyby_colors.dart';
import '../../packages/design_system/branch_card.dart';
import '../../packages/firebase_services/branch_repository.dart';
import '../../packages/localization/localization_provider.dart';
import '../../packages/location_services/location_service.dart';
import '../../packages/shared_models/branch_model.dart';

class BranchesScreen extends ConsumerStatefulWidget {
  const BranchesScreen({super.key});

  @override
  ConsumerState<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends ConsumerState<BranchesScreen> {
  LocationUserPosition? _userPosition;
  bool _isLoadingLocation = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchLocation() async {
    setState(() => _isLoadingLocation = true);
    final pos = await LocationService.getCurrentPosition();
    if (mounted) {
      setState(() {
        _userPosition = pos;
        _isLoadingLocation = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = ref.watch(stringsProvider);
    final isArabic = strings.isArabic;
    final cartState = ref.watch(cartProvider);
    final selectedBranch = cartState.selectedBranch;
    final isDesktop = MediaQuery.of(context).size.width > 800;

    final branchesAsync = ref.watch(branchRepositoryProvider).getBranches(userPosition: _userPosition);

    return Scaffold(
      backgroundColor: FlybyColors.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isDesktop ? 28 : 16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Clearance Spacing for Floating Header
                SizedBox(height: isDesktop ? 90 : 80),

                // Responsive Header Bar
                Flex(
                  direction: isDesktop ? Axis.horizontal : Axis.vertical,
                  crossAxisAlignment: isDesktop ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.branchesTitle,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: isDesktop ? 28 : 22,
                            color: FlybyColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _userPosition != null
                              ? strings.sortByDistance
                              : strings.locationDeniedNotice,
                          style: const TextStyle(fontSize: 12, color: FlybyColors.textSecondary),
                        ),
                      ],
                    ),
                    if (!isDesktop) const SizedBox(height: 10),
                    ShadButton(
                      size: ShadButtonSize.sm,
                      backgroundColor: FlybyColors.burgundy,
                      foregroundColor: Colors.white,
                      onPressed: _isLoadingLocation ? null : _fetchLocation,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (_isLoadingLocation)
                            const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          else
                            const Icon(LucideIcons.navigation, size: 15, color: Colors.white),
                          const SizedBox(width: 6),
                          Text(strings.locateNearest),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Search Input Field
                ShadInput(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val.trim()),
                  placeholder: Text(strings.searchBranch),
                  leading: const Icon(LucideIcons.search, size: 18, color: FlybyColors.greyishBlue),
                  trailing: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(LucideIcons.x, size: 16),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                ),
                const SizedBox(height: 12),

                // Branches List
                FutureBuilder<List<BranchModel>>(
                  future: branchesAsync,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(32),
                          child: CircularProgressIndicator(),
                        ),
                      );
                    }
                    var branches = snapshot.data ?? [];

                    if (_searchQuery.isNotEmpty) {
                      final q = _searchQuery.toLowerCase();
                      branches = branches.where((b) {
                        return b.nameAr.toLowerCase().contains(q) ||
                            b.nameEn.toLowerCase().contains(q) ||
                            b.addressAr.toLowerCase().contains(q) ||
                            b.addressEn.toLowerCase().contains(q);
                      }).toList();
                    }

                    if (branches.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            children: [
                              const Icon(LucideIcons.mapPin, size: 48, color: FlybyColors.textMuted),
                              const SizedBox(height: 12),
                              Text(
                                isArabic ? 'لم يتم العثور على فروع تطابق البحث' : 'No branches match your search',
                                style: const TextStyle(fontSize: 14, color: FlybyColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: branches.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final branch = branches[index];
                        final isSelected = selectedBranch?.id == branch.id;
                        return BranchCard(
                          branch: branch,
                          isArabic: isArabic,
                          isSelected: isSelected,
                          onSelect: () {
                            ref.read(cartProvider.notifier).selectBranch(branch);
                            showFlybyToast(
                              context,
                              isArabic
                                  ? 'تم اختيار ${branch.nameAr} لاستلام الطلب'
                                  : 'Selected ${branch.nameEn} for pickup',
                            );
                          },
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
