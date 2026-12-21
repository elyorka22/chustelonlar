const express = require("express");
const cors = require("cors");
const multer = require("multer");
const bcrypt = require("bcryptjs");
const fs = require("fs");
const path = require("path");
const crypto = require("crypto");

const PORT = Number(process.env.PORT || 4000);
const DATA_DIR = path.join(__dirname, "data");
const DATA_FILE = path.join(DATA_DIR, "db.json");
const UPLOAD_DIR = path.join(__dirname, "uploads");
const PLACEHOLDER =
  "https://placehold.co/800x600/e2e8f0/64748b?text=Chust+E%27lon";
const PLACEHOLDER_THUMB =
  "https://placehold.co/400x300/e2e8f0/64748b?text=Chust+E%27lon";
const MAP_CENTER = { lat: 41.0033, lng: 71.237 };
const DISTRICTS = [
  "Markaz",
  "Yangi hayot",
  "Qorasaroy",
  "Oltinsoy",
  "Bog'iston",
  "Chust tumani",
];

if (!fs.existsSync(DATA_DIR)) fs.mkdirSync(DATA_DIR, { recursive: true });
if (!fs.existsSync(UPLOAD_DIR)) fs.mkdirSync(UPLOAD_DIR, { recursive: true });

function newId() {
  return crypto.randomBytes(8).toString("hex");
}

function nowIso() {
  return new Date().toISOString();
}

function publicUser(user) {
  return {
    id: user.id,
    name: user.name,
    email: user.email,
    image: user.image || null,
    role: user.role,
    coinBalance: user.coinBalance,
    totalCoinsPurchased: user.totalCoinsPurchased,
    totalCoinsSpent: user.totalCoinsSpent,
    createdAt: user.createdAt,
    hasPassword: Boolean(user.password),
  };
}

function defaultSettings() {
  return {
    coinValueUzs: 10000,
    topPromotionCost: 5,
    vipPromotionCost: 8,
    urgentPromotionCost: 3,
    freeListingsLimit: 2,
    renewListingCost: 1,
    topDurationDays: 7,
    vipDurationDays: 7,
    urgentDurationDays: 7,
    chegirmaListingCost: 2,
    newUserWelcomeBonus: 3,
    newBusinessWelcomeBonus: 5,
    contactTelegram: "chustelon_admin",
    contactPhone: "+998901112233",
    contactWhatsapp: "+998901112233",
  };
}

