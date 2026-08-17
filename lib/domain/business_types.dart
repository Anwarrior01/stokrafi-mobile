/// The 17 onboarding business verticals required by the product brief, mapped to
/// the backend template keys used during manager signup.
class BusinessTypes {
  static const Map<String, String> displayToKey = {
    'Coffee Shop / Café': 'COFFEE_SHOP',
    'Fast Food': 'FAST_FOOD',
    'Restaurant': 'RESTAURANT',
    'Bakery / Pastry Shop': 'BAKERY',
    'Grocery / Mini Market': 'GROCERY',
    'Bookstore & Stationery': 'BOOKSTORE',
    'Clothing & Shoes Store': 'CLOTHING',
    'Electronics & Accessories': 'ELECTRONICS',
    'Cosmetics & Beauty Store': 'COSMETICS',
    'Pharmacy / Parapharmacy': 'PHARMACY',
    'Hardware & Tools Store': 'HARDWARE',
    'Flower & Plant Shop': 'FLORIST',
    'Pet Shop': 'PET_SHOP',
    'Toy Store': 'TOY_STORE',
    'Home & Furniture Store': 'HOME_FURNITURE',
    'Auto Parts Store': 'AUTO_PARTS',
    'General Retail Store': 'GENERAL_RETAIL',
    'Custom Business': 'CUSTOM',
  };

  static List<String> get all => displayToKey.keys.toList();
}
