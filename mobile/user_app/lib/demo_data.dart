import 'errors.dart';
import 'session.dart';

const String demoImage =
    'https://placehold.co/800x600/dbeafe/1d4ed8?text=Chust+E%27lon';
const String demoThumb =
    'https://placehold.co/400x300/dbeafe/1d4ed8?text=Chust+E%27lon';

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
  },
  {
    'slug': 'REAL_ESTATE',
    'label': "Ko'chmas mulk",
    'shortLabel': 'Mulk',
    'emoji': '🏡',
  },
  {
    'slug': 'ITEMS',
    'label': 'Sotiladigan buyumlar',
    'shortLabel': 'Buyumlar',
    'emoji': '📦',
  },
  {
    'slug': 'OTHER',
    'label': "Boshqa e'lonlar",
    'shortLabel': 'Boshqa',
    'emoji': '📮',
  },
];

Map<String, dynamic> demoAd({
  required String id,
  required String title,
  required String description,
  required String category,
  required num price,
  required String district,
  required String phone,
  required String createdById,
  required String sellerName,
  String? telegram,
  bool priceNegotiable = false,
  bool isTop = false,
  bool isVip = false,
  bool isUrgent = false,
  int views = 40,
  double lat = 41.0033,
  double lng = 71.2370,
  String status = 'APPROVED',
}) {
  return {
    'id': id,
    'title': title,
    'description': description,
    'category': category,
    'price': price,
    'priceCurrency': 'UZS',
    'priceNegotiable': priceNegotiable,
    'latitude': lat,
    'longitude': lng,
    'district': district,
    'phone': phone,
    'telegram': telegram,
    'status': status,
    'isTop': isTop,
    'isVip': isVip,
    'isUrgent': isUrgent,
    'isPaused': false,
    'views': views,
    'createdAt': '2026-12-20T10:00:00.000Z',
    'createdById': createdById,
    'createdBy': {'id': createdById, 'name': sellerName},
    'images': [
      {'fullUrl': demoImage, 'thumbUrl': demoThumb},
    ],
  };
}

final List<Map<String, dynamic>> demoAds = [
  demoAd(
    id: 'ad001',
    title: 'Toyota Camry 2018 — ideal holatda',
    description:
        "Toyota Camry 2018 yil, 85 000 km yurgan. To'liq xizmat ko'rsatilgan, barcha hujjatlari tayyor.",
    category: 'AUTOMOBILES',
    price: 185000000,
    district: 'Markaz',
    phone: '+998901234567',
    telegram: 'camry_seller',
    createdById: 'admin001',
    sellerName: 'Admin',
    isTop: true,
    views: 120,
    lat: 41.0083,
    lng: 71.2340,
  ),
  demoAd(
    id: 'ad002',
    title: '3 xonali kvartira sotiladi — Markaz',
    description:
        "Chust markazida 3 xonali kvartira. 75 kv.m, 5-qavat, lift bor. Remont qilingan.",
    category: 'REAL_ESTATE',
    price: 450000000,
    district: 'Markaz',
    phone: '+998907654321',
    createdById: 'user001',
    sellerName: 'Test Foydalanuvchi',
    isVip: true,
    views: 98,
    lat: 41.0013,
    lng: 71.2410,
  ),
  demoAd(
    id: 'ad003',
    title: 'iPhone 15 Pro Max 256GB',
    description:
        'iPhone 15 Pro Max, 256GB, Natural Titanium. 3 oy ishlatilgan, quti bilan.',
    category: 'ITEMS',
    price: 14500000,
    district: 'Yangi hayot',
    phone: '+998909876543',
    telegram: 'iphone_chust',
    createdById: 'user001',
    sellerName: 'Test Foydalanuvchi',
    views: 76,
    lat: 41.0113,
    lng: 71.2390,
  ),
  demoAd(
    id: 'ad004',
    title: 'Samsung 55" Smart TV',
    description: "Samsung 55 dyuymli Smart TV, 4K UHD. 1 yil ishlatilgan.",
    category: 'ITEMS',
    price: 3500000,
    district: 'Qorasaroy',
    phone: '+998901112233',
    createdById: 'admin001',
    sellerName: 'Admin',
    views: 54,
    lat: 40.9973,
    lng: 71.2320,
  ),
  demoAd(
    id: 'ad005',
    title: "Ishchi qidirilmoqda — do'kon sotuvchisi",
    description: "Chust markazidagi do'konga tajribali sotuvchi kerak.",
    category: 'OTHER',
    price: 0,
    priceNegotiable: true,
    district: 'Markaz',
    phone: '+998903334455',
    createdById: 'biz001',
    sellerName: 'Chust Market',
    views: 33,
    lat: 41.0063,
    lng: 71.2430,
  ),
  demoAd(
    id: 'ad006',
    title: 'Chevrolet Cobalt 2020',
    description: 'Chevrolet Cobalt 2020, 45 000 km. Gaz + benzin.',
    category: 'AUTOMOBILES',
    price: 95000000,
    district: 'Oltinsoy',
    phone: '+998905556677',
    createdById: 'user001',
    sellerName: 'Test Foydalanuvchi',
    views: 88,
    lat: 41.0133,
    lng: 71.2290,
  ),
  demoAd(
    id: 'ad007',
    title: '2 xonali uy sotiladi',
    description: "2 xonali mustaqil uy, 4 sotix. Bog'cha va garaj bor.",
    category: 'REAL_ESTATE',
    price: 280000000,
    district: "Bog'iston",
    phone: '+998907778899',
    createdById: 'admin001',
    sellerName: 'Admin',
    isUrgent: true,
    views: 64,
    lat: 40.9943,
    lng: 71.2440,
  ),
  demoAd(
    id: 'ad008',
    title: 'Velosiped — yangi',
    description: "Sport velosiped, yangi, quti bilan. 21 pog'onali.",
    category: 'ITEMS',
    price: 2500000,
    district: 'Chust tumani',
    phone: '+998909990011',
    createdById: 'user001',
    sellerName: 'Test Foydalanuvchi',
    views: 21,
    lat: 41.0073,
    lng: 71.2350,
  ),
];