function seedDatabase() {
  const adminPassword = bcrypt.hashSync("admin123456", 10);
  const userPassword = bcrypt.hashSync("user123456", 10);
  const adminId = "admin001";
  const userId = "user001";
  const createdAt = nowIso();

  const categories = [
    {
      slug: "AUTOMOBILES",
      label: "Avtomobillar",
      shortLabel: "Avtomobil",
      emoji: "🚙",
      iconBg: "bg-blue-100",
      imageUrl: null,
      sortOrder: 0,
      isActive: true,
      pricingType: "FREE",
      listingCoinCost: 0,
      freeLimit: 0,
    },
    {
      slug: "REAL_ESTATE",
      label: "Ko'chmas mulk",
      shortLabel: "Mulk",
      emoji: "🏡",
      iconBg: "bg-emerald-100",
      imageUrl: null,
      sortOrder: 1,
      isActive: true,
      pricingType: "LIMITED_FREE",
      listingCoinCost: 2,
      freeLimit: 2,
    },
    {
      slug: "ITEMS",
      label: "Sotiladigan buyumlar",
      shortLabel: "Buyumlar",
      emoji: "📦",
      iconBg: "bg-orange-100",
      imageUrl: null,
      sortOrder: 2,
      isActive: true,
      pricingType: "FREE",
      listingCoinCost: 0,
      freeLimit: 0,
    },
    {
      slug: "OTHER",
      label: "Boshqa e'lonlar",
      shortLabel: "Boshqa",
      emoji: "📮",
      iconBg: "bg-purple-100",
      imageUrl: null,
      sortOrder: 3,
      isActive: true,
      pricingType: "FREE",
      listingCoinCost: 0,
      freeLimit: 0,
    },
  ];

  const sampleAds = [
    {
      title: "Toyota Camry 2018 — ideal holatda",
      description:
        "Toyota Camry 2018 yil, 85 000 km yurgan. To'liq xizmat ko'rsatilgan, barcha hujjatlari tayyor. Rang: oq. Ichki jihozlari to'liq.",
      category: "AUTOMOBILES",
      price: 185000000,
      district: "Markaz",
      phone: "+998901234567",
      telegram: "camry_seller",
      isPremium: true,
      isTop: true,
      latOffset: 0.005,
      lngOffset: -0.003,
    },
    {
      title: "3 xonali kvartira sotiladi — Markaz",
      description:
        "Chust markazida 3 xonali kvartira. 75 kv.m, 5-qavat, lift bor. Remont qilingan, mebellar bilan. Maktab va bozor yaqinida.",
      category: "REAL_ESTATE",
      price: 450000000,
      district: "Markaz",
      phone: "+998907654321",
      isPremium: true,
      isVip: true,
      latOffset: -0.002,
      lngOffset: 0.004,
    },
    {
      title: "iPhone 15 Pro Max 256GB",
      description:
        "iPhone 15 Pro Max, 256GB, Natural Titanium rang. 3 oy ishlatilgan, ideal holatda. Quti va aksessuarlar bilan.",
      category: "ITEMS",
      price: 14500000,
      district: "Yangi hayot",
      phone: "+998909876543",
      telegram: "iphone_chust",
      latOffset: 0.008,
      lngOffset: 0.002,
    },
    {
      title: 'Samsung 55" Smart TV',
      description:
        "Samsung 55 dyuymli Smart TV, 4K UHD. 1 yil ishlatilgan, muammosiz ishlaydi. Pult va quti bilan.",
      category: "ITEMS",
      price: 3500000,
      district: "Qorasaroy",
      phone: "+998901112233",
      latOffset: -0.006,
      lngOffset: -0.005,
    },
    {
      title: "Ishchi qidirilmoqda — do'kon sotuvchisi",
      description:
        "Chust markazidagi do'konga tajribali sotuvchi kerak. Maosh kelishiladi. Yotoqxona beriladi.",
      category: "OTHER",
      price: 0,
      priceNegotiable: true,
      district: "Markaz",
      phone: "+998903334455",
      latOffset: 0.003,
      lngOffset: 0.006,
    },
    {
      title: "Chevrolet Cobalt 2020",
      description:
        "Chevrolet Cobalt 2020, 45 000 km. Gaz + benzin. Ideal holatda, kreditga beriladi.",
      category: "AUTOMOBILES",
      price: 95000000,
      district: "Oltinsoy",
      phone: "+998905556677",
      latOffset: 0.01,
      lngOffset: -0.008,
    },
    {
      title: "2 xonali uy sotiladi",
      description:
        "2 xonali mustaqil uy, 4 sotix. Bog'cha va garaj bor. Remont qilingan.",
      category: "REAL_ESTATE",
      price: 280000000,
      district: "Bog'iston",
      phone: "+998907778899",
      isPremium: true,
      isUrgent: true,
      latOffset: -0.009,
      lngOffset: 0.007,
    },
    {
      title: "Velosiped — yangi",
      description: "Sport velosiped, yangi, quti bilan. 21 pog'onali.",
      category: "ITEMS",
      price: 2500000,
      district: "Chust tumani",
      phone: "+998909990011",
      latOffset: 0.004,
      lngOffset: -0.002,
    },
  ];

  const ads = sampleAds.map((ad, index) => ({
    id: "ad" + String(index + 1).padStart(3, "0"),
    title: ad.title,
    description: ad.description,
    category: ad.category,
    price: ad.price,
    priceCurrency: "UZS",
    priceNegotiable: Boolean(ad.priceNegotiable),
    latitude: MAP_CENTER.lat + ad.latOffset,
    longitude: MAP_CENTER.lng + ad.lngOffset,
    district: ad.district,
    phone: ad.phone,
    telegram: ad.telegram || null,
    status: "APPROVED",
    isPremium: Boolean(ad.isPremium),
    isTop: Boolean(ad.isTop),
    topUntil: ad.isTop ? new Date(Date.now() + 7 * 86400000).toISOString() : null,
    isVip: Boolean(ad.isVip),
    vipUntil: ad.isVip ? new Date(Date.now() + 7 * 86400000).toISOString() : null,
    isUrgent: Boolean(ad.isUrgent),
    urgentUntil: ad.isUrgent
      ? new Date(Date.now() + 7 * 86400000).toISOString()
      : null,
    isPaused: false,
    views: 40 + index * 17,
    contactClicks: 3 + index,
    listingCoinCost: 0,
    createdById: index % 2 === 0 ? adminId : userId,
    createdAt: new Date(Date.now() - index * 3600000 * 8).toISOString(),
    updatedAt: createdAt,
    images: [
      {
        id: "img" + index,
        fullUrl: PLACEHOLDER,
        thumbUrl: PLACEHOLDER_THUMB,
        order: 0,
      },
    ],
  }));

  ads.push({
    id: "adpending",
    title: "Kutilayotgan e'lon — test",
    description:
      "Bu e'lon admin tasdiqlashini kutmoqda. Moderatsiya testi uchun.",
    category: "OTHER",
    price: 1000000,
    priceCurrency: "UZS",
    priceNegotiable: false,
    latitude: MAP_CENTER.lat,
    longitude: MAP_CENTER.lng,
    district: "Markaz",
    phone: "+998900000000",
    telegram: null,
    status: "PENDING",
    isPremium: false,
    isTop: false,
    topUntil: null,
    isVip: false,
    vipUntil: null,
    isUrgent: false,
    urgentUntil: null,
    isPaused: false,
    views: 0,
    contactClicks: 0,
    listingCoinCost: 0,
    createdById: userId,
    createdAt,
    updatedAt: createdAt,
    images: [
      {
        id: "imgpending",
        fullUrl: PLACEHOLDER,
        thumbUrl: PLACEHOLDER_THUMB,
        order: 0,
      },
    ],
  });

  return {
    users: [
      {
        id: adminId,
        name: "Admin",
        email: "admin@chustelon.uz",
        password: adminPassword,
        role: "ADMIN",
        image: null,
        coinBalance: 50,
        totalCoinsPurchased: 50,
        totalCoinsSpent: 0,
        createdAt,
      },
      {
        id: userId,
        name: "Test Foydalanuvchi",
        email: "user@chustelon.uz",
        password: userPassword,
        role: "USER",
        image: null,
        coinBalance: 10,
        totalCoinsPurchased: 10,
        totalCoinsSpent: 0,
        createdAt,
      },
      {
        id: "biz001",
        name: "Chust Market",
        email: "business@chustelon.uz",
        password: userPassword,
        role: "BUSINESS",
        image: null,
        coinBalance: 20,
        totalCoinsPurchased: 20,
        totalCoinsSpent: 0,
        createdAt,
      },
    ],
    sessions: [],
    categories,
    ads,
    favorites: [],
    reports: [
      {
        id: "rep001",
        adId: "ad003",
        userId: userId,
        reason: "Narx noto'g'ri ko'rsatilgan, tekshirib bering.",
        createdAt,
      },
    ],
    chegirmalar: [
      {
        id: "cheg001",
        businessName: "Chust Market",
        title: "Oziq-ovqatga 20% chegirma",
        description:
          "Hafta oxirigacha barcha oziq-ovqat mahsulotlariga 20% chegirma. Manzil: Chust markazi.",
        imageUrl: PLACEHOLDER,
        imageUrls: [PLACEHOLDER],
        discountLabel: "-20%",
        category: "food",
        latitude: MAP_CENTER.lat + 0.002,
        longitude: MAP_CENTER.lng - 0.001,
        district: "Markaz",
        address: "Mustaqillik ko'chasi 12",
        phone: "+998901234000",
        telegram: "chust_market",
        validUntil: new Date(Date.now() + 20 * 86400000).toISOString(),
        status: "APPROVED",
        listingCoinCost: 0,
        views: 86,
        createdById: "biz001",
        createdAt,
        updatedAt: createdAt,
      },
      {
        id: "chegpending",
        businessName: "Go'zallik saloni",
        title: "Soch turmagiga aksiya",
        description: "Yangi mijozlar uchun soch turmagi 30% arzonroq.",
        imageUrl: PLACEHOLDER,
        imageUrls: [PLACEHOLDER],
        discountLabel: "-30%",
        category: "beauty",
        latitude: MAP_CENTER.lat - 0.003,
        longitude: MAP_CENTER.lng + 0.002,
        district: "Yangi hayot",
        address: "Yangi hayot 5",
        phone: "+998909990000",
        telegram: null,
        validUntil: new Date(Date.now() + 15 * 86400000).toISOString(),
        status: "PENDING",
        listingCoinCost: 2,
        views: 0,
        createdById: "biz001",
        createdAt,
        updatedAt: createdAt,
      },
    ],
    transactions: [],
    settings: defaultSettings(),
  };
}

