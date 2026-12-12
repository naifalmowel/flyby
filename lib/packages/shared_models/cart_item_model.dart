import 'product_model.dart';

class CartItemModel {
  final String id;
  final ProductModel product;
  final ProductSizeModel? selectedSize;
  final List<ProductAddOnModel> selectedAddOns;
  final int quantity;
  final String? branchId;

  const CartItemModel({
    required this.id,
    required this.product,
    this.selectedSize,
    this.selectedAddOns = const [],
    this.quantity = 1,
    this.branchId,
  });

  double get unitPrice {
    double base = product.getEffectivePrice(branchId);
    if (selectedSize != null) {
      base += selectedSize!.priceModifier;
    }
    for (final addOn in selectedAddOns) {
      base += addOn.price;
    }
    return base;
  }

  double get totalPrice => unitPrice * quantity;

  CartItemModel copyWith({
    int? quantity,
    ProductSizeModel? selectedSize,
    List<ProductAddOnModel>? selectedAddOns,
  }) {
    return CartItemModel(
      id: id,
      product: product,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedAddOns: selectedAddOns ?? this.selectedAddOns,
      quantity: quantity ?? this.quantity,
      branchId: branchId,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'product': product.toJson(),
        'selectedSize': selectedSize?.toJson(),
        'selectedAddOns': selectedAddOns.map((e) => e.toJson()).toList(),
        'quantity': quantity,
        'branchId': branchId,
      };

  factory CartItemModel.fromJson(Map<String, dynamic> json) => CartItemModel(
        id: json['id'] as String,
        product: ProductModel.fromJson(json['product'] as Map<String, dynamic>),
        selectedSize: json['selectedSize'] != null
            ? ProductSizeModel.fromJson(json['selectedSize'] as Map<String, dynamic>)
            : null,
        selectedAddOns: (json['selectedAddOns'] as List<dynamic>?)
                ?.map((e) => ProductAddOnModel.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        quantity: json['quantity'] as int? ?? 1,
        branchId: json['branchId'] as String?,
      );
}