final List<Map<String, dynamic>> demoChegirmalar = [
  {
    'id': 'cheg001',
    'businessName': 'Chust Market',
    'title': 'Oziq-ovqatga 20% chegirma',
    'description':
        "Hafta oxirigacha barcha oziq-ovqat mahsulotlariga 20% chegirma.",
    'imageUrl': demoImage,
    'discountLabel': '-20%',
    'category': 'food',
    'district': 'Markaz',
    'address': "Mustaqillik ko'chasi 12",
    'phone': '+998901234000',
    'telegram': 'chust_market',
    'validUntil': '2027-01-10T00:00:00.000Z',
    'status': 'APPROVED',
    'latitude': 41.0053,
    'longitude': 71.2360,
  },
  {
    'id': 'cheg002',
    'businessName': "Go'zallik saloni",
    'title': 'Soch turmagiga aksiya',
    'description': 'Yangi mijozlar uchun soch turmagi 30% arzonroq.',
    'imageUrl': demoImage,
    'discountLabel': '-30%',
    'category': 'beauty',
    'district': 'Yangi hayot',
    'address': 'Yangi hayot 5',
    'phone': '+998909990000',
    'telegram': null,
    'validUntil': '2027-01-05T00:00:00.000Z',
    'status': 'APPROVED',
    'latitude': 41.0003,
    'longitude': 71.2390,
  },
  {
    'id': 'cheg003',
    'businessName': 'Tech House',
    'title': 'Telefon aksessuarlariga chegirma',
    'description': 'G\'ilof va quvvatlagichlarga 15% chegirma.',
    'imageUrl': demoImage,
    'discountLabel': '-15%',
    'category': 'tech',
    'district': 'Markaz',
    'address': 'Bozor yonida',
    'phone': '+998901110000',
    'telegram': 'tech_house',
    'validUntil': '2027-01-20T00:00:00.000Z',
    'status': 'APPROVED',
    'latitude': 41.0023,
    'longitude': 71.2380,
  },
];

final List<String> demoFavoriteIds = [];

Map<String, dynamic>? findDemoUserByEmail(String email) {
  for (final user in demoUsers) {
    if (user['email'] == email) return user;
  }
  return null;
}