function loadDb() {
  if (!fs.existsSync(DATA_FILE)) {
    const seeded = seedDatabase();
    fs.writeFileSync(DATA_FILE, JSON.stringify(seeded, null, 2));
    return seeded;
  }
  return JSON.parse(fs.readFileSync(DATA_FILE, "utf8"));
}

function saveDb(db) {
  fs.writeFileSync(DATA_FILE, JSON.stringify(db, null, 2));
}

let db = loadDb();

function findUserByToken(token) {
  if (!token) return null;
  const session = db.sessions.find((item) => item.token === token);
  if (!session) return null;
  return db.users.find((user) => user.id === session.userId) || null;
}

function authRequired(req, res, next) {
  const header = req.headers.authorization || "";
  const token = header.startsWith("Bearer ") ? header.slice(7) : "";
  const user = findUserByToken(token);
  if (!user) {
    return res.status(401).json({ error: "Avtorizatsiya talab qilinadi" });
  }
  if (user.role === "BANNED") {
    return res.status(403).json({ error: "Hisobingiz bloklangan" });
  }
  req.user = user;
  req.token = token;
  next();
}

function staffRequired(req, res, next) {
  authRequired(req, res, function () {
    if (req.user.role !== "ADMIN" && req.user.role !== "MODERATOR") {
      return res.status(403).json({ error: "Ruxsat yo'q" });
    }
    next();
  });
}

function adminRequired(req, res, next) {
  authRequired(req, res, function () {
    if (req.user.role !== "ADMIN") {
      return res.status(403).json({ error: "Ruxsat yo'q" });
    }
    next();
  });
}

function attachAd(ad) {
  const owner = db.users.find((user) => user.id === ad.createdById);
  const favoritesCount = db.favorites.filter((item) => item.adId === ad.id).length;
  return {
    ...ad,
    createdBy: {
      id: owner ? owner.id : ad.createdById,
      name: owner ? owner.name : null,
      image: owner ? owner.image : null,
    },
    _count: { favorites: favoritesCount },
  };
}

function expirePromotions() {
  const now = Date.now();
  db.ads.forEach((ad) => {
    if (ad.isTop && ad.topUntil && new Date(ad.topUntil).getTime() < now) {
      ad.isTop = false;
      ad.topUntil = null;
    }
    if (ad.isVip && ad.vipUntil && new Date(ad.vipUntil).getTime() < now) {
      ad.isVip = false;
      ad.vipUntil = null;
    }
    if (ad.isUrgent && ad.urgentUntil && new Date(ad.urgentUntil).getTime() < now) {
      ad.isUrgent = false;
      ad.urgentUntil = null;
    }
  });
}

function listingCostFor(userId, categorySlug) {
  const category = db.categories.find((item) => item.slug === categorySlug);
  if (!category) {
    return { required: 0, reason: "FREE", freeRemaining: 0, pricingType: "FREE" };
  }
  const published = db.ads.filter(
    (ad) =>
      ad.createdById === userId &&
      ad.category === categorySlug &&
      ad.status !== "DELETED"
  ).length;
  if (category.pricingType === "FREE") {
    return { required: 0, reason: "FREE", freeRemaining: 0, pricingType: "FREE" };
  }
  if (category.pricingType === "LIMITED_FREE") {
    const freeLimit = category.freeLimit || db.settings.freeListingsLimit;
    const freeRemaining = Math.max(0, freeLimit - published);
    return {
      required: freeRemaining > 0 ? 0 : category.listingCoinCost || 0,
      reason: "LIMITED_FREE",
      freeRemaining,
      pricingType: "LIMITED_FREE",
    };
  }
  return {
    required: category.listingCoinCost || 0,
    reason: "PAID",
    freeRemaining: 0,
    pricingType: "PAID",
  };
}

function spendCoins(user, amount, type, description, adId) {
  if (amount <= 0) return;
  if (user.coinBalance < amount) {
    const error = new Error("INSUFFICIENT_COINS");
    throw error;
  }
  user.coinBalance -= amount;
  user.totalCoinsSpent += amount;
  db.transactions.unshift({
    id: newId(),
    userId: user.id,
    type,
    amount: -amount,
    description,
    adId: adId || null,
    createdAt: nowIso(),
  });
}

