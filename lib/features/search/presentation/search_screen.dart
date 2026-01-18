import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              floating: true,
              backgroundColor: Colors.white,
              elevation: 0,
              title: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: const [
                    SizedBox(width: 16),
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Text('Search for ideas', style: TextStyle(color: Colors.grey, fontSize: 16)),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                child: Text("Ideas for you", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                     return Container(
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(16),
                         gradient: LinearGradient(
                           begin: Alignment.topLeft,
                           end: Alignment.bottomRight,
                           colors: [
                              Colors.primaries[index % Colors.primaries.length],
                              Colors.primaries[index % Colors.primaries.length].withOpacity(0.6),
                           ],
                         )
                       ),
                       child: Center(
                         child: Text(
                           "Category ${index + 1}", 
                           style: const TextStyle(
                             color: Colors.white, 
                             fontWeight: FontWeight.bold, 
                             fontSize: 18
                           )
                         )
                       ),
                     );
                  },
                  childCount: 8,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1.6,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