Map<String, dynamic>? findDemoUserById(String id) {
  for (final user in demoUsers) {
    if (user['id'] == id) return user;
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

Map<String, dynamic>? currentDemoUser() {
  final token = session.token;
  if (token == null || !token.startsWith('demo-')) return null;
  return findDemoUserById(token.substring(5));
}

Uri demoUri(String path) {
  return Uri.parse('http://demo$path');
}

List<Map<String, dynamic>> filterDemoAds({
  String search = '',
  String category = '',
  String district = '',
  String sort = 'newest',
}) {
  var list = demoAds
      .where((ad) => ad['status'] == 'APPROVED' && ad['isPaused'] != true)
      .toList();
  if (search.isNotEmpty) {
    final query = search.toLowerCase();
    list = list.where((ad) {
      final title = (ad['title'] as String).toLowerCase();
      final description = (ad['description'] as String).toLowerCase();
      final adDistrict = (ad['district'] as String).toLowerCase();
      return title.contains(query) ||
          description.contains(query) ||
          adDistrict.contains(query);
    }).toList();
  }
  if (category.isNotEmpty) {
    list = list.where((ad) => ad['category'] == category).toList();
  }
  if (district.isNotEmpty) {
    list = list.where((ad) => ad['district'] == district).toList();
  }
  list.sort((a, b) {
    if (sort == 'popular') {
      return (b['views'] as int).compareTo(a['views'] as int);
    }
    if (sort == 'price_asc') {
      return (a['price'] as num).compareTo(b['price'] as num);
    }
    if (sort == 'price_desc') {
      return (b['price'] as num).compareTo(a['price'] as num);
    }
    if (a['isTop'] != b['isTop']) return a['isTop'] == true ? -1 : 1;
    if (a['isVip'] != b['isVip']) return a['isVip'] == true ? -1 : 1;
    return (b['createdAt'] as String).compareTo(a['createdAt'] as String);
  });
  return list;
}

dynamic demoGet(String path) {
  final uri = demoUri(path);
  final clean = uri.path;

  if (clean == '/api/categories') {
    return demoCategories;
  }
  if (clean == '/api/ads') {
    return {
      'data': filterDemoAds(
        search: uri.queryParameters['search'] ?? '',
        category: uri.queryParameters['category'] ?? '',
        district: uri.queryParameters['district'] ?? '',
        sort: uri.queryParameters['sort'] ?? 'newest',
      ),
    };
  }
  if (clean == '/api/ads/map') {
    return filterDemoAds().map((ad) {
      return {
        'id': ad['id'],
        'title': ad['title'],
        'price': ad['price'],
        'priceCurrency': ad['priceCurrency'],
        'priceNegotiable': ad['priceNegotiable'],
        'latitude': ad['latitude'],
        'longitude': ad['longitude'],
      };
    }).toList();
  }
  if (clean.startsWith('/api/ads/') && clean.endsWith('/favorite')) {
    final id = clean.split('/')[3];
    return {'favorited': demoFavoriteIds.contains(id)};
  }
  if (clean.startsWith('/api/ads/')) {
    final id = clean.split('/')[3];
    for (final ad in demoAds) {
      if (ad['id'] == id) return {'ad': ad, 'similar': []};
    }
    throw ApiException("E'lon topilmadi");
  }
  if (clean == '/api/chegirmalar') {
    final category = uri.queryParameters['category'] ?? '';
    return demoChegirmalar.where((item) {
      if (item['status'] != 'APPROVED') return false;
      if (category.isEmpty) return true;
      return item['category'] == category;
    }).toList();
  }
  if (clean.startsWith('/api/chegirmalar/')) {
    final id = clean.split('/')[3];
    for (final item in demoChegirmalar) {
      if (item['id'] == id) return item;
    }
    throw ApiException('Chegirma topilmadi');
  }
  if (clean == '/api/auth/me') {
    final user = currentDemoUser();
    if (user == null) throw ApiException('Avtorizatsiya talab qilinadi');
    return {'user': publicDemoUser(user)};
  }
  if (clean == '/api/me/ads') {
    final user = currentDemoUser();
    if (user == null) throw ApiException('Avtorizatsiya talab qilinadi');
    return demoAds.where((ad) => ad['createdById'] == user['id']).toList();
  }
  if (clean == '/api/me/favorites') {
    return demoAds.where((ad) => demoFavoriteIds.contains(ad['id'])).toList();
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
    return {
      'token': 'demo-${user['id']}',
      'user': publicDemoUser(user),
    };
  }
  if (path == '/api/auth/register') {
    final email = '${data['email']}';
    if (findDemoUserByEmail(email) != null) {
      throw ApiException('Bu email band');
    }
    final user = {
      'id': 'user${demoUsers.length + 1}',
      'name': data['name'] ?? 'Yangi user',
      'email': email,
      'password': data['password'] ?? '',
      'role': 'USER',
      'coinBalance': 3,
    };
    demoUsers.add(user);
    return {
      'token': 'demo-${user['id']}',
      'user': publicDemoUser(user),
    };
  }
  if (path == '/api/auth/logout') {
    return {'success': true};
  }
  if (path == '/api/me/business') {
    final user = currentDemoUser();
    if (user == null) throw ApiException('Avtorizatsiya talab qilinadi');
    user['role'] = 'BUSINESS';
    return {'user': publicDemoUser(user)};
  }
  if (path == '/api/ads') {
    final user = currentDemoUser();
    if (user == null) throw ApiException('Avtorizatsiya talab qilinadi');
    final ad = demoAd(
      id: 'ad${demoAds.length + 1}',
      title: '${data['title'] ?? ''}',
      description: '${data['description'] ?? ''}',
      category: '${data['category'] ?? 'OTHER'}',
      price: data['price'] as num? ?? 0,
      district: '${data['district'] ?? 'Markaz'}',
      phone: '${data['phone'] ?? ''}',
      telegram: data['telegram'] as String?,
      createdById: user['id'] as String,
      sellerName: user['name'] as String,
      priceNegotiable: data['priceNegotiable'] == true,
      status: 'PENDING',
    );
    demoAds.insert(0, ad);
    return {'ad': ad};
  }
  if (path.startsWith('/api/ads/') && path.endsWith('/favorite')) {
    final id = path.split('/')[3];
    if (demoFavoriteIds.contains(id)) {
      demoFavoriteIds.remove(id);
      return {'favorited': false};
    }
    demoFavoriteIds.add(id);
    return {'favorited': true};
  }
  if (path.startsWith('/api/ads/') && path.endsWith('/contact')) {
    return {'success': true};
  }
  if (path.startsWith('/api/ads/') && path.endsWith('/report')) {
    return {'success': true};
  }
  if (path.startsWith('/api/ads/') && path.endsWith('/promote')) {
    final id = path.split('/')[3];
    for (final ad in demoAds) {
      if (ad['id'] == id) {
        ad['isTop'] = true;
        return {'success': true};
      }
    }
    throw ApiException("E'lon topilmadi");
  }
  if (path == '/api/chegirmalar') {
    final item = {
      'id': 'cheg${demoChegirmalar.length + 1}',
      'businessName': data['businessName'] ?? '',
      'title': data['title'] ?? '',
      'description': data['description'] ?? '',
      'imageUrl': demoImage,
      'discountLabel': data['discountLabel'] ?? '',
      'category': data['category'] ?? 'other',
      'district': data['district'] ?? 'Markaz',
      'address': data['address'] ?? '',
      'phone': data['phone'] ?? '',
      'telegram': null,
      'validUntil': '2027-01-30T00:00:00.000Z',
      'status': 'PENDING',
      'latitude': 41.0033,
      'longitude': 71.2370,
    };
    demoChegirmalar.add(item);
    return item;
  }
  throw ApiException('Demo rejimda bu so\'rov yo\'q');
}

dynamic demoPatch(String path, Map<String, dynamic> body) {
  if (path.startsWith('/api/me/ads/')) {
    final id = path.split('/')[4];
    for (final ad in demoAds) {
      if (ad['id'] == id) {
        if (body['status'] != null) ad['status'] = body['status'];
        if (body['isPaused'] != null) ad['isPaused'] = body['isPaused'];
        return {'ad': ad};
      }
    }
    throw ApiException("E'lon topilmadi");
  }
  throw ApiException('Demo rejimda bu so\'rov yo\'q');
}

dynamic demoDelete(String path) {
  if (path.startsWith('/api/me/ads/')) {
    final id = path.split('/')[4];
    demoAds.removeWhere((ad) => ad['id'] == id);
    return {'success': true};
  }
  throw ApiException('Demo rejimda bu so\'rov yo\'q');
}

List<Map<String, dynamic>> demoUploadImages(int count) {
  final images = <Map<String, dynamic>>[];
  for (var i = 0; i < count; i++) {
    images.add({'fullUrl': demoImage, 'thumbUrl': demoThumb});
  }
  return images;
}