function addCoins(user, amount, type, description) {
  user.coinBalance += amount;
  if (type === "TOPUP") user.totalCoinsPurchased += amount;
  db.transactions.unshift({
    id: newId(),
    userId: user.id,
    type,
    amount,
    description,
    adId: null,
    createdAt: nowIso(),
  });
}

const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    cb(null, UPLOAD_DIR);
  },
  filename: function (req, file, cb) {
    const ext = path.extname(file.originalname || "").toLowerCase() || ".jpg";
    cb(null, Date.now() + "-" + newId() + ext);
  },
});

const upload = multer({
  storage,
  limits: { fileSize: 20 * 1024 * 1024 },
});

const app = express();
app.use(cors());
app.use(express.json({ limit: "10mb" }));
app.use("/uploads", express.static(UPLOAD_DIR));

app.get("/api/health", function (req, res) {
  res.json({ ok: true, name: "Chust E'lon API" });
});

app.post("/api/auth/register", function (req, res) {
  const name = String(req.body.name || "").trim();
  const email = String(req.body.email || "").trim().toLowerCase();
  const password = String(req.body.password || "");
  if (name.length < 2) return res.status(400).json({ error: "Ism kamida 2 ta belgidan iborat bo'lishi kerak" });
  if (!email.includes("@")) return res.status(400).json({ error: "Email noto'g'ri" });
  if (password.length < 8) return res.status(400).json({ error: "Parol kamida 8 ta belgidan iborat bo'lishi kerak" });
  if (db.users.find((user) => user.email === email)) {
    return res.status(400).json({ error: "Bu email allaqachon ro'yxatdan o'tgan" });
  }
  const user = {
    id: newId(),
    name,
    email,
    password: bcrypt.hashSync(password, 10),
    role: "USER",
    image: null,
    coinBalance: 0,
    totalCoinsPurchased: 0,
    totalCoinsSpent: 0,
    createdAt: nowIso(),
  };
  db.users.push(user);
  if (db.settings.newUserWelcomeBonus > 0) {
    addCoins(user, db.settings.newUserWelcomeBonus, "BONUS", "Xush kelibsiz bonusi");
  }
  const token = newId() + newId();
  db.sessions.push({ token, userId: user.id, createdAt: nowIso() });
  saveDb(db);
  res.json({ token, user: publicUser(user) });
});

app.post("/api/auth/login", function (req, res) {
  const email = String(req.body.email || "").trim().toLowerCase();
  const password = String(req.body.password || "");
  const user = db.users.find((item) => item.email === email);
  if (!user || !user.password || !bcrypt.compareSync(password, user.password)) {
    return res.status(400).json({ error: "Email yoki parol noto'g'ri" });
  }
  if (user.role === "BANNED") {
    return res.status(403).json({ error: "Hisobingiz bloklangan" });
  }
  const token = newId() + newId();
  db.sessions.push({ token, userId: user.id, createdAt: nowIso() });
  saveDb(db);
  res.json({ token, user: publicUser(user) });
});

app.get("/api/auth/me", authRequired, function (req, res) {
  res.json({ user: publicUser(req.user) });
});

app.post("/api/auth/logout", authRequired, function (req, res) {
  db.sessions = db.sessions.filter((item) => item.token !== req.token);
  saveDb(db);
  res.json({ success: true });
});

app.get("/api/categories", function (req, res) {
  const list = db.categories
    .filter((item) => item.isActive)
    .sort((a, b) => a.sortOrder - b.sortOrder);
  res.json(list);
});

app.get("/api/settings/public", function (req, res) {
  res.json({
    districts: DISTRICTS,
    mapCenter: MAP_CENTER,
    coinValueUzs: db.settings.coinValueUzs,
    contactTelegram: db.settings.contactTelegram,
    contactPhone: db.settings.contactPhone,
    contactWhatsapp: db.settings.contactWhatsapp,
    topPromotionCost: db.settings.topPromotionCost,
    vipPromotionCost: db.settings.vipPromotionCost,
    urgentPromotionCost: db.settings.urgentPromotionCost,
    chegirmaListingCost: db.settings.chegirmaListingCost,
  });
});

app.get("/api/ads", function (req, res) {
  expirePromotions();
  const search = String(req.query.search || "").toLowerCase();
  const category = String(req.query.category || "");
  const district = String(req.query.district || "");
  const sort = String(req.query.sort || "newest");
  const page = Math.max(1, Number(req.query.page || 1));
  const limit = Math.min(50, Math.max(1, Number(req.query.limit || 12)));
  const minPrice = req.query.minPrice !== undefined ? Number(req.query.minPrice) : null;
  const maxPrice = req.query.maxPrice !== undefined ? Number(req.query.maxPrice) : null;

  let list = db.ads.filter((ad) => ad.status === "APPROVED" && !ad.isPaused);
  if (search) {
    list = list.filter(
      (ad) =>
        ad.title.toLowerCase().includes(search) ||
        ad.description.toLowerCase().includes(search) ||
        ad.district.toLowerCase().includes(search)
    );
  }
  if (category) list = list.filter((ad) => ad.category === category);
  if (district) list = list.filter((ad) => ad.district === district);
  if (minPrice !== null && !Number.isNaN(minPrice)) {
    list = list.filter((ad) => ad.price >= minPrice);
  }
  if (maxPrice !== null && !Number.isNaN(maxPrice)) {
    list = list.filter((ad) => ad.price <= maxPrice);
  }

  list.sort((a, b) => {
    if (sort === "popular") return b.views - a.views;
    if (sort === "price_asc") return a.price - b.price;
    if (sort === "price_desc") return b.price - a.price;
    if (a.isTop !== b.isTop) return a.isTop ? -1 : 1;
    if (a.isVip !== b.isVip) return a.isVip ? -1 : 1;
    return new Date(b.createdAt) - new Date(a.createdAt);
  });

  const total = list.length;
  const start = (page - 1) * limit;
  const data = list.slice(start, start + limit).map(attachAd);
  res.json({
    data,
    total,
    page,
    totalPages: Math.max(1, Math.ceil(total / limit)),
  });
});

