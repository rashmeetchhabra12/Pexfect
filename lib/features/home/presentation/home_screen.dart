import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'home_controller.dart';
import 'widgets/pin_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    // Determine if we are near the bottom
    if (_scrollController.hasClients) {
        final maxScroll = _scrollController.position.maxScrollExtent;
        final currentScroll = _scrollController.position.pixels;
        if (maxScroll - currentScroll <= 500) {
           ref.read(homeFeedProvider.notifier).fetchMore();
        }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final feedState = ref.watch(homeFeedProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              floating: true,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              elevation: 0,
              centerTitle: true,
              title: Container(
                constraints: const BoxConstraints(maxWidth: 200),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     // In real Pinterest, "For You" is usually active and bold, "All" (or other categories) next to it
                     // We make a custom tab indicator look
                     _buildTab("All", false),
                     const SizedBox(width: 16),
                     _buildTab("For You", true),
                  ],
                ),
              ),
              bottom: PreferredSize(
                  preferredSize: Size.fromHeight(0), 
                  child: Container(), // Just spacing if needed
              ),
            ),
            feedState.when(
              data: (pins) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                sliver: SliverMasonryGrid.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childCount: pins.length,
                  itemBuilder: (context, index) {
                    return PinCard(
                      pin: pins[index],
                      onTap: () {
                        // Navigate to detail
                      },
                    );
                  },
                ),
              ),
              error: (err, stack) => SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Center(child: Text("Error: $err")),
                ),
              ),
              loading: () => const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
            ),
            // Add a bottom spacer for loading more indicator
            if (feedState.hasValue && feedState.isLoading)
              const SliverToBoxAdapter(
                 child: Padding(
                   padding: EdgeInsets.all(16.0),
                   child: Center(child: CircularProgressIndicator()),
                 ),
              )
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String text, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.grey,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          )
        ),
        const SizedBox(height: 4),
        if (isSelected)
          Container(
            height: 3, 
            width: 40,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(2)
            ),
          )
        else
          const SizedBox(height: 3),
      ],
    );
  }

}
