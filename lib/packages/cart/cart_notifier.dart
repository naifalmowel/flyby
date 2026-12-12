import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../shared_models/branch_model.dart';
import '../shared_models/cart_item_model.dart';
import '../shared_models/product_model.dart';

class CartState {
  final List<CartItemModel> items;
  final BranchModel? selectedBranch;

  const CartState({
    this.items = const [],
    this.selectedBranch,
  });

  double get subtotal => items.fold(0.0, (sum, item) => sum + item.totalPrice);
  int get itemCount => items.fold(0, (count, item) => count + item.quantity);
  bool get isEmpty => items.isEmpty;

  CartState copyWith({
    List<CartItemModel>? items,
    BranchModel? selectedBranch,
    bool clearBranch = false,
  }) {
    return CartState(
      items: items ?? this.items,
      selectedBranch: clearBranch ? null : (selectedBranch ?? this.selectedBranch),
    );
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<CartState> {
  static const String _cartStorageKey = 'flyby_cart_data';

  CartNotifier() : super(const CartState()) {
    _loadCart();
  }

  Future<void> _loadCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final rawData = prefs.getString(_cartStorageKey);
      if (rawData != null) {
        final List<dynamic> decoded = jsonDecode(rawData);
        final items = decoded.map((e) => CartItemModel.fromJson(e as Map<String, dynamic>)).toList();
        state = state.copyWith(items: items);
      }
    } catch (_) {}
  }

  Future<void> _saveCart() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(state.items.map((e) => e.toJson()).toList());
      await prefs.setString(_cartStorageKey, encoded);
    } catch (_) {}
  }

  void selectBranch(BranchModel branch) {
    state = state.copyWith(selectedBranch: branch);
  }

  void addToCart({
    required ProductModel product,
    ProductSizeModel? selectedSize,
    List<ProductAddOnModel> selectedAddOns = const [],
    int quantity = 1,
  }) {
    final uniqueId = '${product.id}_${selectedSize?.id ?? 'default'}_${selectedAddOns.map((a) => a.id).join('_')}';

    final existingIndex = state.items.indexWhere((item) => item.id == uniqueId);

    List<CartItemModel> updatedItems;
    if (existingIndex >= 0) {
      final existingItem = state.items[existingIndex];
      final newItem = existingItem.copyWith(quantity: existingItem.quantity + quantity);
      updatedItems = List.from(state.items)..[existingIndex] = newItem;
    } else {
      final newItem = CartItemModel(
        id: uniqueId,
        product: product,
        selectedSize: selectedSize,
        selectedAddOns: selectedAddOns,
        quantity: quantity,
        branchId: state.selectedBranch?.id,
      );
      updatedItems = [...state.items, newItem];
    }

    state = state.copyWith(items: updatedItems);
    _saveCart();
  }

  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(itemId);
      return;
    }
    final updatedItems = state.items.map((item) {
      if (item.id == itemId) {
        return item.copyWith(quantity: newQuantity);
      }
      return item;
    }).toList();

    state = state.copyWith(items: updatedItems);
    _saveCart();
  }

  void removeFromCart(String itemId) {
    final updatedItems = state.items.where((item) => item.id != itemId).toList();
    state = state.copyWith(items: updatedItems);
    _saveCart();
  }

  void clearCart() {
    state = state.copyWith(items: []);
    _saveCart();
  }
}