app.get("/api/ads/map", function (req, res) {
  expirePromotions();
  const markers = db.ads
    .filter((ad) => ad.status === "APPROVED" && !ad.isPaused)
    .map((ad) => ({
      id: ad.id,
      title: ad.title,
      price: ad.price,
      priceCurrency: ad.priceCurrency,
      priceNegotiable: ad.priceNegotiable,
      category: ad.category,
      district: ad.district,
      latitude: ad.latitude,
      longitude: ad.longitude,
      thumbUrl: ad.images[0] ? ad.images[0].thumbUrl : null,
    }));
  res.json(markers);
});

app.get("/api/ads/:id", function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad || ad.status === "DELETED") {
    return res.status(404).json({ error: "E'lon topilmadi" });
  }
  ad.views += 1;
  saveDb(db);
  const similar = db.ads
    .filter(
      (item) =>
        item.id !== ad.id &&
        item.category === ad.category &&
        item.status === "APPROVED" &&
        !item.isPaused
    )
    .slice(0, 4)
    .map(attachAd);
  res.json({ ad: attachAd(ad), similar });
});

app.post("/api/upload", authRequired, upload.array("images", 10), function (req, res) {
  const files = req.files || [];
  if (files.length === 0) {
    return res.status(400).json({ error: "Kamida 1 ta rasm yuklang" });
  }
  const host = req.protocol + "://" + req.get("host");
  const images = files.map((file) => {
    const url = host + "/uploads/" + file.filename;
    return { fullUrl: url, thumbUrl: url };
  });
  res.json({ images });
});

app.post("/api/ads", authRequired, function (req, res) {
  const body = req.body || {};
  const title = String(body.title || "").trim();
  const description = String(body.description || "").trim();
  const category = String(body.category || "");
  const price = Number(body.price || 0);
  const phone = String(body.phone || "").trim();
  const images = Array.isArray(body.images) ? body.images : [];
  if (title.length < 5) return res.status(400).json({ error: "Sarlavha kamida 5 ta belgidan iborat bo'lishi kerak" });
  if (description.length < 20) return res.status(400).json({ error: "Tavsif kamida 20 ta belgidan iborat bo'lishi kerak" });
  if (!db.categories.find((item) => item.slug === category && item.isActive)) {
    return res.status(400).json({ error: "Kategoriyani tanlang" });
  }
  if (phone.length < 9) return res.status(400).json({ error: "Telefon raqam noto'g'ri" });
  if (images.length < 1) return res.status(400).json({ error: "Kamida 1 ta rasm yuklang" });

  const cost = listingCostFor(req.user.id, category);
  try {
    spendCoins(req.user, cost.required, "SPEND", "E'lon joylash", null);
  } catch (error) {
    return res.status(400).json({
      error: "Hisobingizda monetka yetarli emas",
      code: "INSUFFICIENT_COINS",
      balance: req.user.coinBalance,
      required: cost.required,
    });
  }

  const ad = {
    id: newId(),
    title,
    description,
    category,
    price,
    priceCurrency: body.priceCurrency === "USD" ? "USD" : "UZS",
    priceNegotiable: Boolean(body.priceNegotiable),
    latitude: Number(body.latitude || MAP_CENTER.lat),
    longitude: Number(body.longitude || MAP_CENTER.lng),
    district: String(body.district || "Markaz"),
    phone,
    telegram: body.telegram ? String(body.telegram) : null,
    status: "PENDING",
    isPremium: false,
    isTop: false,
    topUntil: null,
    isVip: false,
    vipUntil: null,
    isUrgent: false,
    urgentUntil: null,
    isPaused: false,
    views: 0,
    contactClicks: 0,
    listingCoinCost: cost.required,
    createdById: req.user.id,
    createdAt: nowIso(),
    updatedAt: nowIso(),
    images: images.map((image, index) => ({
      id: newId(),
      fullUrl: image.fullUrl,
      thumbUrl: image.thumbUrl || image.fullUrl,
      order: index,
    })),
  };
  db.ads.unshift(ad);
  saveDb(db);
  res.json({ success: true, adId: ad.id, ad: attachAd(ad) });
});

app.get("/api/me/ads", authRequired, function (req, res) {
  const ads = db.ads
    .filter((ad) => ad.createdById === req.user.id && ad.status !== "DELETED")
    .map(attachAd);
  res.json(ads);
});

app.get("/api/me/listing-cost", authRequired, function (req, res) {
  const category = String(req.query.category || "");
  const cost = listingCostFor(req.user.id, category);
  res.json({ ...cost, balance: req.user.coinBalance });
});

app.patch("/api/me/ads/:id", authRequired, function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad || ad.createdById !== req.user.id) {
    return res.status(404).json({ error: "E'lon topilmadi" });
  }
  if (typeof req.body.isPaused === "boolean") ad.isPaused = req.body.isPaused;
  if (req.body.status === "SOLD") ad.status = "SOLD";
  ad.updatedAt = nowIso();
  saveDb(db);
  res.json({ success: true, ad: attachAd(ad) });
});

app.delete("/api/me/ads/:id", authRequired, function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad || ad.createdById !== req.user.id) {
    return res.status(404).json({ error: "E'lon topilmadi" });
  }
  ad.status = "DELETED";
  ad.updatedAt = nowIso();
  saveDb(db);
  res.json({ success: true });
});

