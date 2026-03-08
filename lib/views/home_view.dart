import 'package:flutter/material.dart';
import 'package:news_app/widgets/categor_list_vew.dart';
import 'package:news_app/widgets/news_list_veiw.dart';
import 'package:news_app/widgets/news_list_view_bulider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('New', style: TextStyle(color: Colors.black)),
            Text('Cloud', style: TextStyle(color: Colors.orange)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          physics:BouncingScrollPhysics() ,
          slivers: [
            SliverToBoxAdapter(child: CategorListVew()),
            SliverToBoxAdapter(child: SizedBox(
              height: 32,
            ),
            ),
            NewsListViewBuilder(
              category: 'health',
            ),
             
           
          ],
        ),
      ),
    );
  }
  
}


