import 'errors.dart';

const String demoThumb =
    'https://placehold.co/400x300/dbeafe/1d4ed8?text=Chust+E%27lon';

final Map<String, dynamic> demoAdminUser = {
  'id': 'admin001',
  'name': 'Admin',
  'email': 'admin@chustelon.uz',
  'role': 'ADMIN',
  'coinBalance': 50,
};

final List<Map<String, dynamic>> demoUsers = [
  {
    'id': 'admin001',
    'name': 'Admin',
    'email': 'admin@chustelon.uz',
    'password': 'admin123456',
    'role': 'ADMIN',
    'coinBalance': 50,
  },
  {
    'id': 'user001',
    'name': 'Test Foydalanuvchi',
    'email': 'user@chustelon.uz',
    'password': 'user123456',
    'role': 'USER',
    'coinBalance': 10,
  },
  {
    'id': 'biz001',
    'name': 'Chust Market',
    'email': 'business@chustelon.uz',
    'password': 'user123456',
    'role': 'BUSINESS',
    'coinBalance': 20,
  },
];

final List<Map<String, dynamic>> demoCategories = [
  {
    'slug': 'AUTOMOBILES',
    'label': 'Avtomobillar',
    'shortLabel': 'Avtomobil',
    'emoji': '🚙',
    'pricingType': 'FREE',
    'isActive': true,
  },
  {
    'slug': 'REAL_ESTATE',
    'label': "Ko'chmas mulk",
    'shortLabel': 'Mulk',
    'emoji': '🏡',
    'pricingType': 'LIMITED_FREE',
    'isActive': true,
  },
  {
    'slug': 'ITEMS',
    'label': 'Sotiladigan buyumlar',
    'shortLabel': 'Buyumlar',
    'emoji': '📦',
    'pricingType': 'FREE',
    'isActive': true,
  },
  {
    'slug': 'OTHER',
    'label': "Boshqa e'lonlar",
    'shortLabel': 'Boshqa',
    'emoji': '📮',
    'pricingType': 'FREE',
    'isActive': true,
  },
];

Map<String, dynamic> demoAd({
  required String id,
  required String title,
  required String district,
  required String category,
  required String status,
  required int views,
}) {
  return {
    'id': id,
    'title': title,
    'district': district,
    'category': category,
    'status': status,
    'views': views,
    'images': [
      {'thumbUrl': demoThumb, 'fullUrl': demoThumb},
    ],
  };
}

final List<Map<String, dynamic>> demoAds = [
  demoAd(
    id: 'ad001',
    title: 'Toyota Camry 2018 — ideal holatda',
    district: 'Markaz',
    category: 'AUTOMOBILES',
    status: 'APPROVED',
    views: 120,
  ),
  demoAd(
    id: 'ad002',
    title: '3 xonali kvartira sotiladi — Markaz',
    district: 'Markaz',
    category: 'REAL_ESTATE',
    status: 'APPROVED',
    views: 98,
  ),
  demoAd(
    id: 'ad003',
    title: 'iPhone 15 Pro Max 256GB',
    district: 'Yangi hayot',
    category: 'ITEMS',
    status: 'APPROVED',
    views: 76,
  ),
  demoAd(
    id: 'ad004',
    title: 'Chevrolet Cobalt 2020',
    district: 'Oltinsoy',
    category: 'AUTOMOBILES',
    status: 'APPROVED',
    views: 88,
  ),
  demoAd(
    id: 'adpending',
    title: "Kutilayotgan e'lon — test",
    district: 'Markaz',
    category: 'OTHER',
    status: 'PENDING',
    views: 0,
  ),
];

final List<Map<String, dynamic>> demoChegirmalar = [
  {
    'id': 'cheg001',
    'businessName': 'Chust Market',
    'title': 'Oziq-ovqatga 20% chegirma',
    'status': 'APPROVED',
    'discountLabel': '-20%',
  },
  {
    'id': 'chegpending',
    'businessName': "Go'zallik saloni",
    'title': 'Soch turmagiga aksiya',
    'status': 'PENDING',
    'discountLabel': '-30%',
  },
];

final List<Map<String, dynamic>> demoReports = [
  {
    'id': 'rep001',
    'adTitle': 'iPhone 15 Pro Max 256GB',
    'userName': 'Test Foydalanuvchi',
    'reason': "Narx noto'g'ri ko'rsatilgan, tekshirib bering.",
  },
];

final Map<String, dynamic> demoSettings = {
  'coinValueUzs': 10000,
  'topPromotionCost': 5,
  'vipPromotionCost': 8,
  'urgentPromotionCost': 3,
  'chegirmaListingCost': 2,
  'newUserWelcomeBonus': 3,
  'newBusinessWelcomeBonus': 5,
  'freeListingsLimit': 2,
};

Map<String, dynamic>? findDemoUserByEmail(String email) {
  for (final user in demoUsers) {
    if (user['email'] == email) return user;
  }
  return null;
}

Map<String, dynamic> publicDemoUser(Map<String, dynamic> user) {
  return {
    'id': user['id'],
    'name': user['name'],
    'email': user['email'],
    'role': user['role'],
    'coinBalance': user['coinBalance'],
  };
}

