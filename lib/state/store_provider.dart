import 'package:flutter/widgets.dart';
import 'recipe_store.dart';

class StoreProvider extends InheritedNotifier<RecipeStore> {
  const StoreProvider({
    super.key,
    required RecipeStore store,
    required super.child,
  }) : super(notifier: store);

  static RecipeStore of(BuildContext context) {
    final provider = context
        .dependOnInheritedWidgetOfExactType<StoreProvider>();
    assert(provider != null, 'No StoreProvider found in widget tree');
    return provider!.notifier!;
  }

  /// Use this when you don't need to rebuild on changes (read-only access)
  static RecipeStore read(BuildContext context) {
    final provider = context.getInheritedWidgetOfExactType<StoreProvider>();
    assert(provider != null, 'No StoreProvider found in widget tree');
    return provider!.notifier!;
  }
}