app.post("/api/ads/:id/promote", authRequired, function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad || ad.createdById !== req.user.id) {
    return res.status(404).json({ error: "E'lon topilmadi" });
  }
  const type = String(req.body.type || "");
  let cost = 0;
  let days = 7;
  if (type === "TOP") {
    cost = db.settings.topPromotionCost;
    days = db.settings.topDurationDays;
  } else if (type === "VIP") {
    cost = db.settings.vipPromotionCost;
    days = db.settings.vipDurationDays;
  } else if (type === "URGENT") {
    cost = db.settings.urgentPromotionCost;
    days = db.settings.urgentDurationDays;
  } else {
    return res.status(400).json({ error: "Noto'g'ri reklama turi" });
  }
  try {
    spendCoins(req.user, cost, "AD_PROMOTION", type + " reklama", ad.id);
  } catch (error) {
    return res.status(400).json({
      error: "Hisobingizda monetka yetarli emas",
      code: "INSUFFICIENT_COINS",
      balance: req.user.coinBalance,
      required: cost,
    });
  }
  const until = new Date(Date.now() + days * 86400000).toISOString();
  if (type === "TOP") {
    ad.isTop = true;
    ad.topUntil = until;
  }
  if (type === "VIP") {
    ad.isVip = true;
    ad.vipUntil = until;
  }
  if (type === "URGENT") {
    ad.isUrgent = true;
    ad.urgentUntil = until;
  }
  saveDb(db);
  res.json({ success: true, ad: attachAd(ad), balance: req.user.coinBalance });
});

app.post("/api/ads/:id/favorite", authRequired, function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad) return res.status(404).json({ error: "E'lon topilmadi" });
  const existing = db.favorites.find(
    (item) => item.userId === req.user.id && item.adId === ad.id
  );
  if (existing) {
    db.favorites = db.favorites.filter((item) => item.id !== existing.id);
    saveDb(db);
    return res.json({ favorited: false });
  }
  db.favorites.push({
    id: newId(),
    userId: req.user.id,
    adId: ad.id,
    createdAt: nowIso(),
  });
  saveDb(db);
  res.json({ favorited: true });
});

app.get("/api/ads/:id/favorite", authRequired, function (req, res) {
  const favorited = db.favorites.some(
    (item) => item.userId === req.user.id && item.adId === req.params.id
  );
  res.json({ favorited });
});

app.get("/api/me/favorites", authRequired, function (req, res) {
  const ids = db.favorites
    .filter((item) => item.userId === req.user.id)
    .map((item) => item.adId);
  const ads = db.ads.filter((ad) => ids.includes(ad.id)).map(attachAd);
  res.json(ads);
});

app.post("/api/ads/:id/report", authRequired, function (req, res) {
  const reason = String(req.body.reason || "").trim();
  if (reason.length < 10) {
    return res.status(400).json({ error: "Sabab kamida 10 ta belgidan iborat bo'lishi kerak" });
  }
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad) return res.status(404).json({ error: "E'lon topilmadi" });
  db.reports.unshift({
    id: newId(),
    adId: ad.id,
    userId: req.user.id,
    reason,
    createdAt: nowIso(),
  });
  saveDb(db);
  res.json({ success: true });
});

app.post("/api/ads/:id/contact", function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad) return res.status(404).json({ error: "E'lon topilmadi" });
  ad.contactClicks += 1;
  saveDb(db);
  res.json({ success: true });
});

app.get("/api/me/wallet", authRequired, function (req, res) {
  const transactions = db.transactions.filter((item) => item.userId === req.user.id);
  const myAds = db.ads.filter(
    (ad) => ad.createdById === req.user.id && ad.status !== "DELETED"
  );
  res.json({
    wallet: {
      coinBalance: req.user.coinBalance,
      totalCoinsPurchased: req.user.totalCoinsPurchased,
      totalCoinsSpent: req.user.totalCoinsSpent,
    },
    transactions,
    listings: {
      total: myAds.length,
      active: myAds.filter((ad) => ad.status === "APPROVED" && !ad.isPaused).length,
      sold: myAds.filter((ad) => ad.status === "SOLD").length,
      pending: myAds.filter((ad) => ad.status === "PENDING").length,
    },
    engagement: {
      totalViews: myAds.reduce((sum, ad) => sum + ad.views, 0),
      favoritesCount: db.favorites.filter((item) =>
        myAds.some((ad) => ad.id === item.adId)
      ).length,
      contactClicks: myAds.reduce((sum, ad) => sum + ad.contactClicks, 0),
    },
  });
});

app.patch("/api/me", authRequired, function (req, res) {
  const name = String(req.body.name || "").trim();
  if (name.length < 2) {
    return res.status(400).json({ error: "Ism kamida 2 ta belgidan iborat bo'lishi kerak" });
  }
  req.user.name = name;
  saveDb(db);
  res.json({ user: publicUser(req.user) });
});

app.post("/api/me/password", authRequired, function (req, res) {
  const currentPassword = String(req.body.currentPassword || "");
  const newPassword = String(req.body.newPassword || "");
  if (!req.user.password || !bcrypt.compareSync(currentPassword, req.user.password)) {
    return res.status(400).json({ error: "Joriy parol noto'g'ri" });
  }
  if (newPassword.length < 8) {
    return res.status(400).json({ error: "Yangi parol kamida 8 ta belgidan iborat bo'lishi kerak" });
  }
  req.user.password = bcrypt.hashSync(newPassword, 10);
  saveDb(db);
  res.json({ success: true });
});

