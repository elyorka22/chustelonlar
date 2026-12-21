class CategoryItem {
  CategoryItem({
    required this.slug,
    required this.label,
    required this.shortLabel,
    required this.emoji,
  });

  final String slug;
  final String label;
  final String shortLabel;
  final String emoji;

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(
      slug: json['slug'] as String,
      label: json['label'] as String,
      shortLabel: json['shortLabel'] as String,
      emoji: json['emoji'] as String? ?? '📦',
    );
  }
}

class AdImageItem {
  AdImageItem({required this.fullUrl, required this.thumbUrl});

  final String fullUrl;
  final String thumbUrl;

  factory AdImageItem.fromJson(Map<String, dynamic> json) {
    return AdImageItem(
      fullUrl: json['fullUrl'] as String,
      thumbUrl: json['thumbUrl'] as String? ?? json['fullUrl'] as String,
    );
  }
}

class AdItem {
  AdItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.priceCurrency,
    required this.priceNegotiable,
    required this.latitude,
    required this.longitude,
    required this.district,
    required this.phone,
    required this.telegram,
    required this.status,
    required this.isTop,
    required this.isVip,
    required this.isUrgent,
    required this.isPaused,
    required this.views,
    required this.createdAt,
    required this.images,
    required this.sellerName,
  });

  final String id;
  final String title;
  final String description;
  final String category;
  final num price;
  final String priceCurrency;
  final bool priceNegotiable;
  final double latitude;
  final double longitude;
  final String district;
  final String phone;
  final String? telegram;
  final String status;
  final bool isTop;
  final bool isVip;
  final bool isUrgent;
  final bool isPaused;
  final int views;
  final String createdAt;
  final List<AdImageItem> images;
  final String sellerName;

  String get thumbUrl {
    if (images.isEmpty) {
      return '';
    }
    return images.first.thumbUrl;
  }

  factory AdItem.fromJson(Map<String, dynamic> json) {
    final imagesJson = json['images'] as List<dynamic>? ?? [];
    final createdBy = json['createdBy'] as Map<String, dynamic>?;
    return AdItem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      category: json['category'] as String,
      price: json['price'] as num? ?? 0,
      priceCurrency: json['priceCurrency'] as String? ?? 'UZS',
      priceNegotiable: json['priceNegotiable'] as bool? ?? false,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 41.0033,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 71.237,
      district: json['district'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      telegram: json['telegram'] as String?,
      status: json['status'] as String? ?? 'PENDING',
      isTop: json['isTop'] as bool? ?? false,
      isVip: json['isVip'] as bool? ?? false,
      isUrgent: json['isUrgent'] as bool? ?? false,
      isPaused: json['isPaused'] as bool? ?? false,
      views: json['views'] as int? ?? 0,
      createdAt: json['createdAt'] as String? ?? '',
      images: imagesJson
          .map((item) => AdImageItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      sellerName: createdBy?['name'] as String? ?? 'Sotuvchi',
    );
  }
}

class ChegirmaItem {
  ChegirmaItem({
    required this.id,
    required this.businessName,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.discountLabel,
    required this.category,
    required this.district,
    required this.address,
    required this.phone,
    required this.telegram,
    required this.validUntil,
    required this.status,
    required this.latitude,
    required this.longitude,
  });

  final String id;
  final String businessName;
  final String title;
  final String description;
  final String imageUrl;
  final String discountLabel;
  final String category;
  final String district;
  final String? address;
  final String phone;
  final String? telegram;
  final String validUntil;
  final String status;
  final double latitude;
  final double longitude;

  factory ChegirmaItem.fromJson(Map<String, dynamic> json) {
    return ChegirmaItem(
      id: json['id'] as String,
      businessName: json['businessName'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      discountLabel: json['discountLabel'] as String? ?? '',
      category: json['category'] as String? ?? 'other',
      district: json['district'] as String? ?? '',
      address: json['address'] as String?,
      phone: json['phone'] as String? ?? '',
      telegram: json['telegram'] as String?,
      validUntil: json['validUntil'] as String? ?? '',
      status: json['status'] as String? ?? 'PENDING',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 41.0033,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 71.237,
    );
  }
}

class UserProfile {
  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.coinBalance,
  });

  final String id;
  final String name;
  final String email;
  final String role;
  final int coinBalance;

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['role'] as String? ?? 'USER',
      coinBalance: json['coinBalance'] as int? ?? 0,
    );
  }
}
