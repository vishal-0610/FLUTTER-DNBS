import 'package:material_ui/material_ui.dart';
import '../services/app_controller.dart';
import '../widgets/design_components.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage(
      {super.key,
      required this.controller,
      required this.onSelect,
      this.initialCategory});
  final AppController controller;
  final ValueChanged<String> onSelect;
  final String? initialCategory;

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
      animation: controller,
      builder: (context, _) => Column(children: [
            const PageHeader(
                title: 'Categories',
                subtitle: 'Choose a topic to explore campus updates.'),
            Expanded(
                child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: dnbsCategories.length,
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 260,
                            mainAxisExtent: 150,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12),
                    itemBuilder: (context, i) {
                      final category = dnbsCategories[i];
                      final count = controller.notices
                          .where((n) => n.category == category)
                          .length;
                      return CategoryCard(
                          category: category,
                          count: count,
                          onTap: () => onSelect(category));
                    }))
          ]));
}