app.post("/api/me/business", authRequired, function (req, res) {
  if (req.user.role !== "USER") {
    return res.status(400).json({ error: "Bu amal faqat oddiy foydalanuvchi uchun" });
  }
  req.user.role = "BUSINESS";
  if (db.settings.newBusinessWelcomeBonus > 0) {
    addCoins(
      req.user,
      db.settings.newBusinessWelcomeBonus,
      "BONUS",
      "Biznes akkaunt bonusi"
    );
  }
  saveDb(db);
  res.json({ user: publicUser(req.user) });
});

app.get("/api/chegirmalar", function (req, res) {
  const category = String(req.query.category || "");
  let list = db.chegirmalar.filter(
    (item) => item.status === "APPROVED" && new Date(item.validUntil) > new Date()
  );
  if (category) list = list.filter((item) => item.category === category);
  res.json(list);
});

app.get("/api/chegirmalar/map", function (req, res) {
  const markers = db.chegirmalar
    .filter((item) => item.status === "APPROVED" && new Date(item.validUntil) > new Date())
    .map((item) => ({
      id: item.id,
      title: item.title,
      businessName: item.businessName,
      discountLabel: item.discountLabel,
      imageUrl: item.imageUrl,
      thumbUrl: item.imageUrl,
      latitude: item.latitude,
      longitude: item.longitude,
      district: item.district,
      validUntil: item.validUntil,
    }));
  res.json(markers);
});

app.get("/api/chegirmalar/:id", function (req, res) {
  const item = db.chegirmalar.find((row) => row.id === req.params.id);
  if (!item || item.status === "DELETED") {
    return res.status(404).json({ error: "Chegirma topilmadi" });
  }
  item.views += 1;
  saveDb(db);
  res.json(item);
});

app.post("/api/chegirmalar", authRequired, function (req, res) {
  if (req.user.role !== "BUSINESS" && req.user.role !== "ADMIN") {
    return res.status(403).json({ error: "Chegirma joylash uchun biznes akkaunt kerak" });
  }
  const body = req.body || {};
  const imageUrls = Array.isArray(body.imageUrls) ? body.imageUrls : [];
  if (String(body.businessName || "").trim().length < 2) {
    return res.status(400).json({ error: "Do'kon nomi kamida 2 ta belgidan iborat bo'lishi kerak" });
  }
  if (imageUrls.length < 1) {
    return res.status(400).json({ error: "Kamida bitta rasm yuklang" });
  }
  const cost = db.settings.chegirmaListingCost || 0;
  try {
    spendCoins(req.user, cost, "SPEND", "Chegirma joylash", null);
  } catch (error) {
    return res.status(400).json({
      error: "Hisobingizda monetka yetarli emas",
      code: "INSUFFICIENT_COINS",
      balance: req.user.coinBalance,
      required: cost,
    });
  }
  const item = {
    id: newId(),
    businessName: String(body.businessName).trim(),
    title: String(body.title || body.discountLabel || "Chegirma").trim(),
    description: String(body.description || "").trim(),
    imageUrl: imageUrls[0],
    imageUrls,
    discountLabel: String(body.discountLabel || "").trim(),
    category: String(body.category || "other"),
    latitude: Number(body.latitude || MAP_CENTER.lat),
    longitude: Number(body.longitude || MAP_CENTER.lng),
    district: String(body.district || "Markaz"),
    address: body.address ? String(body.address) : null,
    phone: String(body.phone || ""),
    telegram: body.telegram ? String(body.telegram) : null,
    validUntil: new Date(Date.now() + 30 * 86400000).toISOString(),
    status: "PENDING",
    listingCoinCost: cost,
    views: 0,
    createdById: req.user.id,
    createdAt: nowIso(),
    updatedAt: nowIso(),
  };
  db.chegirmalar.unshift(item);
  saveDb(db);
  res.json({ success: true, item });
});

app.get("/api/admin/analytics", staffRequired, function (req, res) {
  const ads = db.ads.filter((ad) => ad.status !== "DELETED");
  const categoryStats = db.categories.map((category) => ({
    category: category.label,
    count: ads.filter((ad) => ad.category === category.slug).length,
  }));
  const districtStats = DISTRICTS.map((district) => {
    const count = ads.filter((ad) => ad.district === district).length;
    return {
      district,
      count,
      percentage: ads.length ? Math.round((count / ads.length) * 100) : 0,
    };
  });
  res.json({
    totalUsers: db.users.length,
    totalAds: ads.length,
    pendingAds: ads.filter((ad) => ad.status === "PENDING").length,
    approvedAds: ads.filter((ad) => ad.status === "APPROVED").length,
    rejectedAds: ads.filter((ad) => ad.status === "REJECTED").length,
    totalViews: ads.reduce((sum, ad) => sum + ad.views, 0),
    pendingChegirmalar: db.chegirmalar.filter((item) => item.status === "PENDING").length,
    reportsCount: db.reports.length,
    categoryStats,
    districtStats,
  });
});

app.get("/api/admin/ads", staffRequired, function (req, res) {
  const status = String(req.query.status || "");
  let list = db.ads.filter((ad) => ad.status !== "DELETED");
  if (status) list = list.filter((ad) => ad.status === status);
  res.json(list.map(attachAd));
});

app.post("/api/admin/ads/:id/moderate", staffRequired, function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad) return res.status(404).json({ error: "E'lon topilmadi" });
  const action = String(req.body.action || "");
  if (action === "approve") ad.status = "APPROVED";
  else if (action === "reject") ad.status = "REJECTED";
  else return res.status(400).json({ error: "Noto'g'ri amal" });
  ad.updatedAt = nowIso();
  saveDb(db);
  res.json({ success: true, ad: attachAd(ad) });
});

app.delete("/api/admin/ads/:id", staffRequired, function (req, res) {
  const ad = db.ads.find((item) => item.id === req.params.id);
  if (!ad) return res.status(404).json({ error: "E'lon topilmadi" });
  ad.status = "DELETED";
  ad.updatedAt = nowIso();
  saveDb(db);
  res.json({ success: true });
});