Map<String, dynamic> demoAnalytics() {
  final ads = demoAds.where((ad) => ad['status'] != 'DELETED').toList();
  final districts = [
    'Markaz',
    'Yangi hayot',
    'Qorasaroy',
    'Oltinsoy',
    "Bog'iston",
    'Chust tumani',
  ];
  return {
    'totalUsers': demoUsers.length,
    'totalAds': ads.length,
    'pendingAds': ads.where((ad) => ad['status'] == 'PENDING').length,
    'approvedAds': ads.where((ad) => ad['status'] == 'APPROVED').length,
    'rejectedAds': ads.where((ad) => ad['status'] == 'REJECTED').length,
    'totalViews': ads.fold<int>(0, (sum, ad) => sum + (ad['views'] as int)),
    'pendingChegirmalar':
        demoChegirmalar.where((item) => item['status'] == 'PENDING').length,
    'reportsCount': demoReports.length,
    'categoryStats': demoCategories.map((category) {
      return {
        'category': category['label'],
        'count': ads.where((ad) => ad['category'] == category['slug']).length,
      };
    }).toList(),
    'districtStats': districts.map((district) {
      final count = ads.where((ad) => ad['district'] == district).length;
      return {
        'district': district,
        'count': count,
        'percentage': ads.isEmpty ? 0 : ((count / ads.length) * 100).round(),
      };
    }).toList(),
  };
}

dynamic demoGet(String path) {
  if (path == '/api/auth/me') {
    return {'user': demoAdminUser};
  }
  if (path == '/api/admin/analytics') {
    return demoAnalytics();
  }
  if (path == '/api/admin/ads') {
    return demoAds.where((ad) => ad['status'] != 'DELETED').toList();
  }
  if (path == '/api/admin/users') {
    return demoUsers.map(publicDemoUser).toList();
  }
  if (path == '/api/admin/categories') {
    return demoCategories;
  }
  if (path == '/api/admin/chegirmalar') {
    return demoChegirmalar;
  }
  if (path == '/api/admin/reports') {
    return demoReports;
  }
  if (path == '/api/admin/monetization') {
    return demoSettings;
  }
  throw ApiException('Demo rejimda bu so\'rov yo\'q');
}

dynamic demoPost(String path, [Map<String, dynamic>? body]) {
  final data = body ?? {};
  if (path == '/api/auth/login') {
    final user = findDemoUserByEmail('${data['email']}');
    if (user == null || user['password'] != data['password']) {
      throw ApiException("Email yoki parol noto'g'ri");
    }
    if (user['role'] != 'ADMIN' && user['role'] != 'MODERATOR') {
      throw ApiException('Faqat admin yoki moderator kira oladi');
    }
    return {'token': 'demo-admin', 'user': publicDemoUser(user)};
  }
  if (path == '/api/auth/logout') {
    return {'success': true};
  }
  if (path.startsWith('/api/admin/ads/') && path.endsWith('/moderate')) {
    final id = path.split('/')[4];
    for (final ad in demoAds) {
      if (ad['id'] == id) {
        ad['status'] = data['action'] == 'approve' ? 'APPROVED' : 'REJECTED';
        return {'success': true, 'ad': ad};
      }
    }
    throw ApiException("E'lon topilmadi");
  }
  if (path.startsWith('/api/admin/chegirmalar/') && path.endsWith('/moderate')) {
    final id = path.split('/')[4];
    for (final item in demoChegirmalar) {
      if (item['id'] == id) {
        item['status'] = data['action'] == 'approve' ? 'APPROVED' : 'REJECTED';
        return {'success': true, 'item': item};
      }
    }
    throw ApiException('Chegirma topilmadi');
  }
  if (path.startsWith('/api/admin/users/') && path.endsWith('/coins')) {
    final id = path.split('/')[4];
    for (final user in demoUsers) {
      if (user['id'] == id) {
        user['coinBalance'] =
            (user['coinBalance'] as int) + (data['amount'] as int? ?? 0);
        return {'user': publicDemoUser(user)};
      }
    }
    throw ApiException('Foydalanuvchi topilmadi');
  }
  if (path == '/api/admin/categories') {
    final category = {
      'slug': '${data['slug'] ?? ''}'.toUpperCase(),
      'label': data['label'] ?? '',
      'shortLabel': data['shortLabel'] ?? data['label'] ?? '',
      'emoji': '📦',
      'pricingType': 'FREE',
      'isActive': true,
    };
    demoCategories.add(category);
    return category;
  }
  throw ApiException('Demo rejimda bu so\'rov yo\'q');
}

dynamic demoPatch(String path, Map<String, dynamic> body) {
  if (path.startsWith('/api/admin/users/')) {
    final id = path.split('/')[4];
    for (final user in demoUsers) {
      if (user['id'] == id) {
        if (body['role'] != null) user['role'] = body['role'];
        return {'user': publicDemoUser(user)};
      }
    }
    throw ApiException('Foydalanuvchi topilmadi');
  }
  if (path.startsWith('/api/admin/categories/')) {
    final slug = path.split('/')[4];
    for (final category in demoCategories) {
      if (category['slug'] == slug) {
        if (body['isActive'] != null) category['isActive'] = body['isActive'];
        return category;
      }
    }
    throw ApiException('Kategoriya topilmadi');
  }
  if (path == '/api/admin/monetization') {
    body.forEach((key, value) {
      demoSettings[key] = value;
    });
    return demoSettings;
  }
  throw ApiException('Demo rejimda bu so\'rov yo\'q');
}

dynamic demoDelete(String path) {
  if (path.startsWith('/api/admin/ads/')) {
    final id = path.split('/')[4];
    for (final ad in demoAds) {
      if (ad['id'] == id) ad['status'] = 'DELETED';
    }
    return {'success': true};
  }
  if (path.startsWith('/api/admin/reports/')) {
    final id = path.split('/')[4];
    demoReports.removeWhere((item) => item['id'] == id);
    return {'success': true};
  }
  throw ApiException('Demo rejimda bu so\'rov yo\'q');
}