app.get("/api/admin/users", adminRequired, function (req, res) {
  res.json(db.users.map(publicUser));
});

app.patch("/api/admin/users/:id", adminRequired, function (req, res) {
  const user = db.users.find((item) => item.id === req.params.id);
  if (!user) return res.status(404).json({ error: "Foydalanuvchi topilmadi" });
  if (req.body.role) user.role = String(req.body.role);
  saveDb(db);
  res.json({ user: publicUser(user) });
});

app.post("/api/admin/users/:id/coins", adminRequired, function (req, res) {
  const user = db.users.find((item) => item.id === req.params.id);
  if (!user) return res.status(404).json({ error: "Foydalanuvchi topilmadi" });
  const amount = Number(req.body.amount || 0);
  if (!amount) return res.status(400).json({ error: "Miqdorni kiriting" });
  addCoins(user, amount, "TOPUP", "Admin tomonidan to'ldirildi");
  saveDb(db);
  res.json({ user: publicUser(user) });
});

app.get("/api/admin/categories", adminRequired, function (req, res) {
  res.json(db.categories.sort((a, b) => a.sortOrder - b.sortOrder));
});

app.post("/api/admin/categories", adminRequired, function (req, res) {
  const slug = String(req.body.slug || "")
    .trim()
    .toUpperCase()
    .replace(/\s+/g, "_");
  if (!slug) return res.status(400).json({ error: "Slug kiriting" });
  if (db.categories.find((item) => item.slug === slug)) {
    return res.status(400).json({ error: "Bu kategoriya allaqachon bor" });
  }
  const category = {
    slug,
    label: String(req.body.label || slug),
    shortLabel: String(req.body.shortLabel || req.body.label || slug),
    emoji: String(req.body.emoji || "📦"),
    iconBg: "bg-blue-100",
    imageUrl: null,
    sortOrder: db.categories.length,
    isActive: true,
    pricingType: String(req.body.pricingType || "FREE"),
    listingCoinCost: Number(req.body.listingCoinCost || 0),
    freeLimit: Number(req.body.freeLimit || 0),
  };
  db.categories.push(category);
  saveDb(db);
  res.json(category);
});

app.patch("/api/admin/categories/:slug", adminRequired, function (req, res) {
  const category = db.categories.find((item) => item.slug === req.params.slug);
  if (!category) return res.status(404).json({ error: "Kategoriya topilmadi" });
  if (req.body.label) category.label = String(req.body.label);
  if (req.body.shortLabel) category.shortLabel = String(req.body.shortLabel);
  if (req.body.emoji) category.emoji = String(req.body.emoji);
  if (typeof req.body.isActive === "boolean") category.isActive = req.body.isActive;
  if (req.body.pricingType) category.pricingType = String(req.body.pricingType);
  if (req.body.listingCoinCost !== undefined) {
    category.listingCoinCost = Number(req.body.listingCoinCost);
  }
  if (req.body.freeLimit !== undefined) category.freeLimit = Number(req.body.freeLimit);
  saveDb(db);
  res.json(category);
});

app.get("/api/admin/chegirmalar", staffRequired, function (req, res) {
  res.json(db.chegirmalar.filter((item) => item.status !== "DELETED"));
});

app.post("/api/admin/chegirmalar/:id/moderate", staffRequired, function (req, res) {
  const item = db.chegirmalar.find((row) => row.id === req.params.id);
  if (!item) return res.status(404).json({ error: "Chegirma topilmadi" });
  const action = String(req.body.action || "");
  if (action === "approve") item.status = "APPROVED";
  else if (action === "reject") item.status = "REJECTED";
  else return res.status(400).json({ error: "Noto'g'ri amal" });
  item.updatedAt = nowIso();
  saveDb(db);
  res.json({ success: true, item });
});

app.get("/api/admin/reports", staffRequired, function (req, res) {
  const list = db.reports.map((report) => {
    const ad = db.ads.find((item) => item.id === report.adId);
    const user = db.users.find((item) => item.id === report.userId);
    return {
      ...report,
      adTitle: ad ? ad.title : "O'chirilgan e'lon",
      userName: user ? user.name : "Mehmon",
    };
  });
  res.json(list);
});

app.delete("/api/admin/reports/:id", staffRequired, function (req, res) {
  db.reports = db.reports.filter((item) => item.id !== req.params.id);
  saveDb(db);
  res.json({ success: true });
});

app.get("/api/admin/monetization", adminRequired, function (req, res) {
  res.json(db.settings);
});

app.patch("/api/admin/monetization", adminRequired, function (req, res) {
  const fields = [
    "coinValueUzs",
    "topPromotionCost",
    "vipPromotionCost",
    "urgentPromotionCost",
    "freeListingsLimit",
    "renewListingCost",
    "topDurationDays",
    "vipDurationDays",
    "urgentDurationDays",
    "chegirmaListingCost",
    "newUserWelcomeBonus",
    "newBusinessWelcomeBonus",
  ];
  fields.forEach((field) => {
    if (req.body[field] !== undefined) db.settings[field] = Number(req.body[field]);
  });
  if (req.body.contactTelegram !== undefined) {
    db.settings.contactTelegram = String(req.body.contactTelegram);
  }
  if (req.body.contactPhone !== undefined) {
    db.settings.contactPhone = String(req.body.contactPhone);
  }
  if (req.body.contactWhatsapp !== undefined) {
    db.settings.contactWhatsapp = String(req.body.contactWhatsapp);
  }
  saveDb(db);
  res.json(db.settings);
});

app.listen(PORT, "0.0.0.0", function () {
  console.log("Chust E'lon API: http://localhost:" + PORT);
});
