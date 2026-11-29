import 'dart:math';
import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

const Color kCream = Color.fromARGB(255, 236, 231, 205);
const Color kBurgundy = Color.fromARGB(255, 122, 50, 62);
const Color kCoralRose = Color.fromARGB(255, 237, 107, 134);
const Color kAmberGold = Color.fromARGB(255, 255, 177, 75);
const Color kObsidian = Color.fromARGB(255, 27, 2, 7);
const Color kObsidianSurface = Color.fromARGB(115, 122, 50, 62);

const double kControlRadius = 14.0;

const CupertinoDynamicColor kAppBackgroundColor =
    CupertinoDynamicColor.withBrightness(
  color: kCream,
  darkColor: kObsidian,
);

const CupertinoDynamicColor kHeadingColor =
    CupertinoDynamicColor.withBrightness(
  color: kBurgundy,
  darkColor: kCream,
);

const CupertinoDynamicColor kPrimaryButtonColor =
    CupertinoDynamicColor.withBrightness(
  color: kBurgundy,
  darkColor: kCream,
);

const CupertinoDynamicColor kPrimaryButtonTextColor =
    CupertinoDynamicColor.withBrightness(
  color: kCream,
  darkColor: kBurgundy,
);

const CupertinoDynamicColor kBodyTextColor =
    CupertinoDynamicColor.withBrightness(
  color: kObsidian,
  darkColor: kCream,
);

const CupertinoDynamicColor kSecondaryTextColor =
    CupertinoDynamicColor.withBrightness(
  color: Color.fromARGB(191, 2, 17, 27),
  darkColor: Color.fromARGB(204, 236, 231, 205),
);

const CupertinoDynamicColor kBorderColor =
    CupertinoDynamicColor.withBrightness(
  color: Color.fromARGB(38, 2, 17, 27),
  darkColor: Color.fromARGB(51, 236, 231, 205),
);

const CupertinoDynamicColor kBrandAccentColor =
    CupertinoDynamicColor.withBrightness(
  color: kCoralRose,
  darkColor: kCream,
);

const CupertinoDynamicColor kWarmAccentColor =
    CupertinoDynamicColor.withBrightness(
  color: kCoralRose,
  darkColor: kAmberGold,
);

const CupertinoDynamicColor kSegmentTrackColor =
    CupertinoDynamicColor.withBrightness(
  color: Color.fromARGB(26, 2, 17, 27),
  darkColor: Color.fromARGB(38, 236, 231, 205),
);

const CupertinoDynamicColor kSegmentActiveTextColor =
    CupertinoDynamicColor.withBrightness(
  color: kBurgundy,
  darkColor: kObsidian,
);

enum UserRole { landlord, tenant, merchant }

class PaymentMethodItem {
  final String id;
  final String type;
  final String title;
  final String detail;
  final IconData icon;
  final bool isDefault;

  const PaymentMethodItem({
    required this.id,
    required this.type,
    required this.title,
    required this.detail,
    required this.icon,
    this.isDefault = false,
  });

  PaymentMethodItem copyWith({
    bool? isDefault,
  }) {
    return PaymentMethodItem(
      id: id,
      type: type,
      title: title,
      detail: detail,
      icon: icon,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  String get summaryLabel => '$title • $detail';
}

class UserSession {
  static String? registeredFullName;
  static String? registeredUsername;
  static String? registeredPhone;
  static UserRole activeRole = UserRole.landlord;
  static String registrationNumber = 'BH-LL-2026-8419';
  static String tenantRegistrationNumber = 'BH-TN-2026-5104';

  static List<PaymentMethodItem> savedPaymentMethods = [
    const PaymentMethodItem(
      id: 'PM-01',
      type: 'BenefitPay',
      title: 'BenefitPay',
      detail: 'IBAN ****4821',
      icon: CupertinoIcons.device_phone_portrait,
      isDefault: true,
    ),
    const PaymentMethodItem(
      id: 'PM-02',
      type: 'Bank IBAN',
      title: 'NBB Direct Deposit',
      detail: '****9034',
      icon: CupertinoIcons.building_2_fill,
    ),
    const PaymentMethodItem(
      id: 'PM-03',
      type: 'Apple Pay',
      title: 'Apple Pay',
      detail: 'Mastercard ****3109',
      icon: CupertinoIcons.creditcard_fill,
    ),
  ];

  static String get payoutMethod {
    if (savedPaymentMethods.isEmpty) {
      return 'No payment method set';
    }
    final primary = savedPaymentMethods.firstWhere(
      (m) => m.isDefault,
      orElse: () => savedPaymentMethods.first,
    );
    return primary.summaryLabel;
  }

  static set payoutMethod(String summary) {
    final index = savedPaymentMethods.indexWhere(
      (m) => m.summaryLabel == summary,
    );
    if (index != -1) {
      setDefaultPaymentMethod(savedPaymentMethods[index].id);
    }
  }

  static void setDefaultPaymentMethod(String id) {
    savedPaymentMethods = savedPaymentMethods
        .map((m) => m.copyWith(isDefault: m.id == id))
        .toList();
  }

  static void addPaymentMethod(PaymentMethodItem item) {
    if (item.isDefault) {
      savedPaymentMethods = savedPaymentMethods
          .map((m) => m.copyWith(isDefault: false))
          .toList();
    }
    savedPaymentMethods = [...savedPaymentMethods, item];
  }

  static void removePaymentMethod(String id) {
    final remaining = savedPaymentMethods.where((m) => m.id != id).toList();
    if (remaining.isNotEmpty && !remaining.any((m) => m.isDefault)) {
      remaining[0] = remaining[0].copyWith(isDefault: true);
    }
    savedPaymentMethods = remaining;
  }
}

class GccCountry {
  final String name;
  final String dialCode;

  const GccCountry({
    required this.name,
    required this.dialCode,
  });
}

const List<GccCountry> kGccCountries = [
  GccCountry(name: 'Bahrain', dialCode: '+973'),
  GccCountry(name: 'Saudi Arabia', dialCode: '+966'),
  GccCountry(name: 'United Arab Emirates', dialCode: '+971'),
  GccCountry(name: 'Kuwait', dialCode: '+965'),
  GccCountry(name: 'Qatar', dialCode: '+974'),
  GccCountry(name: 'Oman', dialCode: '+968'),
];

enum RentPaymentStatus { overdue, paidLate, paidOnTime, due }

class TenantRentRecord {
  final String tenantName;
  final String unitLabel;
  final double rentBhd;
  final DateTime dueDate;
  final String dueDateLabel;
  final RentPaymentStatus status;

  const TenantRentRecord({
    required this.tenantName,
    required this.unitLabel,
    required this.rentBhd,
    required this.dueDate,
    required this.dueDateLabel,
    required this.status,
  });

  TenantRentRecord copyWith({
    double? rentBhd,
    RentPaymentStatus? status,
  }) {
    return TenantRentRecord(
      tenantName: tenantName,
      unitLabel: unitLabel,
      rentBhd: rentBhd ?? this.rentBhd,
      dueDate: dueDate,
      dueDateLabel: dueDateLabel,
      status: status ?? this.status,
    );
  }

  bool get isPaid =>
      status == RentPaymentStatus.paidOnTime ||
      status == RentPaymentStatus.paidLate;
}

enum OfferCategory { ac, plumbing, cleaning, electrical }

class MaintenanceOffer {
  final String title;
  final String providerName;
  final String providerPhone;
  final String subtitle;
  final String discountBadge;
  final double rating;
  final OfferCategory category;
  final IconData icon;

  const MaintenanceOffer({
    required this.title,
    required this.providerName,
    required this.providerPhone,
    required this.subtitle,
    required this.discountBadge,
    required this.rating,
    required this.category,
    required this.icon,
  });
}

class ServiceProviderListing {
  final String id;
  final String serviceTitle;
  final String providerName;
  final bool isCompany;
  final String specialtyBadge;
  final String phone;
  final String email;
  final String area;
  final double priceBhd;
  final String priceUnit;
  final double rating;
  final int completedJobs;
  final OfferCategory category;
  final IconData icon;
  final List<String> features;

  const ServiceProviderListing({
    required this.id,
    required this.serviceTitle,
    required this.providerName,
    required this.isCompany,
    required this.specialtyBadge,
    required this.phone,
    required this.email,
    required this.area,
    required this.priceBhd,
    required this.priceUnit,
    required this.rating,
    required this.completedJobs,
    required this.category,
    required this.icon,
    required this.features,
  });
}

class OwnedUnit {
  final String unitName;
  final String location;
  final String propertyType;
  final double monthlyRentBhd;
  final double totalRentCollectedBhd;
  final int tenantCount;
  final int maxCapacity;
  final String? activeNeed;
  final bool needsMaintenance;

  const OwnedUnit({
    required this.unitName,
    required this.location,
    required this.propertyType,
    required this.monthlyRentBhd,
    required this.totalRentCollectedBhd,
    required this.tenantCount,
    required this.maxCapacity,
    this.activeNeed,
    this.needsMaintenance = false,
  });

  OwnedUnit copyWith({
    double? monthlyRentBhd,
    double? totalRentCollectedBhd,
    int? tenantCount,
    int? maxCapacity,
    String? activeNeed,
    bool? needsMaintenance,
  }) {
    return OwnedUnit(
      unitName: unitName,
      location: location,
      propertyType: propertyType,
      monthlyRentBhd: monthlyRentBhd ?? this.monthlyRentBhd,
      totalRentCollectedBhd:
          totalRentCollectedBhd ?? this.totalRentCollectedBhd,
      tenantCount: tenantCount ?? this.tenantCount,
      maxCapacity: maxCapacity ?? this.maxCapacity,
      activeNeed: activeNeed ?? this.activeNeed,
      needsMaintenance: needsMaintenance ?? this.needsMaintenance,
    );
  }

  bool get needsAttention => activeNeed != null;
}

enum TransactionPartyType { tenantToLandlord, landlordToService }

enum TransactionStatus { completed, pending }

class PortfolioTransaction {
  final String id;
  final String counterpartyName;
  final String description;
  final String unitLabel;
  final double amountBhd;
  final DateTime date;
  final String dateLabel;
  final String paymentMethod;
  final TransactionPartyType partyType;
  final TransactionStatus status;

  const PortfolioTransaction({
    required this.id,
    required this.counterpartyName,
    required this.description,
    required this.unitLabel,
    required this.amountBhd,
    required this.date,
    required this.dateLabel,
    required this.paymentMethod,
    required this.partyType,
    required this.status,
  });

  bool get isIncoming => partyType == TransactionPartyType.tenantToLandlord;
}

// --- TENANT MODELS & DATA ---

enum TenantOfferCategory { groceries, restaurants, lifestyle, homeCare }

class TenantRewardOffer {
  final String id;
  final String title;
  final String merchantName;
  final String merchantPhone;
  final String subtitle;
  final String discountBadge;
  final int pointsRequired;
  final double rating;
  final TenantOfferCategory category;
  final IconData icon;

  const TenantRewardOffer({
    required this.id,
    required this.title,
    required this.merchantName,
    required this.merchantPhone,
    required this.subtitle,
    required this.discountBadge,
    required this.pointsRequired,
    required this.rating,
    required this.category,
    required this.icon,
  });
}

class TenantLeaseProfile {
  final String unitName;
  final String buildingName;
  final String area;
  final String propertyType;
  final double areaSqm;
  final int bedrooms;
  final int bathrooms;
  final String furnishedStatus;
  final String parkingSlot;
  final String ewaPolicy;
  final double monthlyRentBhd;
  final double securityDepositBhd;
  final String leaseStartDate;
  final String leaseEndDate;
  final int totalLeaseMonths;
  final int monthsRemaining;
  final String landlordName;
  final String landlordPhone;
  final String landlordEmail;
  final List<String> amenities;

  const TenantLeaseProfile({
    required this.unitName,
    required this.buildingName,
    required this.area,
    required this.propertyType,
    required this.areaSqm,
    required this.bedrooms,
    required this.bathrooms,
    required this.furnishedStatus,
    required this.parkingSlot,
    required this.ewaPolicy,
    required this.monthlyRentBhd,
    required this.securityDepositBhd,
    required this.leaseStartDate,
    required this.leaseEndDate,
    required this.totalLeaseMonths,
    required this.monthsRemaining,
    required this.landlordName,
    required this.landlordPhone,
    required this.landlordEmail,
    required this.amenities,
  });
}

class TenantPaymentHistoryItem {
  final String id;
  final String monthLabel;
  final double amountBhd;
  final String paidDateLabel;
  final String dueDateLabel;
  final String paymentMethod;
  final RentPaymentStatus status;
  final int pointsEarned;

  const TenantPaymentHistoryItem({
    required this.id,
    required this.monthLabel,
    required this.amountBhd,
    required this.paidDateLabel,
    required this.dueDateLabel,
    required this.paymentMethod,
    required this.status,
    required this.pointsEarned,
  });
}

class TenantAccountState {
  static int rewardPoints = 450;
  static int onTimeStreakMonths = 3;
  static RentPaymentStatus currentMonthStatus = RentPaymentStatus.due;
  static String currentMonthLabel = 'December 2026 Rent';
  static String currentDueDateLabel = 'Due Dec 3, 2026';
  static Set<String> claimedOfferIds = {};

  static const TenantLeaseProfile lease = TenantLeaseProfile(
    unitName: 'Apt 301',
    buildingName: 'Saar Gate Residences',
    area: 'Saar, Northern Governorate, Bahrain',
    propertyType: '2 BR Apartment',
    areaSqm: 118.0,
    bedrooms: 2,
    bathrooms: 2,
    furnishedStatus: 'Semi-Furnished (Kitchen & Split AC)',
    parkingSlot: 'Covered Basement • P1-14',
    ewaPolicy: 'Exclusive (Tenant EWA Account)',
    monthlyRentBhd: 340.000,
    securityDepositBhd: 340.000,
    leaseStartDate: 'Jul 1, 2026',
    leaseEndDate: 'Jun 30, 2027',
    totalLeaseMonths: 12,
    monthsRemaining: 7,
    landlordName: 'Khalid Al-Mannai',
    landlordPhone: '+973 3940 1128',
    landlordEmail: 'khalid.mannai@daarpal.bh',
    amenities: [
      '24/7 Security & CCTV Access',
      'Dedicated Covered Parking (P1-14)',
      'Rooftop Gym & Resident Lounge',
      'Split Inverter AC in All Rooms',
      'Fiber Optic Ready (Batelco / Zain)',
      'On-Call Building Watchman',
    ],
  );

  static final List<TenantPaymentHistoryItem> paymentHistory = [
    const TenantPaymentHistoryItem(
      id: 'RNT-2026-11',
      monthLabel: 'November 2026 Rent',
      amountBhd: 340.000,
      paidDateLabel: 'Nov 1, 2026',
      dueDateLabel: 'Due Nov 3, 2026',
      paymentMethod: 'BenefitPay',
      status: RentPaymentStatus.paidOnTime,
      pointsEarned: 150,
    ),
    const TenantPaymentHistoryItem(
      id: 'RNT-2026-10',
      monthLabel: 'October 2026 Rent',
      amountBhd: 340.000,
      paidDateLabel: 'Oct 2, 2026',
      dueDateLabel: 'Due Oct 3, 2026',
      paymentMethod: 'BenefitPay',
      status: RentPaymentStatus.paidOnTime,
      pointsEarned: 150,
    ),
    const TenantPaymentHistoryItem(
      id: 'RNT-2026-09',
      monthLabel: 'September 2026 Rent',
      amountBhd: 340.000,
      paidDateLabel: 'Sep 3, 2026',
      dueDateLabel: 'Due Sep 3, 2026',
      paymentMethod: 'Apple Pay',
      status: RentPaymentStatus.paidOnTime,
      pointsEarned: 150,
    ),
    const TenantPaymentHistoryItem(
      id: 'RNT-2026-08',
      monthLabel: 'August 2026 Rent',
      amountBhd: 340.000,
      paidDateLabel: 'Aug 7, 2026',
      dueDateLabel: 'Due Aug 3, 2026',
      paymentMethod: 'NBB Direct Deposit',
      status: RentPaymentStatus.paidLate,
      pointsEarned: 0,
    ),
    const TenantPaymentHistoryItem(
      id: 'RNT-2026-07',
      monthLabel: 'July 2026 Rent (Move-In)',
      amountBhd: 340.000,
      paidDateLabel: 'Jul 1, 2026',
      dueDateLabel: 'Due Jul 3, 2026',
      paymentMethod: 'BenefitPay',
      status: RentPaymentStatus.paidOnTime,
      pointsEarned: 150,
    ),
  ];
}

const List<TenantRewardOffer> kDummyTenantOffers = [
  TenantRewardOffer(
    id: 'TNR-01',
    title: 'Weekly Grocery Basket',
    merchantName: 'Alosra Supermarket',
    merchantPhone: '+973 1759 0011',
    subtitle: '15% off fresh produce & pantry essentials',
    discountBadge: '15% OFF',
    pointsRequired: 200,
    rating: 4.9,
    category: TenantOfferCategory.groceries,
    icon: CupertinoIcons.cart_fill,
  ),
  TenantRewardOffer(
    id: 'TNR-02',
    title: 'Specialty Coffee & Brunch',
    merchantName: 'Crust & Crema Saar',
    merchantPhone: '+973 1769 4420',
    subtitle: 'Buy 1 get 1 free artisan latte & pastry',
    discountBadge: 'BOGO FREE',
    pointsRequired: 150,
    rating: 4.8,
    category: TenantOfferCategory.restaurants,
    icon: CupertinoIcons.flame_fill,
  ),
  TenantRewardOffer(
    id: 'TNR-03',
    title: 'Monthly Gym & Pool Pass',
    merchantName: 'Saar Wellness Club',
    merchantPhone: '+973 1779 3310',
    subtitle: '25% off monthly fitness & sauna access',
    discountBadge: '25% OFF',
    pointsRequired: 300,
    rating: 4.9,
    category: TenantOfferCategory.lifestyle,
    icon: CupertinoIcons.heart_fill,
  ),
  TenantRewardOffer(
    id: 'TNR-04',
    title: 'Talabat Mart Express',
    merchantName: 'Talabat Bahrain',
    merchantPhone: '+973 1711 2200',
    subtitle: '5.000 BHD voucher on orders over 15 BHD',
    discountBadge: '5 BHD OFF',
    pointsRequired: 250,
    rating: 4.7,
    category: TenantOfferCategory.groceries,
    icon: CupertinoIcons.bag_fill,
  ),
  TenantRewardOffer(
    id: 'TNR-05',
    title: 'Dinner for Two',
    merchantName: 'Saffron by Jena',
    merchantPhone: '+973 1700 4582',
    subtitle: '20% off traditional Bahraini dining',
    discountBadge: '20% OFF',
    pointsRequired: 220,
    rating: 4.9,
    category: TenantOfferCategory.restaurants,
    icon: CupertinoIcons.sparkles,
  ),
  TenantRewardOffer(
    id: 'TNR-06',
    title: 'Apartment Eco Clean',
    merchantName: 'Pearl Shine Home Care',
    merchantPhone: '+973 1781 3025',
    subtitle: '30% off 2-hour resident apartment tidy',
    discountBadge: '30% OFF',
    pointsRequired: 350,
    rating: 4.8,
    category: TenantOfferCategory.homeCare,
    icon: CupertinoIcons.house_fill,
  ),
];

// --- LANDLORD DUMMY DATA ---

final List<TenantRentRecord> kDummyTenants = [
  TenantRentRecord(
    tenantName: 'Tariq Al-Mansoor',
    unitLabel: 'Seef Tower • Apt 402',
    rentBhd: 380.0,
    dueDate: DateTime(2026, 11, 1),
    dueDateLabel: 'Due Nov 1',
    status: RentPaymentStatus.overdue,
  ),
  TenantRentRecord(
    tenantName: 'Noora Al-Khalifa',
    unitLabel: 'Juffair Heights • Apt 108',
    rentBhd: 320.0,
    dueDate: DateTime(2026, 11, 5),
    dueDateLabel: 'Due Nov 5',
    status: RentPaymentStatus.paidLate,
  ),
  TenantRentRecord(
    tenantName: 'Yusuf Al-Doseri',
    unitLabel: 'Amwaj Lagoon • Villa 12',
    rentBhd: 650.0,
    dueDate: DateTime(2026, 11, 15),
    dueDateLabel: 'Due Nov 15',
    status: RentPaymentStatus.paidOnTime,
  ),
  TenantRentRecord(
    tenantName: 'Mariam Salman',
    unitLabel: 'Riffa Views • Townhouse 4',
    rentBhd: 520.0,
    dueDate: DateTime(2026, 11, 20),
    dueDateLabel: 'Due Nov 20',
    status: RentPaymentStatus.paidOnTime,
  ),
  TenantRentRecord(
    tenantName: 'Faisal Bucheeri',
    unitLabel: 'Adliya Court • Apt 205',
    rentBhd: 290.0,
    dueDate: DateTime(2026, 11, 30),
    dueDateLabel: 'Due Nov 30',
    status: RentPaymentStatus.due,
  ),
  TenantRentRecord(
    tenantName: 'Zainab Al-Arrayed',
    unitLabel: 'Saar Gate • Apt 301',
    rentBhd: 340.0,
    dueDate: DateTime(2026, 12, 3),
    dueDateLabel: 'Due Dec 3',
    status: RentPaymentStatus.due,
  ),
];

const List<MaintenanceOffer> kDummyMaintenanceOffers = [
  MaintenanceOffer(
    title: 'AC Services',
    providerName: 'Gulf Breeze HVAC',
    providerPhone: '+973 1742 8890',
    subtitle: 'Split & central duct tune-up',
    discountBadge: '25% OFF',
    rating: 4.9,
    category: OfferCategory.ac,
    icon: CupertinoIcons.snow,
  ),
  MaintenanceOffer(
    title: 'Plumbing',
    providerName: 'Bahrain Pipe & Flow',
    providerPhone: '+973 3918 4412',
    subtitle: 'Leak repair & heater check',
    discountBadge: '15 BHD',
    rating: 4.7,
    category: OfferCategory.plumbing,
    icon: CupertinoIcons.wrench_fill,
  ),
  MaintenanceOffer(
    title: 'Cleaning',
    providerName: 'Pearl Shine Home Care',
    providerPhone: '+973 1781 3025',
    subtitle: 'Move-in deep sanitization',
    discountBadge: '20% OFF',
    rating: 4.8,
    category: OfferCategory.cleaning,
    icon: CupertinoIcons.sparkles,
  ),
  MaintenanceOffer(
    title: 'AC Deep Wash',
    providerName: 'CoolAir Seef',
    providerPhone: '+973 3604 7719',
    subtitle: 'Coil flush & filter replacement',
    discountBadge: '30% OFF',
    rating: 4.6,
    category: OfferCategory.ac,
    icon: CupertinoIcons.snow,
  ),
  MaintenanceOffer(
    title: 'Electrical',
    providerName: 'VoltSafe Bahrain',
    providerPhone: '+973 1729 6540',
    subtitle: 'Breaker panel & socket safety',
    discountBadge: '10 BHD',
    rating: 4.9,
    category: OfferCategory.electrical,
    icon: CupertinoIcons.bolt_fill,
  ),
  MaintenanceOffer(
    title: 'Steam Sofa & Rug',
    providerName: 'FreshNest Services',
    providerPhone: '+973 3351 9082',
    subtitle: 'Odor & stain removal treatment',
    discountBadge: '15% OFF',
    rating: 4.5,
    category: OfferCategory.cleaning,
    icon: CupertinoIcons.sparkles,
  ),
];

const List<ServiceProviderListing> kDummyServiceProviders = [
  ServiceProviderListing(
    id: 'SRV-01',
    serviceTitle: 'Complete HVAC & Split AC Care',
    providerName: 'Gulf Breeze HVAC W.L.L.',
    isCompany: true,
    specialtyBadge: 'Company • Certified HVAC',
    phone: '+973 1742 8890',
    email: 'dispatch@gulfbreezebh.com',
    area: 'Seef, Manama & Northern Gov.',
    priceBhd: 22.000,
    priceUnit: 'per unit visit',
    rating: 4.9,
    completedJobs: 318,
    category: OfferCategory.ac,
    icon: CupertinoIcons.snow,
    features: [
      'Full refrigerant pressure check & R410A/R32 gas top-up',
      'High-pressure indoor coil & outdoor condenser chemical wash',
      'Thermostat calibration & drain line blockage flush',
      '30-day workmanship guarantee with digital report for landlord',
    ],
  ),
  ServiceProviderListing(
    id: 'SRV-02',
    serviceTitle: 'Emergency Plumbing & Water Heaters',
    providerName: 'Hassan Al-Qassab (Master Plumber)',
    isCompany: false,
    specialtyBadge: 'Individual • Licensed Technician',
    phone: '+973 3918 4412',
    email: 'hassan.plumbingbh@gmail.com',
    area: 'Juffair, Adliya & Riffa',
    priceBhd: 15.000,
    priceUnit: 'per callout',
    rating: 4.8,
    completedJobs: 194,
    category: OfferCategory.plumbing,
    icon: CupertinoIcons.wrench_fill,
    features: [
      'Central & electric water heater thermostat and valve replacement',
      'Pressurized pipe leak detection & mixer tap repair',
      'Booster pump inspection & float-valve adjustment',
      'Same-day response within 90 minutes across Bahrain',
    ],
  ),
  ServiceProviderListing(
    id: 'SRV-03',
    serviceTitle: 'Turnover Deep Cleaning & Sanitization',
    providerName: 'Pearl Shine Home Care Co.',
    isCompany: true,
    specialtyBadge: 'Company • Insured Crew',
    phone: '+973 1781 3025',
    email: 'bookings@pearlshinebh.com',
    area: 'All Bahrain Governorates',
    priceBhd: 35.000,
    priceUnit: 'per apartment',
    rating: 4.9,
    completedJobs: 412,
    category: OfferCategory.cleaning,
    icon: CupertinoIcons.sparkles,
    features: [
      'Full kitchen degreasing, oven & hood sanitization',
      'Bathroom descaling, grout steam cleaning & disinfection',
      'Balcony glass washing & interior window tracks',
      'Municipality-approved eco-safe hospital-grade disinfectants',
    ],
  ),
  ServiceProviderListing(
    id: 'SRV-04',
    serviceTitle: 'Electrical Faults & DB Panel Safety',
    providerName: 'VoltSafe Bahrain Engineering',
    isCompany: true,
    specialtyBadge: 'Company • EWA Grade-A',
    phone: '+973 1729 6540',
    email: 'support@voltsafebh.com',
    area: 'Amwaj, Muharraq & Manama',
    priceBhd: 18.000,
    priceUnit: 'per inspection',
    rating: 4.9,
    completedJobs: 276,
    category: OfferCategory.electrical,
    icon: CupertinoIcons.bolt_fill,
    features: [
      'Main distribution board (DB) thermal load & breaker testing',
      'RCD earth-leakage protection verification for tenant safety',
      'Faulty socket, isolator switch & LED driver replacement',
      'Signed EWA compliance checklist for landlord records',
    ],
  ),
  ServiceProviderListing(
    id: 'SRV-05',
    serviceTitle: 'Upholstery & Mattress Steam Refresh',
    providerName: 'Salman Radhi Home Specialist',
    isCompany: false,
    specialtyBadge: 'Individual • Furnished Units',
    phone: '+973 3351 9082',
    email: 'salman.freshnest@gmail.com',
    area: 'Saar, Budaiya & Hamad Town',
    priceBhd: 20.000,
    priceUnit: 'per package',
    rating: 4.6,
    completedJobs: 129,
    category: OfferCategory.cleaning,
    icon: CupertinoIcons.sparkles,
    features: [
      'Hot-water extraction for 7-seater sofa sets & carpets',
      'UV-C dust-mite & allergen steam treatment for mattresses',
      'Fast-dry low-moisture extraction ready within 3 hours',
      'Ideal for furnished apartment tenant handovers',
    ],
  ),
];

final List<OwnedUnit> kDummyOwnedUnits = [
  const OwnedUnit(
    unitName: 'Apt 402',
    location: 'Seef Tower',
    propertyType: '2 BR Apartment',
    monthlyRentBhd: 380.0,
    totalRentCollectedBhd: 4180.0,
    tenantCount: 2,
    maxCapacity: 2,
    activeNeed: 'AC cooling issue & Nov rent overdue',
    needsMaintenance: true,
  ),
  const OwnedUnit(
    unitName: 'Apt 108',
    location: 'Juffair Heights',
    propertyType: '1 BR Apartment',
    monthlyRentBhd: 320.0,
    totalRentCollectedBhd: 3840.0,
    tenantCount: 1,
    maxCapacity: 2,
  ),
  const OwnedUnit(
    unitName: 'Villa 12',
    location: 'Amwaj Lagoon',
    propertyType: '4 BR Villa',
    monthlyRentBhd: 650.0,
    totalRentCollectedBhd: 7800.0,
    tenantCount: 4,
    maxCapacity: 5,
    activeNeed: 'Water heater inspection requested',
    needsMaintenance: true,
  ),
  const OwnedUnit(
    unitName: 'Townhouse 4',
    location: 'Riffa Views',
    propertyType: '3 BR Townhouse',
    monthlyRentBhd: 520.0,
    totalRentCollectedBhd: 6240.0,
    tenantCount: 3,
    maxCapacity: 4,
  ),
  const OwnedUnit(
    unitName: 'Apt 205',
    location: 'Adliya Court',
    propertyType: 'Studio',
    monthlyRentBhd: 290.0,
    totalRentCollectedBhd: 3190.0,
    tenantCount: 1,
    maxCapacity: 1,
    activeNeed: 'Nov rent due Nov 30',
    needsMaintenance: false,
  ),
  const OwnedUnit(
    unitName: 'Apt 301',
    location: 'Saar Gate',
    propertyType: '2 BR Apartment',
    monthlyRentBhd: 340.0,
    totalRentCollectedBhd: 4080.0,
    tenantCount: 2,
    maxCapacity: 3,
  ),
];

final List<PortfolioTransaction> kDummyTransactions = [
  PortfolioTransaction(
    id: 'TXN-8941',
    counterpartyName: 'Gulf Breeze HVAC',
    description: 'Split AC Compressor & Gas Top-up',
    unitLabel: 'Seef Tower • Apt 402',
    amountBhd: 45.0,
    date: DateTime(2026, 11, 24),
    dateLabel: 'Nov 24, 2026',
    paymentMethod: 'BenefitPay',
    partyType: TransactionPartyType.landlordToService,
    status: TransactionStatus.completed,
  ),
  PortfolioTransaction(
    id: 'TXN-8938',
    counterpartyName: 'Mariam Salman',
    description: 'November Monthly Rent',
    unitLabel: 'Riffa Views • Townhouse 4',
    amountBhd: 520.0,
    date: DateTime(2026, 11, 20),
    dateLabel: 'Nov 20, 2026',
    paymentMethod: 'BenefitPay Transfer',
    partyType: TransactionPartyType.tenantToLandlord,
    status: TransactionStatus.completed,
  ),
  PortfolioTransaction(
    id: 'TXN-8930',
    counterpartyName: 'Bahrain Pipe & Flow',
    description: 'Water Heater Valve Replacement',
    unitLabel: 'Amwaj Lagoon • Villa 12',
    amountBhd: 32.5,
    date: DateTime(2026, 11, 18),
    dateLabel: 'Nov 18, 2026',
    paymentMethod: 'Apple Pay',
    partyType: TransactionPartyType.landlordToService,
    status: TransactionStatus.pending,
  ),
  PortfolioTransaction(
    id: 'TXN-8924',
    counterpartyName: 'Yusuf Al-Doseri',
    description: 'November Monthly Rent',
    unitLabel: 'Amwaj Lagoon • Villa 12',
    amountBhd: 650.0,
    date: DateTime(2026, 11, 15),
    dateLabel: 'Nov 15, 2026',
    paymentMethod: 'IBAN Direct Debit',
    partyType: TransactionPartyType.tenantToLandlord,
    status: TransactionStatus.completed,
  ),
  PortfolioTransaction(
    id: 'TXN-8915',
    counterpartyName: 'Pearl Shine Home Care',
    description: 'Deep Sanitization Service',
    unitLabel: 'Saar Gate • Apt 301',
    amountBhd: 28.0,
    date: DateTime(2026, 11, 11),
    dateLabel: 'Nov 11, 2026',
    paymentMethod: 'Apple Pay',
    partyType: TransactionPartyType.landlordToService,
    status: TransactionStatus.completed,
  ),
  PortfolioTransaction(
    id: 'TXN-8909',
    counterpartyName: 'Noora Al-Khalifa',
    description: 'November Monthly Rent (Late)',
    unitLabel: 'Juffair Heights • Apt 108',
    amountBhd: 320.0,
    date: DateTime(2026, 11, 8),
    dateLabel: 'Nov 8, 2026',
    paymentMethod: 'BenefitPay Transfer',
    partyType: TransactionPartyType.tenantToLandlord,
    status: TransactionStatus.completed,
  ),
  PortfolioTransaction(
    id: 'TXN-8897',
    counterpartyName: 'VoltSafe Bahrain',
    description: 'Main Breaker Panel Inspection',
    unitLabel: 'Juffair Heights • Apt 108',
    amountBhd: 18.0,
    date: DateTime(2026, 11, 3),
    dateLabel: 'Nov 3, 2026',
    paymentMethod: 'BenefitPay',
    partyType: TransactionPartyType.landlordToService,
    status: TransactionStatus.completed,
  ),
];

void _showPingTenantDialog(BuildContext context, TenantRentRecord tenant) {
  HapticFeedback.mediumImpact();
  showCupertinoDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      return CupertinoAlertDialog(
        title: const Text('Rent Reminder Pinged'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            'Sent an overdue rent reminder notification to ${tenant.tenantName} '
            'for ${tenant.unitLabel} (${tenant.rentBhd.toStringAsFixed(3)} BHD, ${tenant.dueDateLabel}).',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Done'),
          ),
        ],
      );
    },
  );
}

String _generateOfferClaimCode(MaintenanceOffer offer) {
  final prefix = switch (offer.category) {
    OfferCategory.ac => 'HVAC',
    OfferCategory.plumbing => 'PIPE',
    OfferCategory.cleaning => 'CLN',
    OfferCategory.electrical => 'VOLT',
  };
  final digits = 1000 + Random().nextInt(9000);
  return 'DP-$prefix-$digits';
}

void _showClaimedOfferOverlay(BuildContext context, MaintenanceOffer offer) {
  final claimCode = _generateOfferClaimCode(offer);
  bool copied = false;

  HapticFeedback.heavyImpact();
  showCupertinoModalPopup<void>(
    context: context,
    builder: (BuildContext overlayContext) {
      return StatefulBuilder(
        builder: (context, setOverlayState) {
          final isDark =
              CupertinoTheme.brightnessOf(context) == Brightness.dark;
          final bgColor = kAppBackgroundColor.resolveFrom(context);
          final headingColor = kHeadingColor.resolveFrom(context);
          final bodyColor = kBodyTextColor.resolveFrom(context);
          final secondaryText = kSecondaryTextColor.resolveFrom(context);
          final warmAccentColor = kWarmAccentColor.resolveFrom(context);
          final borderColor = kBorderColor.resolveFrom(context);
          final cardSurfaceColor =
              isDark ? kObsidianSurface : CupertinoColors.white;

          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Container(
                padding: const EdgeInsets.all(22.0),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(24.0),
                  border: Border.all(
                    color: warmAccentColor.withValues(alpha: 0.75),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: kObsidian.withValues(alpha: 0.45),
                      blurRadius: 30.0,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 54.0,
                      height: 54.0,
                      decoration: BoxDecoration(
                        color: warmAccentColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: warmAccentColor, width: 1.2),
                      ),
                      child: Icon(
                        CupertinoIcons.ticket_fill,
                        size: 26.0,
                        color: warmAccentColor,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    Text(
                      'Offer Claimed!',
                      style: TextStyle(
                        fontSize: 21.0,
                        fontWeight: FontWeight.w800,
                        color: headingColor,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      '${offer.title} (${offer.discountBadge}) • ${offer.providerName}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.w600,
                        color: secondaryText,
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: cardSurfaceColor,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: warmAccentColor,
                          width: 1.3,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'YOUR VERIFICATION CODE',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.1,
                              color: secondaryText,
                            ),
                          ),
                          const SizedBox(height: 6.0),
                          Text(
                            claimCode,
                            style: TextStyle(
                              fontSize: 26.0,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2.0,
                              color: headingColor,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          CupertinoButton(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14.0,
                              vertical: 6.0,
                            ),
                            minimumSize: Size.zero,
                            color: kAmberGold,
                            borderRadius: BorderRadius.circular(9.0),
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: claimCode),
                              );
                              HapticFeedback.selectionClick();
                              setOverlayState(() => copied = true);
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  copied
                                      ? CupertinoIcons.checkmark_alt
                                      : CupertinoIcons.doc_on_doc_fill,
                                  size: 13.0,
                                  color: kObsidian,
                                ),
                                const SizedBox(width: 5.0),
                                Text(
                                  copied ? 'Copied to Clipboard' : 'Copy Code',
                                  style: const TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w700,
                                    color: kObsidian,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14.0),
                    Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0x14ECE7CD)
                            : const Color(0x0D02111B),
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: borderColor, width: 0.8),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            CupertinoIcons.phone_arrow_down_left,
                            size: 17.0,
                            color: warmAccentColor,
                          ),
                          const SizedBox(width: 9.0),
                          Expanded(
                            child: Text(
                              '${offer.providerName} (${offer.providerPhone}) will call you shortly to confirm your unit visit. Relay this code to the agent on the call to apply your ${offer.discountBadge} discount.',
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.35,
                                color: bodyColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18.0),
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoButton(
                        color: kPrimaryButtonColor.resolveFrom(context),
                        borderRadius: BorderRadius.circular(kControlRadius),
                        onPressed: () => Navigator.pop(overlayContext),
                        child: Text(
                          'Got It',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w700,
                            color:
                                kPrimaryButtonTextColor.resolveFrom(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

void _showOfferDetailsDialog(BuildContext context, MaintenanceOffer offer) {
  showCupertinoDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      return CupertinoAlertDialog(
        title: Text('${offer.title} (${offer.discountBadge})'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            '${offer.providerName} • ★ ${offer.rating.toStringAsFixed(1)}\n'
            'Contact: ${offer.providerPhone}\n'
            '${offer.subtitle} for your DaarPal registered units in Bahrain.',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(dialogContext);
              _showClaimedOfferOverlay(context, offer);
            },
            child: const Text('Claim Offer'),
          ),
        ],
      );
    },
  );
}

// --- TENANT OFFER REDEMPTION HELPERS ---

String _generateTenantOfferCode(TenantRewardOffer offer) {
  final prefix = switch (offer.category) {
    TenantOfferCategory.groceries => 'GRO',
    TenantOfferCategory.restaurants => 'DINE',
    TenantOfferCategory.lifestyle => 'LIFE',
    TenantOfferCategory.homeCare => 'HOME',
  };
  final digits = 1000 + Random().nextInt(9000);
  return 'DP-$prefix-$digits';
}

void _showTenantClaimedOfferOverlay(
  BuildContext context,
  TenantRewardOffer offer,
) {
  final claimCode = _generateTenantOfferCode(offer);
  bool copied = false;

  HapticFeedback.heavyImpact();
  showCupertinoModalPopup<void>(
    context: context,
    builder: (BuildContext overlayContext) {
      return StatefulBuilder(
        builder: (context, setOverlayState) {
          final isDark =
              CupertinoTheme.brightnessOf(context) == Brightness.dark;
          final bgColor = kAppBackgroundColor.resolveFrom(context);
          final headingColor = kHeadingColor.resolveFrom(context);
          final bodyColor = kBodyTextColor.resolveFrom(context);
          final secondaryText = kSecondaryTextColor.resolveFrom(context);
          final warmAccentColor = kWarmAccentColor.resolveFrom(context);
          final borderColor = kBorderColor.resolveFrom(context);
          final cardSurfaceColor =
              isDark ? kObsidianSurface : CupertinoColors.white;

          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: Container(
                padding: const EdgeInsets.all(22.0),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(24.0),
                  border: Border.all(
                    color: warmAccentColor.withValues(alpha: 0.75),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: kObsidian.withValues(alpha: 0.45),
                      blurRadius: 30.0,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 54.0,
                      height: 54.0,
                      decoration: BoxDecoration(
                        color: warmAccentColor.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: warmAccentColor, width: 1.2),
                      ),
                      child: Icon(
                        CupertinoIcons.gift_fill,
                        size: 26.0,
                        color: warmAccentColor,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    Text(
                      'Reward Unlocked!',
                      style: TextStyle(
                        fontSize: 21.0,
                        fontWeight: FontWeight.w800,
                        color: headingColor,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      '${offer.title} (${offer.discountBadge}) • ${offer.merchantName}\n'
                      'Redeemed for ${offer.pointsRequired} pts • Balance: ${TenantAccountState.rewardPoints} pts',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.0,
                        fontWeight: FontWeight.w600,
                        color: secondaryText,
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 14.0,
                      ),
                      decoration: BoxDecoration(
                        color: cardSurfaceColor,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: warmAccentColor,
                          width: 1.3,
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'PARTNER VOUCHER CODE',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.1,
                              color: secondaryText,
                            ),
                          ),
                          const SizedBox(height: 6.0),
                          Text(
                            claimCode,
                            style: TextStyle(
                              fontSize: 26.0,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2.0,
                              color: headingColor,
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          CupertinoButton(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14.0,
                              vertical: 6.0,
                            ),
                            minimumSize: Size.zero,
                            color: kAmberGold,
                            borderRadius: BorderRadius.circular(9.0),
                            onPressed: () {
                              Clipboard.setData(
                                ClipboardData(text: claimCode),
                              );
                              HapticFeedback.selectionClick();
                              setOverlayState(() => copied = true);
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  copied
                                      ? CupertinoIcons.checkmark_alt
                                      : CupertinoIcons.doc_on_doc_fill,
                                  size: 13.0,
                                  color: kObsidian,
                                ),
                                const SizedBox(width: 5.0),
                                Text(
                                  copied ? 'Copied to Clipboard' : 'Copy Code',
                                  style: const TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w700,
                                    color: kObsidian,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14.0),
                    Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0x14ECE7CD)
                            : const Color(0x0D02111B),
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(color: borderColor, width: 0.8),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            CupertinoIcons.checkmark_seal_fill,
                            size: 17.0,
                            color: warmAccentColor,
                          ),
                          const SizedBox(width: 9.0),
                          Expanded(
                            child: Text(
                              'Present this code at ${offer.merchantName} (${offer.merchantPhone}) or apply it at checkout to enjoy your ${offer.discountBadge} resident reward.',
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.35,
                                color: bodyColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18.0),
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoButton(
                        color: kPrimaryButtonColor.resolveFrom(context),
                        borderRadius: BorderRadius.circular(kControlRadius),
                        onPressed: () => Navigator.pop(overlayContext),
                        child: Text(
                          'Done',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w700,
                            color:
                                kPrimaryButtonTextColor.resolveFrom(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

void _showTenantOfferDetailsDialog(
  BuildContext context,
  TenantRewardOffer offer,
  VoidCallback onPointsChanged,
) {
  final bool hasEnoughPoints =
      TenantAccountState.rewardPoints >= offer.pointsRequired;
  final bool isOnTimeEligible =
      TenantAccountState.currentMonthStatus != RentPaymentStatus.overdue &&
          TenantAccountState.currentMonthStatus != RentPaymentStatus.paidLate;

  showCupertinoDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      return CupertinoAlertDialog(
        title: Text('${offer.title} (${offer.discountBadge})'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            '${offer.merchantName} • ★ ${offer.rating.toStringAsFixed(1)}\n'
            '${offer.subtitle}\n\n'
            'Cost: ${offer.pointsRequired} pts (Your balance: ${TenantAccountState.rewardPoints} pts)\n'
            '${isOnTimeEligible ? "✓ Eligible via on-time rent standing" : "Pay current rent on time to keep redeeming rewards."}',
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
          if (hasEnoughPoints && isOnTimeEligible)
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                TenantAccountState.rewardPoints -= offer.pointsRequired;
                TenantAccountState.claimedOfferIds.add(offer.id);
                onPointsChanged();
                Navigator.pop(dialogContext);
                _showTenantClaimedOfferOverlay(context, offer);
              },
              child: Text('Redeem (${offer.pointsRequired} pts)'),
            ),
        ],
      );
    },
  );
}

void main() {
  runApp(const DaarPalApp());
}

class DaarPalApp extends StatelessWidget {
  const DaarPalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        primaryColor: kBrandAccentColor,
        scaffoldBackgroundColor: kAppBackgroundColor,
      ),
      home: OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Always use the light mode colors on this screen.
    final Color fixedHeadingColor = kHeadingColor.color;
    final Color fixedSubtextColor = kSecondaryTextColor.color;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/start_background.png',
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16.0),
                  Text(
                    'Rent smart, Earn local.',
                    style: TextStyle(
                      fontSize: 34.0,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                      color: fixedHeadingColor,
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Text(
                    "To be the GCC's trusted home for renting, where every on-time rent payment builds value for the tenant, the landlord and the neighborhood.",
                    style: TextStyle(
                      fontSize: 16.0,
                      height: 1.4,
                      color: fixedSubtextColor,
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoButton(
                      color: kPrimaryButtonColor.resolveFrom(context),
                      borderRadius: BorderRadius.circular(kControlRadius),
                      onPressed: () {
                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (_) => const AccountCreationPage(),
                          ),
                        );
                      },
                      child: Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 17.0,
                          fontWeight: FontWeight.w600,
                          color: kPrimaryButtonTextColor.resolveFrom(context),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

CupertinoNavigationBar _buildAuthNavigationBar({
  required BuildContext context,
  required String title,
  required String subtitle,
}) {
  final headingColor = kHeadingColor.resolveFrom(context);
  final secondaryText = kSecondaryTextColor.resolveFrom(context);
  final accentColor = kWarmAccentColor.resolveFrom(context);
  final borderColor = kBorderColor.resolveFrom(context);

  return CupertinoNavigationBar(
    backgroundColor: kAppBackgroundColor,
    border: Border(
      bottom: BorderSide(color: borderColor, width: 0.5),
    ),
    automaticallyImplyLeading: false,
    padding: const EdgeInsetsDirectional.only(start: 16.0, end: 12.0),
    leading: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.asset(
            'assets/icons/logo.png',
            width: 32.0,
            height: 32.0,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 10.0),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
                color: headingColor,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: secondaryText,
              ),
            ),
          ],
        ),
      ],
    ),
    trailing: CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      onPressed: () => Navigator.maybePop(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(CupertinoIcons.chevron_left, size: 18.0, color: accentColor),
          const SizedBox(width: 2.0),
          Text(
            'Back',
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: accentColor,
            ),
          ),
        ],
      ),
    ),
  );
}

class _RoundedInputContainer extends StatelessWidget {
  final Widget child;

  const _RoundedInputContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.0,
      padding: const EdgeInsets.symmetric(horizontal: 14.0),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(kControlRadius),
        border: Border.all(
          color: kBorderColor.resolveFrom(context),
          width: 1.0,
        ),
      ),
      child: child,
    );
  }
}

class _RoundedTextField extends StatelessWidget {
  final TextEditingController controller;
  final IconData icon;
  final String placeholder;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final TextInputAction? textInputAction;
  final bool autocorrect;
  final Widget? suffix;
  final ValueChanged<String>? onSubmitted;

  const _RoundedTextField({
    required this.controller,
    required this.icon,
    required this.placeholder,
    this.obscureText = false,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.autocorrect = true,
    this.suffix,
    this.onSubmitted,
  }) : keyboardType = null;

  @override
  Widget build(BuildContext context) {
    return _RoundedInputContainer(
      child: Row(
        children: [
          Icon(icon, size: 20.0, color: kBurgundy),
          const SizedBox(width: 10.0),
          Expanded(
            child: CupertinoTextField.borderless(
              controller: controller,
              placeholder: placeholder,
              style: const TextStyle(color: kObsidian),
              placeholderStyle: const TextStyle(color: Color(0x7302111B)),
              obscureText: obscureText,
              keyboardType: keyboardType,
              textCapitalization: textCapitalization,
              textInputAction: textInputAction,
              autocorrect: autocorrect,
              onSubmitted: onSubmitted,
              padding: const EdgeInsets.symmetric(vertical: 12.0),
            ),
          ),
          ?suffix,
        ],
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  final String message;

  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    final accentColor = kWarmAccentColor.resolveFrom(context);
    final headingColor = kHeadingColor.resolveFrom(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: accentColor, width: 1.0),
      ),
      child: Text(
        message,
        style: TextStyle(
          color: headingColor,
          fontSize: 13.0,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class AccountCreationPage extends StatefulWidget {
  const AccountCreationPage({super.key});

  @override
  State<AccountCreationPage> createState() => _AccountCreationPageState();
}

class _AccountCreationPageState extends State<AccountCreationPage> {
  UserRole _selectedRole = UserRole.landlord;
  GccCountry _selectedCountry = kGccCountries[0];

  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showCountryPicker() {
    final initialIndex = kGccCountries.indexOf(_selectedCountry);

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext popupContext) {
        return Container(
          height: 260.0,
          color: kAppBackgroundColor.resolveFrom(popupContext),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: kBorderColor.resolveFrom(popupContext),
                        width: 0.5,
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 8.0,
                        ),
                        onPressed: () => Navigator.of(popupContext).pop(),
                        child: Text(
                          'Done',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: kWarmAccentColor.resolveFrom(popupContext),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: CupertinoPicker(
                    itemExtent: 38.0,
                    scrollController: FixedExtentScrollController(
                      initialItem: initialIndex >= 0 ? initialIndex : 0,
                    ),
                    onSelectedItemChanged: (int index) {
                      setState(() => _selectedCountry = kGccCountries[index]);
                    },
                    children: kGccCountries.map((country) {
                      return Center(
                        child: Text(
                          '${country.name} (${country.dialCode})',
                          style: TextStyle(
                            fontSize: 17.0,
                            color: kBodyTextColor.resolveFrom(popupContext),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _handleCreateAccount() {
    if (_fullNameController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty ||
        _usernameController.text.trim().isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      setState(() => _errorMessage = 'Please fill in all fields.');
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      setState(() => _errorMessage = 'Passwords do not match.');
      return;
    }

    setState(() => _errorMessage = null);

    final actualName = _fullNameController.text.trim();
    UserSession.registeredFullName = actualName;
    UserSession.registeredUsername = _usernameController.text.trim();
    UserSession.registeredPhone =
        '${_selectedCountry.dialCode}${_phoneController.text.trim()}';
    UserSession.activeRole = _selectedRole;

    final Widget destination = switch (_selectedRole) {
      UserRole.tenant => TenantDashboardPage(tenantName: actualName),
      UserRole.merchant => MerchantDashboardPage(merchantName: actualName),
      UserRole.landlord => LandlordDashboardPage(landlordName: actualName),
    };

    Navigator.pushAndRemoveUntil(
      context,
      CupertinoPageRoute(builder: (_) => destination),
      (route) => false,
    );
  }

  Widget _buildRoleSegmentLabel(
    BuildContext context,
    UserRole role,
    String label,
  ) {
    final isSelected = _selectedRole == role;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
          color: isSelected
              ? kSegmentActiveTextColor.resolveFrom(context)
              : kBodyTextColor.resolveFrom(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final buttonColor = kPrimaryButtonColor.resolveFrom(context);
    final buttonTextColor = kPrimaryButtonTextColor.resolveFrom(context);
    final accentColor = kWarmAccentColor.resolveFrom(context);

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: _buildAuthNavigationBar(
        context: context,
        title: 'Create account',
        subtitle: 'Join DaarPal in a minute',
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
                  child: Text(
                    'I am a',
                    style: TextStyle(
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                      color: headingColor,
                    ),
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(kControlRadius),
                  child: SizedBox(
                    width: double.infinity,
                    child: CupertinoSlidingSegmentedControl<UserRole>(
                      groupValue: _selectedRole,
                      thumbColor: accentColor,
                      backgroundColor: kSegmentTrackColor.resolveFrom(context),
                      padding: const EdgeInsets.all(4.0),
                      children: {
                        UserRole.landlord: _buildRoleSegmentLabel(
                          context,
                          UserRole.landlord,
                          'Landlord',
                        ),
                        UserRole.tenant: _buildRoleSegmentLabel(
                          context,
                          UserRole.tenant,
                          'Tenant',
                        ),
                        UserRole.merchant: _buildRoleSegmentLabel(
                          context,
                          UserRole.merchant,
                          'Merchant',
                        ),
                      },
                      onValueChanged: (UserRole? value) {
                        if (value != null) {
                          setState(() => _selectedRole = value);
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20.0),
                _RoundedTextField(
                  controller: _fullNameController,
                  icon: CupertinoIcons.person,
                  placeholder: 'Full name',
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12.0),
                _RoundedInputContainer(
                  child: Row(
                    children: [
                      const Icon(
                        CupertinoIcons.phone,
                        size: 20.0,
                        color: kBurgundy,
                      ),
                      const SizedBox(width: 8.0),
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6.0,
                          vertical: 4.0,
                        ),
                        onPressed: _showCountryPicker,
                        minimumSize: Size.zero,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _selectedCountry.dialCode,
                              style: const TextStyle(
                                fontSize: 16.0,
                                color: kObsidian,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 4.0),
                            const Icon(
                              CupertinoIcons.chevron_down,
                              size: 13.0,
                              color: kBurgundy,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 20.0,
                        width: 1.0,
                        margin: const EdgeInsets.symmetric(horizontal: 8.0),
                        color: const Color(0x3302111B),
                      ),
                      Expanded(
                        child: CupertinoTextField.borderless(
                          controller: _phoneController,
                          placeholder: 'Phone number',
                          style: const TextStyle(color: kObsidian),
                          placeholderStyle: const TextStyle(
                            color: Color(0x7302111B),
                          ),
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          textInputAction: TextInputAction.next,
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12.0),
                _RoundedTextField(
                  controller: _usernameController,
                  icon: CupertinoIcons.at,
                  placeholder: 'Username',
                  autocorrect: false,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12.0),
                _RoundedTextField(
                  controller: _passwordController,
                  icon: CupertinoIcons.lock,
                  placeholder: 'Password',
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.next,
                  suffix: CupertinoButton(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                    child: Icon(
                      _obscurePassword
                          ? CupertinoIcons.eye
                          : CupertinoIcons.eye_slash,
                      size: 20.0,
                      color: kBurgundy,
                    ),
                  ),
                ),
                const SizedBox(height: 12.0),
                _RoundedTextField(
                  controller: _confirmPasswordController,
                  icon: CupertinoIcons.lock_shield,
                  placeholder: 'Confirm password',
                  obscureText: _obscureConfirmPassword,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _handleCreateAccount(),
                  suffix: CupertinoButton(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    onPressed: () {
                      setState(
                        () => _obscureConfirmPassword = !_obscureConfirmPassword,
                      );
                    },
                    child: Icon(
                      _obscureConfirmPassword
                          ? CupertinoIcons.eye
                          : CupertinoIcons.eye_slash,
                      size: 20.0,
                      color: kBurgundy,
                    ),
                  ),
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12.0),
                  _ErrorBanner(message: _errorMessage!),
                ],
                const SizedBox(height: 24.0),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: buttonColor,
                    borderRadius: BorderRadius.circular(kControlRadius),
                    onPressed: _handleCreateAccount,
                    child: Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w600,
                        color: buttonTextColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: TextStyle(fontSize: 14.0, color: secondaryText),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          CupertinoPageRoute(
                            builder: (_) => const SignInPage(),
                          ),
                        );
                      },
                      child: Text(
                        'Sign in',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

    void _handleSignIn() {
    if (_identifierController.text.trim().isEmpty ||
        _passwordController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter your username/phone and password.';
      });
      return;
    }

    setState(() => _errorMessage = null);

    final String fallbackName = switch (UserSession.activeRole) {
      UserRole.tenant => 'Zainab Al-Arrayed',
      UserRole.merchant => 'Gulf Breeze HVAC',
      UserRole.landlord => 'Alex',
    };
    final actualName = UserSession.registeredFullName ?? fallbackName;

    final Widget destination = switch (UserSession.activeRole) {
      UserRole.tenant => TenantDashboardPage(tenantName: actualName),
      UserRole.merchant => MerchantDashboardPage(merchantName: actualName),
      UserRole.landlord => LandlordDashboardPage(landlordName: actualName),
    };

    Navigator.pushAndRemoveUntil(
      context,
      CupertinoPageRoute(builder: (_) => destination),
      (route) => false,
    );
  }

  void _showForgotPasswordDialog() {
    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return CupertinoAlertDialog(
          title: const Text('Reset Password'),
          content: const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text(
              'Enter your registered phone number or username on the reset screen to receive a verification code.',
            ),
          ),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final buttonColor = kPrimaryButtonColor.resolveFrom(context);
    final buttonTextColor = kPrimaryButtonTextColor.resolveFrom(context);
    final accentColor = kWarmAccentColor.resolveFrom(context);

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: _buildAuthNavigationBar(
        context: context,
        title: 'Sign in',
        subtitle: 'Welcome back to DaarPal',
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 24.0, 20.0, 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RoundedTextField(
                  controller: _identifierController,
                  icon: CupertinoIcons.person,
                  placeholder: 'Username or phone number',
                  autocorrect: false,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12.0),
                _RoundedTextField(
                  controller: _passwordController,
                  icon: CupertinoIcons.lock,
                  placeholder: 'Password',
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _handleSignIn(),
                  suffix: CupertinoButton(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                    child: Icon(
                      _obscurePassword
                          ? CupertinoIcons.eye
                          : CupertinoIcons.eye_slash,
                      size: 20.0,
                      color: kBurgundy,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: CupertinoButton(
                    padding: const EdgeInsets.only(top: 10.0, right: 4.0),
                    onPressed: _showForgotPasswordDialog,
                    minimumSize: Size.zero,
                    child: Text(
                      'Forgot password?',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                  ),
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 8.0),
                  _ErrorBanner(message: _errorMessage!),
                ],
                const SizedBox(height: 24.0),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: buttonColor,
                    borderRadius: BorderRadius.circular(kControlRadius),
                    onPressed: _handleSignIn,
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w600,
                        color: buttonTextColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: TextStyle(fontSize: 14.0, color: secondaryText),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          CupertinoPageRoute(
                            builder: (_) => const AccountCreationPage(),
                          ),
                        );
                      },
                      child: Text(
                        'Create account',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w700,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SHARED FLOATING GLASS TAB BAR
// ============================================================================

typedef _GlassNavItem = ({String label, IconData icon, IconData activeIcon});

class _IosGlassTabBar extends StatelessWidget {
  final int currentIndex;
  final List<_GlassNavItem> items;
  final ValueChanged<int> onTap;

  const _IosGlassTabBar({
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final activeAccentColor = kWarmAccentColor.resolveFrom(context);

    final Color glassTint = isDark
        ? kObsidianSurface.withValues(alpha: 0.78)
        : kCream.withValues(alpha: 0.76);
    final Color glassRimColor = isDark
        ? kCream.withValues(alpha: 0.25)
        : CupertinoColors.white.withValues(alpha: 0.75);
    final Color inactiveColor = isDark
        ? kCream.withValues(alpha: 0.68)
        : kObsidian.withValues(alpha: 0.62);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28.0),
        boxShadow: [
          BoxShadow(
            color: kObsidian.withValues(alpha: isDark ? 0.45 : 0.14),
            blurRadius: 24.0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.0),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24.0, sigmaY: 24.0),
          child: Container(
            height: 68.0,
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 6.0),
            decoration: BoxDecoration(
              color: glassTint,
              borderRadius: BorderRadius.circular(28.0),
              border: Border.all(color: glassRimColor, width: 1.0),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? [
                        kCream.withValues(alpha: 0.12),
                        kObsidianSurface.withValues(alpha: 0.74),
                      ]
                    : [
                        CupertinoColors.white.withValues(alpha: 0.55),
                        kCream.withValues(alpha: 0.72),
                      ],
              ),
            ),
            child: Row(
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = index == currentIndex;

                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onTap(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      margin: const EdgeInsets.symmetric(horizontal: 1.0),
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? activeAccentColor.withValues(
                                alpha: isDark ? 0.24 : 0.22,
                              )
                            : const Color(0x00000000),
                        borderRadius: BorderRadius.circular(20.0),
                        border: isSelected
                            ? Border.all(
                                color: activeAccentColor.withValues(alpha: 0.55),
                                width: 0.8,
                              )
                            : null,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            isSelected ? item.activeIcon : item.icon,
                            size: 18.0,
                            color: isSelected ? activeAccentColor : inactiveColor,
                          ),
                          const SizedBox(height: 2.0),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 9.5,
                              height: 1.1,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isSelected
                                  ? (isDark ? kCream : kBurgundy)
                                  : inactiveColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// TENANT DASHBOARD & TABS
// ============================================================================

class TenantDashboardPage extends StatefulWidget {
  final String tenantName;

  const TenantDashboardPage({
    super.key,
    required this.tenantName,
  });

  @override
  State<TenantDashboardPage> createState() => _TenantDashboardPageState();
}

class _TenantDashboardPageState extends State<TenantDashboardPage> {
  int _currentIndex = 0;
  String? _tenantName;

  String get _resolvedTenantName => _tenantName ?? widget.tenantName;

  static const List<_GlassNavItem> _tenantNavItems = [
    (
      label: 'Home',
      icon: CupertinoIcons.house,
      activeIcon: CupertinoIcons.house_fill,
    ),
    (
      label: 'Unit',
      icon: CupertinoIcons.building_2_fill,
      activeIcon: CupertinoIcons.building_2_fill,
    ),
    (
      label: 'Payments',
      icon: CupertinoIcons.creditcard,
      activeIcon: CupertinoIcons.creditcard_fill,
    ),
    (
      label: 'Offers',
      icon: CupertinoIcons.tag,
      activeIcon: CupertinoIcons.tag_fill,
    ),
    (
      label: 'Profile',
      icon: CupertinoIcons.person,
      activeIcon: CupertinoIcons.person_fill,
    ),
  ];

  void _openQuickPaySheet() {
    if (TenantAccountState.currentMonthStatus == RentPaymentStatus.paidOnTime ||
        TenantAccountState.currentMonthStatus == RentPaymentStatus.paidLate) {
      showCupertinoDialog<void>(
        context: context,
        builder: (BuildContext dialogContext) {
          return CupertinoAlertDialog(
            title: const Text('Rent Already Paid'),
            content: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                '${TenantAccountState.currentMonthLabel} (${TenantAccountState.lease.monthlyRentBhd.toStringAsFixed(3)} BHD) is settled. Thank you!',
              ),
            ),
            actions: [
              CupertinoDialogAction(
                isDefaultAction: true,
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
      return;
    }

    PaymentMethodItem selectedMethod = UserSession.savedPaymentMethods.firstWhere(
      (m) => m.isDefault,
      orElse: () => UserSession.savedPaymentMethods.first,
    );

    final bool isOverdue =
        TenantAccountState.currentMonthStatus == RentPaymentStatus.overdue;
    final int pointsToEarn = isOverdue ? 0 : 150;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDark =
                CupertinoTheme.brightnessOf(context) == Brightness.dark;
            final bgColor = kAppBackgroundColor.resolveFrom(context);
            final headingColor = kHeadingColor.resolveFrom(context);
            final bodyColor = kBodyTextColor.resolveFrom(context);
            final secondaryText = kSecondaryTextColor.resolveFrom(context);
            final warmAccentColor = kWarmAccentColor.resolveFrom(context);
            final borderColor = kBorderColor.resolveFrom(context);
            final cardColor = isDark ? kObsidianSurface : CupertinoColors.white;

            return Container(
              padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 28.0),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24.0),
                ),
                border: Border(
                  top: BorderSide(color: borderColor, width: 1.0),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40.0,
                        height: 4.5,
                        decoration: BoxDecoration(
                          color: borderColor,
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Quick Pay Rent',
                          style: TextStyle(
                            fontSize: 20.0,
                            fontWeight: FontWeight.w800,
                            color: headingColor,
                          ),
                        ),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          onPressed: () => Navigator.pop(sheetContext),
                          child: Icon(
                            CupertinoIcons.xmark_circle_fill,
                            size: 24.0,
                            color: secondaryText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12.0),
                    Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(color: borderColor, width: 1.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${TenantAccountState.lease.buildingName} • ${TenantAccountState.lease.unitName}',
                            style: TextStyle(
                              fontSize: 13.0,
                              fontWeight: FontWeight.w600,
                              color: secondaryText,
                            ),
                          ),
                          const SizedBox(height: 4.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${TenantAccountState.lease.monthlyRentBhd.toStringAsFixed(3)} BHD',
                                style: TextStyle(
                                  fontSize: 24.0,
                                  fontWeight: FontWeight.w900,
                                  color: headingColor,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9.0,
                                  vertical: 4.0,
                                ),
                                decoration: BoxDecoration(
                                  color: warmAccentColor.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Text(
                                  pointsToEarn > 0
                                      ? '+$pointsToEarn pts Reward'
                                      : 'Late Settlement (0 pts)',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14.0),
                    Text(
                      'Pay With',
                      style: TextStyle(
                        fontSize: 14.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(color: borderColor, width: 1.0),
                      ),
                      child: Column(
                        children: UserSession.savedPaymentMethods.map((method) {
                          final isChosen = method.id == selectedMethod.id;
                          return CupertinoButton(
                            padding: const EdgeInsets.symmetric(vertical: 7.0),
                            minimumSize: Size.zero,
                            onPressed: () {
                              setSheetState(() => selectedMethod = method);
                            },
                            child: Row(
                              children: [
                                Icon(
                                  method.icon,
                                  size: 17.0,
                                  color: warmAccentColor,
                                ),
                                const SizedBox(width: 10.0),
                                Expanded(
                                  child: Text(
                                    method.summaryLabel,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      color: bodyColor,
                                    ),
                                  ),
                                ),
                                Icon(
                                  isChosen
                                      ? CupertinoIcons.largecircle_fill_circle
                                      : CupertinoIcons.circle,
                                  size: 19.0,
                                  color: isChosen
                                      ? warmAccentColor
                                      : secondaryText,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 18.0),
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoButton(
                        color: kPrimaryButtonColor.resolveFrom(context),
                        borderRadius: BorderRadius.circular(kControlRadius),
                        onPressed: () {
                          final newStatus = isOverdue
                              ? RentPaymentStatus.paidLate
                              : RentPaymentStatus.paidOnTime;

                          TenantAccountState.currentMonthStatus = newStatus;
                          if (pointsToEarn > 0) {
                            TenantAccountState.rewardPoints += pointsToEarn;
                            TenantAccountState.onTimeStreakMonths += 1;
                          }

                          final receiptId =
                              'RNT-2026-${12 + Random().nextInt(80)}';
                          TenantAccountState.paymentHistory.insert(
                            0,
                            TenantPaymentHistoryItem(
                              id: receiptId,
                              monthLabel: TenantAccountState.currentMonthLabel,
                              amountBhd:
                                  TenantAccountState.lease.monthlyRentBhd,
                              paidDateLabel: 'Nov 29, 2026',
                              dueDateLabel:
                                  TenantAccountState.currentDueDateLabel,
                              paymentMethod: selectedMethod.title,
                              status: newStatus,
                              pointsEarned: pointsToEarn,
                            ),
                          );

                          HapticFeedback.heavyImpact();
                          setState(() {});
                          Navigator.pop(sheetContext);

                          showCupertinoDialog<void>(
                            context: context,
                            builder: (BuildContext confirmContext) {
                              return CupertinoAlertDialog(
                                title: Text(
                                  pointsToEarn > 0
                                      ? 'Rent Paid On Time! +$pointsToEarn pts'
                                      : 'Rent Payment Confirmed',
                                ),
                                content: Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    'Paid ${TenantAccountState.lease.monthlyRentBhd.toStringAsFixed(3)} BHD to ${TenantAccountState.lease.landlordName} '
                                    'via ${selectedMethod.summaryLabel}.\n\n'
                                    'Your reward balance is now ${TenantAccountState.rewardPoints} pts. Redeem points in the Offers tab!',
                                  ),
                                ),
                                actions: [
                                  CupertinoDialogAction(
                                    isDefaultAction: true,
                                    onPressed: () =>
                                        Navigator.pop(confirmContext),
                                    child: const Text('Awesome'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        child: Text(
                          'Confirm & Pay ${TenantAccountState.lease.monthlyRentBhd.toStringAsFixed(3)} BHD',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w700,
                            color:
                                kPrimaryButtonTextColor.resolveFrom(context),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = kAppBackgroundColor.resolveFrom(context);
    final List<Widget> pages = [
      TenantHomeTab(
        tenantName: _resolvedTenantName,
        onQuickPayPressed: _openQuickPaySheet,
        onOpenOffersTab: () => setState(() => _currentIndex = 3),
        onPointsUpdated: () => setState(() {}),
      ),
      TenantUnitTab(
        onQuickPayPressed: _openQuickPaySheet,
      ),
      TenantPaymentsTab(
        onQuickPayPressed: _openQuickPaySheet,
        onMethodsChanged: () => setState(() {}),
      ),
      TenantOffersTab(
        onPointsUpdated: () => setState(() {}),
      ),
      TenantProfileTab(
        tenantName: _resolvedTenantName,
        onNameUpdated: (String updatedName) {
          setState(() => _tenantName = updatedName);
        },
        onOpenUnitTab: () => setState(() => _currentIndex = 1),
        onOpenPaymentsTab: () => setState(() => _currentIndex = 2),
        onOpenOffersTab: () => setState(() => _currentIndex = 3),
      ),
    ];

    return ColoredBox(
      color: bgColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          IndexedStack(
            index: _currentIndex,
            children: pages,
          ),
          Positioned(
            left: 12.0,
            right: 12.0,
            bottom: 0.0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: _IosGlassTabBar(
                  currentIndex: _currentIndex,
                  items: _tenantNavItems,
                  onTap: (int index) {
                    HapticFeedback.selectionClick();
                    setState(() => _currentIndex = index);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TenantHomeTab extends StatelessWidget {
  final String tenantName;
  final VoidCallback onQuickPayPressed;
  final VoidCallback onOpenOffersTab;
  final VoidCallback onPointsUpdated;

  const TenantHomeTab({
    super.key,
    required this.tenantName,
    required this.onQuickPayPressed,
    required this.onOpenOffersTab,
    required this.onPointsUpdated,
  });

  void _showNotificationsSheet(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Resident Notifications'),
          message: Text(
            '• ${TenantAccountState.currentMonthLabel} (${TenantAccountState.lease.monthlyRentBhd.toStringAsFixed(3)} BHD) is ${TenantAccountState.currentDueDateLabel}.\n'
            '• Pay on time to earn +150 DaarPal Reward Points!',
          ),
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Close'),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final lease = TenantAccountState.lease;
    final status = TenantAccountState.currentMonthStatus;
    final bool isPaid = status == RentPaymentStatus.paidOnTime ||
        status == RentPaymentStatus.paidLate;

    late final String statusLabel;
    late final Color badgeBg;
    late final Color badgeText;
    late final Color badgeBorder;

    switch (status) {
      case RentPaymentStatus.paidOnTime:
        statusLabel = 'Paid on Time';
        badgeBg = isDark ? const Color(0xFF14532D) : const Color(0xFFDCFCE7);
        badgeText = isDark ? const Color(0xFFBBF7D0) : const Color(0xFF166534);
        badgeBorder =
            isDark ? const Color(0xFF22C55E) : const Color(0xFF86EFAC);
        break;
      case RentPaymentStatus.overdue:
        statusLabel = 'Overdue';
        badgeBg = isDark ? const Color(0xFF7F1D1D) : const Color(0xFFFEE2E2);
        badgeText = isDark ? const Color(0xFFFECACA) : const Color(0xFF991B1B);
        badgeBorder =
            isDark ? const Color(0xFFEF4444) : const Color(0xFFFCA5A5);
        break;
      case RentPaymentStatus.paidLate:
        statusLabel = 'Paid Late';
        badgeBg = isDark ? const Color(0xFF7C2D12) : const Color(0xFFFFEDD5);
        badgeText = isDark ? const Color(0xFFFED7AA) : const Color(0xFF9A3412);
        badgeBorder =
            isDark ? const Color(0xFFF97316) : const Color(0xFFFDBA74);
        break;
      case RentPaymentStatus.due:
        statusLabel = 'Due';
        badgeBg = isDark ? const Color(0xFF1E3A8A) : const Color(0xFFDBEAFE);
        badgeText = isDark ? const Color(0xFFBFDBFE) : const Color(0xFF1E40AF);
        badgeBorder =
            isDark ? const Color(0xFF3B82F6) : const Color(0xFF93C5FD);
        break;
    }

    final double leaseProgress =
        ((lease.totalLeaseMonths - lease.monthsRemaining) /
                lease.totalLeaseMonths)
            .clamp(0.0, 1.0);

    final int nextTierTarget = 600;
    final double pointsProgress =
        (TenantAccountState.rewardPoints / nextTierTarget).clamp(0.0, 1.0);

    final featuredOffers = kDummyTenantOffers.take(3).toList();

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        padding: const EdgeInsetsDirectional.only(start: 16.0, end: 12.0),
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/icons/logo.png',
                width: 32.0,
                height: 32.0,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 10.0),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DaarPal',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    color: headingColor,
                  ),
                ),
                Text(
                  '${lease.buildingName} • ${lease.unitName}',
                  style: TextStyle(
                    fontSize: 12.0,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: () => _showNotificationsSheet(context),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                CupertinoIcons.bell_fill,
                size: 22.0,
                color: headingColor,
              ),
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 8.5,
                  height: 8.5,
                  decoration: BoxDecoration(
                    color: warmAccentColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello $tenantName',
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.4,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Pay your rent on time to earn local rewards across Bahrain.',
                  style: TextStyle(fontSize: 14.0, color: secondaryText),
                ),
                const SizedBox(height: 18.0),

                // CURRENT RENT & QUICK PAY CARD
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.calendar,
                                size: 16.0,
                                color: warmAccentColor,
                              ),
                              const SizedBox(width: 6.0),
                              Text(
                                TenantAccountState.currentMonthLabel,
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 4.0,
                            ),
                            decoration: BoxDecoration(
                              color: badgeBg,
                              borderRadius: BorderRadius.circular(20.0),
                              border: Border.all(color: badgeBorder, width: 0.8),
                            ),
                            child: Text(
                              statusLabel,
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w700,
                                color: badgeText,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.baseline,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      lease.monthlyRentBhd.toStringAsFixed(3),
                                      style: TextStyle(
                                        fontSize: 30.0,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.5,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(width: 6.0),
                                    Text(
                                      'BHD',
                                      style: TextStyle(
                                        fontSize: 15.0,
                                        fontWeight: FontWeight.w700,
                                        color: warmAccentColor,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3.0),
                                Text(
                                  isPaid
                                      ? 'Settled • Next cycle Jan 3, 2027'
                                      : '${TenantAccountState.currentDueDateLabel} • +150 pts if paid on time',
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    color: secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10.0),
                          CupertinoButton(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 11.0,
                            ),
                            minimumSize: Size.zero,
                            color: isPaid
                                ? (isDark
                                    ? const Color(0x26ECE7CD)
                                    : const Color(0x147A323E))
                                : kPrimaryButtonColor.resolveFrom(context),
                            borderRadius: BorderRadius.circular(12.0),
                            onPressed: onQuickPayPressed,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  isPaid
                                      ? CupertinoIcons.checkmark_alt_circle_fill
                                      : CupertinoIcons.bolt_fill,
                                  size: 16.0,
                                  color: isPaid
                                      ? headingColor
                                      : kPrimaryButtonTextColor
                                          .resolveFrom(context),
                                ),
                                const SizedBox(width: 6.0),
                                Text(
                                  isPaid ? 'Paid' : 'Quick Pay',
                                  style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w700,
                                    color: isPaid
                                        ? headingColor
                                        : kPrimaryButtonTextColor
                                            .resolveFrom(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Container(
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0x14ECE7CD)
                              : const Color(0x0D02111B),
                          borderRadius: BorderRadius.circular(13.0),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.clock_fill,
                                      size: 14.0,
                                      color: warmAccentColor,
                                    ),
                                    const SizedBox(width: 6.0),
                                    Text(
                                      'Lease Remaining',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: bodyColor,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  '${lease.monthsRemaining} months left (Ends ${lease.leaseEndDate})',
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w700,
                                    color: headingColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8.0),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                return Container(
                                  height: 7.0,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0x26ECE7CD)
                                        : const Color(0x1F02111B),
                                    borderRadius: BorderRadius.circular(6.0),
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      height: 7.0,
                                      width:
                                          constraints.maxWidth * leaseProgress,
                                      decoration: BoxDecoration(
                                        color: warmAccentColor,
                                        borderRadius:
                                            BorderRadius.circular(6.0),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16.0),

                // ON-TIME REWARDS POINTS SYSTEM CARD
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(
                      color: kAmberGold.withValues(alpha: 0.65),
                      width: 1.1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40.0,
                            height: 40.0,
                            decoration: BoxDecoration(
                              color: kAmberGold.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: const Icon(
                              CupertinoIcons.star_circle_fill,
                              size: 22.0,
                              color: kAmberGold,
                            ),
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'DaarPal Reward Points',
                                  style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  '${TenantAccountState.onTimeStreakMonths}-month on-time payment streak',
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    color: secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11.0,
                              vertical: 6.0,
                            ),
                            decoration: BoxDecoration(
                              color: kAmberGold,
                              borderRadius: BorderRadius.circular(11.0),
                            ),
                            child: Text(
                              '${TenantAccountState.rewardPoints} pts',
                              style: const TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w900,
                                color: kObsidian,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12.0),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return Container(
                            height: 8.0,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0x26ECE7CD)
                                  : const Color(0x1F02111B),
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 350),
                                height: 8.0,
                                width: constraints.maxWidth * pointsProgress,
                                decoration: BoxDecoration(
                                  color: kAmberGold,
                                  borderRadius: BorderRadius.circular(6.0),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Earn +150 pts every month you pay rent on time.',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: secondaryText,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            onPressed: onOpenOffersTab,
                            child: Text(
                              'Redeem →',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: warmAccentColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),

                // 3 FEATURED REWARD OFFERS GRID
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Redeemable Offers',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: onOpenOffersTab,
                      child: Text(
                        'View all',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w700,
                          color: warmAccentColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                Row(
                  children: List.generate(featuredOffers.length, (i) {
                    final offer = featuredOffers[i];
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: i < featuredOffers.length - 1 ? 10.0 : 0.0,
                        ),
                        child: _TenantRewardOfferCard(
                          offer: offer,
                          compact: true,
                          onPressed: () => _showTenantOfferDetailsDialog(
                            context,
                            offer,
                            onPointsUpdated,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TenantUnitTab extends StatelessWidget {
  final VoidCallback onQuickPayPressed;

  const TenantUnitTab({
    super.key,
    required this.onQuickPayPressed,
  });

  void _showMaintenanceRequestSheet(BuildContext context) {
    const List<String> issueTypes = [
      'Air Conditioning (AC)',
      'Plumbing & Water Heater',
      'Electrical & Lighting',
      'Appliance / Door Lock',
    ];
    String selectedType = issueTypes[0];
    final notesController = TextEditingController();

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDark =
                CupertinoTheme.brightnessOf(context) == Brightness.dark;
            final bgColor = kAppBackgroundColor.resolveFrom(context);
            final headingColor = kHeadingColor.resolveFrom(context);
            final secondaryText = kSecondaryTextColor.resolveFrom(context);
            final warmAccentColor = kWarmAccentColor.resolveFrom(context);
            final borderColor = kBorderColor.resolveFrom(context);
            final cardColor = isDark ? kObsidianSurface : CupertinoColors.white;

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 28.0),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24.0),
                  ),
                  border: Border(
                    top: BorderSide(color: borderColor, width: 1.0),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40.0,
                          height: 4.5,
                          decoration: BoxDecoration(
                            color: borderColor,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Request Unit Maintenance',
                            style: TextStyle(
                              fontSize: 19.0,
                              fontWeight: FontWeight.w800,
                              color: headingColor,
                            ),
                          ),
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            onPressed: () => Navigator.pop(sheetContext),
                            child: Icon(
                              CupertinoIcons.xmark_circle_fill,
                              size: 22.0,
                              color: secondaryText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        'Notify ${TenantAccountState.lease.landlordName} for ${TenantAccountState.lease.buildingName} • ${TenantAccountState.lease.unitName}.',
                        style: TextStyle(fontSize: 13.0, color: secondaryText),
                      ),
                      const SizedBox(height: 14.0),
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        children: issueTypes.map((type) {
                          final isSelected = selectedType == type;
                          return CupertinoButton(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 8.0,
                            ),
                            minimumSize: Size.zero,
                            color: isSelected ? warmAccentColor : cardColor,
                            borderRadius: BorderRadius.circular(10.0),
                            onPressed: () {
                              setSheetState(() => selectedType = type);
                            },
                            child: Text(
                              type,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? (isDark ? kObsidian : kCream)
                                    : headingColor,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 14.0),
                      CupertinoTextField(
                        controller: notesController,
                        placeholder: 'Describe the issue and preferred visit time...',
                        maxLines: 3,
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: CupertinoColors.white,
                          borderRadius: BorderRadius.circular(kControlRadius),
                          border: Border.all(color: borderColor, width: 1.0),
                        ),
                        style: const TextStyle(color: kObsidian),
                        placeholderStyle:
                            const TextStyle(color: Color(0x7302111B)),
                      ),
                      const SizedBox(height: 18.0),
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoButton(
                          color: kPrimaryButtonColor.resolveFrom(context),
                          borderRadius: BorderRadius.circular(kControlRadius),
                          onPressed: () {
                            HapticFeedback.mediumImpact();
                            Navigator.pop(sheetContext);
                            showCupertinoDialog<void>(
                              context: context,
                              builder: (BuildContext confirmContext) {
                                return CupertinoAlertDialog(
                                  title: const Text('Maintenance Request Sent'),
                                  content: Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      'Your $selectedType request has been sent to ${TenantAccountState.lease.landlordName}.',
                                    ),
                                  ),
                                  actions: [
                                    CupertinoDialogAction(
                                      isDefaultAction: true,
                                      onPressed: () =>
                                          Navigator.pop(confirmContext),
                                      child: const Text('Done'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Text(
                            'Send Request to Landlord',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w700,
                              color:
                                  kPrimaryButtonTextColor.resolveFrom(context),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    const lease = TenantAccountState.lease;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'My Rented Unit',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // UNIT HERO CARD
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48.0,
                            height: 48.0,
                            decoration: BoxDecoration(
                              color: kBurgundy,
                              borderRadius: BorderRadius.circular(14.0),
                            ),
                            child: const Icon(
                              CupertinoIcons.building_2_fill,
                              size: 24.0,
                              color: kCream,
                            ),
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${lease.buildingName} • ${lease.unitName}',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                                const SizedBox(height: 3.0),
                                Text(
                                  lease.area,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Row(
                        children: [
                          _SummaryPill(
                            icon: CupertinoIcons.bed_double_fill,
                            label: '${lease.bedrooms} Beds',
                          ),
                          const SizedBox(width: 8.0),
                          _SummaryPill(
                            icon: CupertinoIcons.drop_fill,
                            label: '${lease.bathrooms} Baths',
                          ),
                          const SizedBox(width: 8.0),
                          _SummaryPill(
                            icon: CupertinoIcons.square_grid_2x2_fill,
                            label: '${lease.areaSqm.toInt()} m²',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),

                // LEASE AGREEMENT DETAILS
                Text(
                  'Lease & Financial Terms',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      _ProfileInfoRow(
                        icon: CupertinoIcons.money_dollar_circle_fill,
                        label: 'Monthly Rent',
                        value: '${lease.monthlyRentBhd.toStringAsFixed(3)} BHD / month',
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.shield_lefthalf_fill,
                        label: 'Security Deposit Held',
                        value: '${lease.securityDepositBhd.toStringAsFixed(3)} BHD (Refundable)',
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.calendar_today,
                        label: 'Contract Period',
                        value:
                            '${lease.leaseStartDate} – ${lease.leaseEndDate} (${lease.monthsRemaining} mos left)',
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.bolt_fill,
                        label: 'Utilities & EWA',
                        value: lease.ewaPolicy,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.car_detailed,
                        label: 'Parking & Furnishing',
                        value: '${lease.parkingSlot} • ${lease.furnishedStatus}',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),

                // LANDLORD CONTACT & QUICK ACTIONS
                Text(
                  'Landlord & Support',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 42.0,
                            height: 42.0,
                            decoration: BoxDecoration(
                              color: warmAccentColor.withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'KM',
                              style: TextStyle(
                                fontSize: 15.0,
                                fontWeight: FontWeight.w800,
                                color: headingColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lease.landlordName,
                                  style: TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  '${lease.landlordPhone} • ${lease.landlordEmail}',
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    color: secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        children: [
                          Expanded(
                            child: CupertinoButton(
                              padding: const EdgeInsets.symmetric(vertical: 10.0),
                              color: kAmberGold,
                              borderRadius: BorderRadius.circular(11.0),
                              onPressed: () =>
                                  _showMaintenanceRequestSheet(context),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    CupertinoIcons.wrench_fill,
                                    size: 15.0,
                                    color: kObsidian,
                                  ),
                                  SizedBox(width: 6.0),
                                  Text(
                                    'Request Repair',
                                    style: TextStyle(
                                      fontSize: 13.0,
                                      fontWeight: FontWeight.w700,
                                      color: kObsidian,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10.0),
                          Expanded(
                            child: CupertinoButton(
                              padding: const EdgeInsets.symmetric(vertical: 10.0),
                              color: kPrimaryButtonColor.resolveFrom(context),
                              borderRadius: BorderRadius.circular(11.0),
                              onPressed: onQuickPayPressed,
                              child: Text(
                                'Pay Rent',
                                style: TextStyle(
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w700,
                                  color: kPrimaryButtonTextColor
                                      .resolveFrom(context),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),

                // INCLUDED AMENITIES
                Text(
                  'Included Building Amenities',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  padding: const EdgeInsets.all(14.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: List.generate(lease.amenities.length, (index) {
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom:
                              index < lease.amenities.length - 1 ? 10.0 : 0.0,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              CupertinoIcons.checkmark_circle_fill,
                              size: 16.0,
                              color: warmAccentColor,
                            ),
                            const SizedBox(width: 10.0),
                            Expanded(
                              child: Text(
                                lease.amenities[index],
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: bodyColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum TenantPaymentFilter { all, onTime, late }

class TenantPaymentsTab extends StatefulWidget {
  final VoidCallback onQuickPayPressed;
  final VoidCallback onMethodsChanged;

  const TenantPaymentsTab({
    super.key,
    required this.onQuickPayPressed,
    required this.onMethodsChanged,
  });

  @override
  State<TenantPaymentsTab> createState() => _TenantPaymentsTabState();
}

class _TenantPaymentsTabState extends State<TenantPaymentsTab> {
  TenantPaymentFilter _selectedFilter = TenantPaymentFilter.all;

  List<TenantPaymentHistoryItem> get _filteredHistory {
    return TenantAccountState.paymentHistory.where((item) {
      switch (_selectedFilter) {
        case TenantPaymentFilter.all:
          return true;
        case TenantPaymentFilter.onTime:
          return item.status == RentPaymentStatus.paidOnTime;
        case TenantPaymentFilter.late:
          return item.status == RentPaymentStatus.paidLate;
      }
    }).toList();
  }

  void _showAddPaymentMethodSheet() {
    const List<String> methodTypes = [
      'BenefitPay',
      'Debit / Credit Card',
      'Apple Pay',
      'Bank IBAN',
    ];

    String selectedType = methodTypes[0];
    final labelController = TextEditingController();
    final accountController = TextEditingController();
    bool setAsDefault = true;
    String? errorText;

    IconData iconForType(String type) {
      switch (type) {
        case 'BenefitPay':
          return CupertinoIcons.device_phone_portrait;
        case 'Bank IBAN':
          return CupertinoIcons.building_2_fill;
        default:
          return CupertinoIcons.creditcard_fill;
      }
    }

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDark =
                CupertinoTheme.brightnessOf(context) == Brightness.dark;
            final bgColor = kAppBackgroundColor.resolveFrom(context);
            final headingColor = kHeadingColor.resolveFrom(context);
            final bodyColor = kBodyTextColor.resolveFrom(context);
            final secondaryText = kSecondaryTextColor.resolveFrom(context);
            final warmAccentColor = kWarmAccentColor.resolveFrom(context);
            final borderColor = kBorderColor.resolveFrom(context);
            final cardColor = isDark ? kObsidianSurface : CupertinoColors.white;

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 28.0),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24.0),
                  ),
                  border: Border(
                    top: BorderSide(color: borderColor, width: 1.0),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 38.0,
                            height: 4.5,
                            decoration: BoxDecoration(
                              color: borderColor,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Add Payment Method',
                              style: TextStyle(
                                fontSize: 19.0,
                                fontWeight: FontWeight.w800,
                                color: headingColor,
                              ),
                            ),
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              onPressed: () => Navigator.pop(sheetContext),
                              child: Icon(
                                CupertinoIcons.xmark_circle_fill,
                                size: 22.0,
                                color: secondaryText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12.0),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: methodTypes.map((type) {
                            final isSelected = selectedType == type;
                            return CupertinoButton(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12.0,
                                vertical: 8.0,
                              ),
                              minimumSize: Size.zero,
                              color: isSelected ? warmAccentColor : cardColor,
                              borderRadius: BorderRadius.circular(10.0),
                              onPressed: () {
                                setSheetState(() {
                                  selectedType = type;
                                  errorText = null;
                                });
                              },
                              child: Text(
                                type,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: isSelected
                                      ? (isDark ? kObsidian : kCream)
                                      : headingColor,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 14.0),
                        CupertinoTextField(
                          controller: labelController,
                          placeholder: 'Nickname (Optional, e.g. Personal Card)',
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 12.0,
                          ),
                          decoration: BoxDecoration(
                            color: CupertinoColors.white,
                            borderRadius: BorderRadius.circular(kControlRadius),
                            border: Border.all(color: borderColor, width: 1.0),
                          ),
                          style: const TextStyle(color: kObsidian),
                          placeholderStyle:
                              const TextStyle(color: Color(0x7302111B)),
                        ),
                        const SizedBox(height: 12.0),
                        CupertinoTextField(
                          controller: accountController,
                          placeholder: 'Card / IBAN / Mobile number',
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 12.0,
                          ),
                          decoration: BoxDecoration(
                            color: CupertinoColors.white,
                            borderRadius: BorderRadius.circular(kControlRadius),
                            border: Border.all(color: borderColor, width: 1.0),
                          ),
                          style: const TextStyle(color: kObsidian),
                          placeholderStyle:
                              const TextStyle(color: Color(0x7302111B)),
                        ),
                        const SizedBox(height: 12.0),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 8.0,
                          ),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(kControlRadius),
                            border: Border.all(color: borderColor, width: 1.0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Set as default rent payment method',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                              CupertinoSwitch(
                                value: setAsDefault,
                                activeTrackColor: warmAccentColor,
                                onChanged: (bool val) {
                                  setSheetState(() => setAsDefault = val);
                                },
                              ),
                            ],
                          ),
                        ),
                        if (errorText != null) ...[
                          const SizedBox(height: 10.0),
                          _ErrorBanner(message: errorText!),
                        ],
                        const SizedBox(height: 18.0),
                        SizedBox(
                          width: double.infinity,
                          child: CupertinoButton(
                            color: kPrimaryButtonColor.resolveFrom(context),
                            borderRadius: BorderRadius.circular(kControlRadius),
                            onPressed: () {
                              final rawAccount = accountController.text.trim();
                              if (rawAccount.length < 4) {
                                setSheetState(() {
                                  errorText =
                                      'Enter at least the last 4 digits of your account or card.';
                                });
                                return;
                              }

                              final customTitle = labelController.text.trim();
                              final lastFour = rawAccount.substring(
                                rawAccount.length - 4,
                              );
                              final newItem = PaymentMethodItem(
                                id: 'PM-${DateTime.now().millisecondsSinceEpoch}',
                                type: selectedType,
                                title: customTitle.isNotEmpty
                                    ? customTitle
                                    : selectedType,
                                detail: '****$lastFour',
                                icon: iconForType(selectedType),
                                isDefault: setAsDefault,
                              );

                              setState(() {
                                UserSession.addPaymentMethod(newItem);
                              });
                              widget.onMethodsChanged();
                              Navigator.pop(sheetContext);
                            },
                            child: Text(
                              'Save Method',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                                color: kPrimaryButtonTextColor
                                    .resolveFrom(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSegmentLabel(
    BuildContext context,
    TenantPaymentFilter filter,
    String label,
  ) {
    final isSelected = _selectedFilter == filter;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: isSelected
              ? kSegmentActiveTextColor.resolveFrom(context)
              : kBodyTextColor.resolveFrom(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final double totalPaidYtd = TenantAccountState.paymentHistory.fold(
      0.0,
      (sum, item) => sum + item.amountBhd,
    );
    final int totalPointsEarned = TenantAccountState.paymentHistory.fold(
      0,
      (sum, item) => sum + item.pointsEarned,
    );
    final bool isCurrentPaid =
        TenantAccountState.currentMonthStatus == RentPaymentStatus.paidOnTime ||
            TenantAccountState.currentMonthStatus == RentPaymentStatus.paidLate;

    final visibleHistory = _filteredHistory;
    final paymentMethods = UserSession.savedPaymentMethods;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Rent Payments',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: _showAddPaymentMethodSheet,
          child: Icon(
            CupertinoIcons.plus_circle_fill,
            size: 22.0,
            color: warmAccentColor,
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SUMMARY & QUICK PAY CARD
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Rent Paid (2026 Lease)',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: secondaryText,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            totalPaidYtd.toStringAsFixed(3),
                            style: TextStyle(
                              fontSize: 28.0,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: headingColor,
                            ),
                          ),
                          const SizedBox(width: 6.0),
                          Text(
                            'BHD',
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w700,
                              color: warmAccentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        children: [
                          _SummaryPill(
                            icon: CupertinoIcons.star_fill,
                            label: '$totalPointsEarned pts Earned',
                            highlight: true,
                          ),
                          const SizedBox(width: 8.0),
                          _SummaryPill(
                            icon: CupertinoIcons.checkmark_shield_fill,
                            label:
                                '${TenantAccountState.paymentHistory.length} Receipts',
                          ),
                        ],
                      ),
                      if (!isCurrentPaid) ...[
                        const SizedBox(height: 14.0),
                        SizedBox(
                          width: double.infinity,
                          child: CupertinoButton(
                            padding: const EdgeInsets.symmetric(vertical: 11.0),
                            color: kPrimaryButtonColor.resolveFrom(context),
                            borderRadius: BorderRadius.circular(12.0),
                            onPressed: widget.onQuickPayPressed,
                            child: Text(
                              'Pay ${TenantAccountState.currentMonthLabel} (${TenantAccountState.lease.monthlyRentBhd.toStringAsFixed(3)} BHD)',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: kPrimaryButtonTextColor
                                    .resolveFrom(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),

                // SAVED PAYMENT METHODS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Payment Methods',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 5.0,
                      ),
                      minimumSize: Size.zero,
                      color: kAmberGold,
                      borderRadius: BorderRadius.circular(9.0),
                      onPressed: _showAddPaymentMethodSheet,
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            CupertinoIcons.plus,
                            size: 12.5,
                            color: kObsidian,
                          ),
                          SizedBox(width: 4.0),
                          Text(
                            'Add Method',
                            style: TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.w700,
                              color: kObsidian,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                SizedBox(
                  height: 82.0,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: paymentMethods.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 10.0),
                    itemBuilder: (context, index) {
                      final method = paymentMethods[index];
                      return CupertinoButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                          setState(() {
                            UserSession.setDefaultPaymentMethod(method.id);
                          });
                          widget.onMethodsChanged();
                        },
                        child: Container(
                          width: 174.0,
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            color: cardSurfaceColor,
                            borderRadius: BorderRadius.circular(14.0),
                            border: Border.all(
                              color: method.isDefault
                                  ? warmAccentColor
                                  : borderColor,
                              width: method.isDefault ? 1.3 : 1.0,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    method.icon,
                                    size: 17.0,
                                    color: warmAccentColor,
                                  ),
                                  if (method.isDefault)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6.0,
                                        vertical: 2.0,
                                      ),
                                      decoration: BoxDecoration(
                                        color: warmAccentColor
                                            .withValues(alpha: 0.2),
                                        borderRadius:
                                            BorderRadius.circular(6.0),
                                      ),
                                      child: Text(
                                        'DEFAULT',
                                        style: TextStyle(
                                          fontSize: 9.0,
                                          fontWeight: FontWeight.w800,
                                          color: headingColor,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    method.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.0,
                                      fontWeight: FontWeight.w700,
                                      color: headingColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    method.detail,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20.0),

                // FILTER SEGMENTED CONTROL
                ClipRRect(
                  borderRadius: BorderRadius.circular(kControlRadius),
                  child: SizedBox(
                    width: double.infinity,
                    child: CupertinoSlidingSegmentedControl<TenantPaymentFilter>(
                      groupValue: _selectedFilter,
                      thumbColor: warmAccentColor,
                      backgroundColor: kSegmentTrackColor.resolveFrom(context),
                      padding: const EdgeInsets.all(4.0),
                      children: {
                        TenantPaymentFilter.all: _buildSegmentLabel(
                          context,
                          TenantPaymentFilter.all,
                          'All (${TenantAccountState.paymentHistory.length})',
                        ),
                        TenantPaymentFilter.onTime: _buildSegmentLabel(
                          context,
                          TenantPaymentFilter.onTime,
                          'On Time',
                        ),
                        TenantPaymentFilter.late: _buildSegmentLabel(
                          context,
                          TenantPaymentFilter.late,
                          'Late',
                        ),
                      },
                      onValueChanged: (TenantPaymentFilter? value) {
                        if (value != null) {
                          setState(() => _selectedFilter = value);
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16.0),

                Text(
                  'Rent Transaction History',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleHistory.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10.0),
                  itemBuilder: (context, index) {
                    final item = visibleHistory[index];
                    final bool isOnTime =
                        item.status == RentPaymentStatus.paidOnTime;

                    return Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: cardSurfaceColor,
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(color: borderColor, width: 1.0),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 42.0,
                            height: 42.0,
                            decoration: BoxDecoration(
                              color: isOnTime
                                  ? (isDark
                                      ? const Color(0xFF14532D)
                                      : const Color(0xFFDCFCE7))
                                  : (isDark
                                      ? const Color(0xFF7C2D12)
                                      : const Color(0xFFFFEDD5)),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Icon(
                              isOnTime
                                  ? CupertinoIcons.checkmark_seal_fill
                                  : CupertinoIcons.clock_fill,
                              size: 20.0,
                              color: isOnTime
                                  ? (isDark
                                      ? const Color(0xFFBBF7D0)
                                      : const Color(0xFF166534))
                                  : (isDark
                                      ? const Color(0xFFFED7AA)
                                      : const Color(0xFF9A3412)),
                            ),
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.monthLabel,
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: bodyColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  'Paid ${item.paidDateLabel} • ${item.paymentMethod}',
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    color: secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${item.amountBhd.toStringAsFixed(3)} BHD',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w800,
                                  color: headingColor,
                                ),
                              ),
                              const SizedBox(height: 3.0),
                              Text(
                                isOnTime
                                    ? 'On Time (+${item.pointsEarned} pts)'
                                    : 'Paid Late (0 pts)',
                                style: TextStyle(
                                  fontSize: 11.0,
                                  fontWeight: FontWeight.w700,
                                  color: isOnTime
                                      ? (isDark
                                          ? const Color(0xFF4ADE80)
                                          : const Color(0xFF166534))
                                      : warmAccentColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum TenantOfferFilterOption { all, groceries, restaurants, lifestyle, homeCare }

class TenantOffersTab extends StatefulWidget {
  final VoidCallback onPointsUpdated;

  const TenantOffersTab({
    super.key,
    required this.onPointsUpdated,
  });

  @override
  State<TenantOffersTab> createState() => _TenantOffersTabState();
}

class _TenantOffersTabState extends State<TenantOffersTab> {
  TenantOfferFilterOption _selectedCategory = TenantOfferFilterOption.all;

  List<TenantRewardOffer> get _filteredOffers {
    return kDummyTenantOffers.where((offer) {
      switch (_selectedCategory) {
        case TenantOfferFilterOption.all:
          return true;
        case TenantOfferFilterOption.groceries:
          return offer.category == TenantOfferCategory.groceries;
        case TenantOfferFilterOption.restaurants:
          return offer.category == TenantOfferCategory.restaurants;
        case TenantOfferFilterOption.lifestyle:
          return offer.category == TenantOfferCategory.lifestyle;
        case TenantOfferFilterOption.homeCare:
          return offer.category == TenantOfferCategory.homeCare;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    const List<({TenantOfferFilterOption option, String label})> categories = [
      (option: TenantOfferFilterOption.all, label: 'All'),
      (option: TenantOfferFilterOption.groceries, label: 'Groceries'),
      (option: TenantOfferFilterOption.restaurants, label: 'Restaurants'),
      (option: TenantOfferFilterOption.lifestyle, label: 'Lifestyle'),
      (option: TenantOfferFilterOption.homeCare, label: 'Home Care'),
    ];

    final visibleOffers = _filteredOffers;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Resident Rewards',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // POINTS BALANCE BANNER
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(
                      color: kAmberGold.withValues(alpha: 0.75),
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48.0,
                        height: 48.0,
                        decoration: BoxDecoration(
                          color: kAmberGold,
                          borderRadius: BorderRadius.circular(14.0),
                        ),
                        child: const Icon(
                          CupertinoIcons.star_fill,
                          size: 24.0,
                          color: kObsidian,
                        ),
                      ),
                      const SizedBox(width: 14.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Available Points Balance',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: secondaryText,
                              ),
                            ),
                            const SizedBox(height: 2.0),
                            Text(
                              '${TenantAccountState.rewardPoints} pts',
                              style: TextStyle(
                                fontSize: 26.0,
                                fontWeight: FontWeight.w900,
                                color: headingColor,
                              ),
                            ),
                            const SizedBox(height: 2.0),
                            Text(
                              'Earned from paying rent on time (+150 pts/mo)',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18.0),

                // CATEGORY FILTER CHIPS
                SizedBox(
                  height: 36.0,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8.0),
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      final isSelected = _selectedCategory == item.option;
                      return CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 6.0,
                        ),
                        minimumSize: Size.zero,
                        color: isSelected ? warmAccentColor : cardSurfaceColor,
                        borderRadius: BorderRadius.circular(10.0),
                        onPressed: () {
                          setState(() => _selectedCategory = item.option);
                        },
                        child: Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? (isDark ? kObsidian : kCream)
                                : headingColor,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16.0),

                // FILTERABLE OFFERS GRID
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleOffers.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.0,
                    mainAxisSpacing: 12.0,
                    childAspectRatio: 0.92,
                  ),
                  itemBuilder: (context, index) {
                    final offer = visibleOffers[index];
                    return _TenantRewardOfferCard(
                      offer: offer,
                      onPressed: () {
                        _showTenantOfferDetailsDialog(
                          context,
                          offer,
                          () {
                            setState(() {});
                            widget.onPointsUpdated();
                          },
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TenantRewardOfferCard extends StatelessWidget {
  final TenantRewardOffer offer;
  final VoidCallback onPressed;
  final bool compact;

  const _TenantRewardOfferCard({
    required this.offer,
    required this.onPressed,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);

    final bool canAfford =
        TenantAccountState.rewardPoints >= offer.pointsRequired;

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 10.0 : 12.0,
          vertical: compact ? 12.0 : 14.0,
        ),
        decoration: BoxDecoration(
          color: isDark ? kObsidianSurface : CupertinoColors.white,
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(
            color: canAfford ? borderColor : borderColor.withValues(alpha: 0.5),
            width: 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(offer.icon, size: 18.0, color: headingColor),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                    vertical: 2.5,
                  ),
                  decoration: BoxDecoration(
                    color: canAfford
                        ? kAmberGold
                        : (isDark
                            ? const Color(0x26ECE7CD)
                            : const Color(0x1402111B)),
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  child: Text(
                    '${offer.pointsRequired} pts',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      color: canAfford ? kObsidian : secondaryText,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 9.0),
            Text(
              offer.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: compact ? 12.5 : 13.5,
                fontWeight: FontWeight.w700,
                color: headingColor,
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              offer.discountBadge,
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w800,
                color: warmAccentColor,
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              compact ? offer.merchantName : offer.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.0,
                height: 1.25,
                color: secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TenantProfileTab extends StatefulWidget {
  final String tenantName;
  final ValueChanged<String> onNameUpdated;
  final VoidCallback onOpenUnitTab;
  final VoidCallback onOpenPaymentsTab;
  final VoidCallback onOpenOffersTab;

  const TenantProfileTab({
    super.key,
    required this.tenantName,
    required this.onNameUpdated,
    required this.onOpenUnitTab,
    required this.onOpenPaymentsTab,
    required this.onOpenOffersTab,
  });

  @override
  State<TenantProfileTab> createState() => _TenantProfileTabState();
}

class _TenantProfileTabState extends State<TenantProfileTab> {
  bool _rentDueReminders = true;
  bool _rewardDropAlerts = true;

  String get _displayUsername {
    final saved = UserSession.registeredUsername;
    if (saved != null && saved.isNotEmpty) {
      return saved.startsWith('@') ? saved : '@$saved';
    }
    final sanitized =
        widget.tenantName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return '@${sanitized.isEmpty ? "resident" : sanitized}';
  }

  String get _displayPhone {
    final saved = UserSession.registeredPhone;
    if (saved != null && saved.isNotEmpty) {
      return saved;
    }
    return '+973 3319 7402';
  }

  void _showEditProfileDialog() {
    final nameController = TextEditingController(text: widget.tenantName);
    final usernameController = TextEditingController(
      text: _displayUsername.replaceFirst('@', ''),
    );
    final phoneController = TextEditingController(text: _displayPhone);
    String? errorText;

    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return CupertinoAlertDialog(
              title: const Text('Edit Resident Profile'),
              content: Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CupertinoTextField(
                      controller: nameController,
                      placeholder: 'Full name',
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 8.0),
                    CupertinoTextField(
                      controller: usernameController,
                      placeholder: 'Username',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text('@'),
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    CupertinoTextField(
                      controller: phoneController,
                      placeholder: 'Phone number (+973...)',
                      keyboardType: TextInputType.phone,
                    ),
                    if (errorText != null) ...[
                      const SizedBox(height: 6.0),
                      Text(
                        errorText!,
                        style: const TextStyle(
                          color: CupertinoColors.systemRed,
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: () {
                    final newName = nameController.text.trim();
                    final newUsername = usernameController.text.trim();
                    final newPhone = phoneController.text.trim();
                    if (newName.isEmpty ||
                        newUsername.isEmpty ||
                        newPhone.isEmpty) {
                      setDialogState(() {
                        errorText = 'All profile fields are required.';
                      });
                      return;
                    }
                    UserSession.registeredFullName = newName;
                    UserSession.registeredUsername = newUsername;
                    UserSession.registeredPhone = newPhone;
                    widget.onNameUpdated(newName);
                    setState(() {});
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _confirmSignOut() {
    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return CupertinoAlertDialog(
          title: const Text('Sign Out'),
          content: const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text('Are you sure you want to sign out of DaarPal?'),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushAndRemoveUntil(
                  context,
                  CupertinoPageRoute(
                    builder: (_) => const OnboardingScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    const lease = TenantAccountState.lease;
    final String initials = widget.tenantName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Resident Profile',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: _showEditProfileDialog,
          child: Text(
            'Edit',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w700,
              color: warmAccentColor,
            ),
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PROFILE HEADER CARD
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 62.0,
                            height: 62.0,
                            decoration: BoxDecoration(
                              color: kBurgundy,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: warmAccentColor,
                                width: 2.0,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              initials.isEmpty ? 'TN' : initials,
                              style: const TextStyle(
                                fontSize: 22.0,
                                fontWeight: FontWeight.w800,
                                color: kCream,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.tenantName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  _displayUsername,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: secondaryText,
                                  ),
                                ),
                                const SizedBox(height: 6.0),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.5,
                                    vertical: 3.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF14532D)
                                        : const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        CupertinoIcons.checkmark_seal_fill,
                                        size: 12.0,
                                        color: isDark
                                            ? const Color(0xFFBBF7D0)
                                            : const Color(0xFF166534),
                                      ),
                                      const SizedBox(width: 4.0),
                                      Text(
                                        'Verified On-Time Tenant',
                                        style: TextStyle(
                                          fontSize: 11.0,
                                          fontWeight: FontWeight.w700,
                                          color: isDark
                                              ? const Color(0xFFBBF7D0)
                                              : const Color(0xFF166534),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10.0,
                          vertical: 12.0,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0x14ECE7CD)
                              : const Color(0x0D02111B),
                          borderRadius: BorderRadius.circular(13.0),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onOpenOffersTab,
                                child: Column(
                                  children: [
                                    Text(
                                      '${TenantAccountState.rewardPoints}',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      'Points',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 28.0,
                              width: 1.0,
                              color: borderColor,
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onOpenUnitTab,
                                child: Column(
                                  children: [
                                    Text(
                                      '${lease.monthsRemaining} mos',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      'Lease Left',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 28.0,
                              width: 1.0,
                              color: borderColor,
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onOpenPaymentsTab,
                                child: Column(
                                  children: [
                                    Text(
                                      '${TenantAccountState.onTimeStreakMonths}x',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      'On-Time Streak',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),

                // RESIDENT DETAILS
                Text(
                  'Resident & Lease Identity',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      _ProfileInfoRow(
                        icon: CupertinoIcons.phone_fill,
                        label: 'Mobile Number',
                        value: _displayPhone,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.house_fill,
                        label: 'Active Residence',
                        value: '${lease.buildingName} • ${lease.unitName} (${lease.area})',
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.doc_checkmark_fill,
                        label: 'Tenant Registry ID',
                        value: UserSession.tenantRegistrationNumber,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.creditcard_fill,
                        label: 'Default Payment Method',
                        value: UserSession.payoutMethod,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),

                // PREFERENCES
                Text(
                  'Notifications & Alerts',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 8.0,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              CupertinoIcons.bell_fill,
                              size: 18.0,
                              color: warmAccentColor,
                            ),
                            const SizedBox(width: 12.0),
                            Expanded(
                              child: Text(
                                'Due Date Reminders (Protect Streak)',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                            ),
                            CupertinoSwitch(
                              value: _rentDueReminders,
                              activeTrackColor: warmAccentColor,
                              onChanged: (bool val) {
                                setState(() => _rentDueReminders = val);
                              },
                            ),
                          ],
                        ),
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 8.0,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              CupertinoIcons.gift_fill,
                              size: 18.0,
                              color: warmAccentColor,
                            ),
                            const SizedBox(width: 12.0),
                            Expanded(
                              child: Text(
                                'New Local Partner Offers',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                            ),
                            CupertinoSwitch(
                              value: _rewardDropAlerts,
                              activeTrackColor: warmAccentColor,
                              onChanged: (bool val) {
                                setState(() => _rewardDropAlerts = val);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: isDark
                        ? const Color(0xFF7F1D1D)
                        : const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(kControlRadius),
                    onPressed: _confirmSignOut,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.square_arrow_left,
                          size: 18.0,
                          color: isDark
                              ? const Color(0xFFFECACA)
                              : const Color(0xFF991B1B),
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Sign Out',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? const Color(0xFFFECACA)
                                : const Color(0xFF991B1B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// MERCHANT MODELS, SAMPLE DATA, DASHBOARD & TABS
// ============================================================================

enum MerchantOfferStatus { active, paused }

enum MerchantRedemptionStatus { redeemed, pendingVerification }

class MerchantPartnerOffer {
  final String id;
  final String title;
  final String subtitle;
  final String discountBadge;
  final int pointsCost;
  final int claimsCount;
  final double revenueGeneratedBhd;
  final MerchantOfferStatus status;
  final IconData icon;

  const MerchantPartnerOffer({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.discountBadge,
    required this.pointsCost,
    required this.claimsCount,
    required this.revenueGeneratedBhd,
    required this.status,
    required this.icon,
  });

  MerchantPartnerOffer copyWith({
    String? title,
    String? subtitle,
    String? discountBadge,
    int? pointsCost,
    int? claimsCount,
    double? revenueGeneratedBhd,
    MerchantOfferStatus? status,
    IconData? icon,
  }) {
    return MerchantPartnerOffer(
      id: id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      discountBadge: discountBadge ?? this.discountBadge,
      pointsCost: pointsCost ?? this.pointsCost,
      claimsCount: claimsCount ?? this.claimsCount,
      revenueGeneratedBhd: revenueGeneratedBhd ?? this.revenueGeneratedBhd,
      status: status ?? this.status,
      icon: icon ?? this.icon,
    );
  }
}

class MerchantVoucherRedemption {
  final String code;
  final String residentName;
  final String unitLabel;
  final String offerTitle;
  final String timeLabel;
  final double orderValueBhd;
  final MerchantRedemptionStatus status;

  const MerchantVoucherRedemption({
    required this.code,
    required this.residentName,
    required this.unitLabel,
    required this.offerTitle,
    required this.timeLabel,
    required this.orderValueBhd,
    required this.status,
  });

  MerchantVoucherRedemption copyWith({
    MerchantRedemptionStatus? status,
  }) {
    return MerchantVoucherRedemption(
      code: code,
      residentName: residentName,
      unitLabel: unitLabel,
      offerTitle: offerTitle,
      timeLabel: timeLabel,
      orderValueBhd: orderValueBhd,
      status: status ?? this.status,
    );
  }
}

class MerchantBusinessProfile {
  final String businessName;
  final String categoryLabel;
  final String crNumber;
  final String branchArea;
  final String contactPhone;
  final String contactEmail;
  final String operatingHours;
  final double rating;
  final int totalReviews;

  const MerchantBusinessProfile({
    required this.businessName,
    required this.categoryLabel,
    required this.crNumber,
    required this.branchArea,
    required this.contactPhone,
    required this.contactEmail,
    required this.operatingHours,
    required this.rating,
    required this.totalReviews,
  });
}

class MerchantAccountState {
  static const MerchantBusinessProfile profile = MerchantBusinessProfile(
    businessName: 'Gulf Breeze HVAC W.L.L.',
    categoryLabel: 'Home & Property Services • Certified HVAC',
    crNumber: 'CR-148920-01',
    branchArea: 'Seef, Manama & Northern Governorate, Bahrain',
    contactPhone: '+973 1742 8890',
    contactEmail: 'dispatch@gulfbreezebh.com',
    operatingHours: 'Sat – Thu • 08:00 AM – 08:00 PM',
    rating: 4.9,
    totalReviews: 318,
  );

  static final List<MerchantPartnerOffer> offers = [
    const MerchantPartnerOffer(
      id: 'MCH-OFF-01',
      title: 'Split & Central AC Tune-Up',
      subtitle: '25% off refrigerant check, filter clean & coil flush',
      discountBadge: '25% OFF',
      pointsCost: 200,
      claimsCount: 34,
      revenueGeneratedBhd: 612.0,
      status: MerchantOfferStatus.active,
      icon: CupertinoIcons.snow,
    ),
    const MerchantPartnerOffer(
      id: 'MCH-OFF-02',
      title: 'Deep Coil & Duct Wash',
      subtitle: '30% off high-pressure indoor & outdoor unit wash',
      discountBadge: '30% OFF',
      pointsCost: 300,
      claimsCount: 19,
      revenueGeneratedBhd: 418.0,
      status: MerchantOfferStatus.active,
      icon: CupertinoIcons.sparkles,
    ),
    const MerchantPartnerOffer(
      id: 'MCH-OFF-03',
      title: 'Priority Landlord Callout Credit',
      subtitle: '15.000 BHD off multi-unit seasonal inspection',
      discountBadge: '15 BHD OFF',
      pointsCost: 250,
      claimsCount: 11,
      revenueGeneratedBhd: 295.0,
      status: MerchantOfferStatus.paused,
      icon: CupertinoIcons.wrench_fill,
    ),
  ];

  static final List<MerchantVoucherRedemption> redemptions = [
    const MerchantVoucherRedemption(
      code: 'DP-HVAC-4829',
      residentName: 'Zainab Al-Arrayed',
      unitLabel: 'Saar Gate • Apt 301',
      offerTitle: 'Split & Central AC Tune-Up (25% OFF)',
      timeLabel: 'Today • 11:20 AM',
      orderValueBhd: 24.0,
      status: MerchantRedemptionStatus.pendingVerification,
    ),
    const MerchantVoucherRedemption(
      code: 'DP-HVAC-3914',
      residentName: 'Khalid Al-Mannai',
      unitLabel: 'Seef Tower • Apt 402',
      offerTitle: 'Deep Coil & Duct Wash (30% OFF)',
      timeLabel: 'Yesterday • 04:45 PM',
      orderValueBhd: 38.5,
      status: MerchantRedemptionStatus.redeemed,
    ),
    const MerchantVoucherRedemption(
      code: 'DP-HVAC-3102',
      residentName: 'Yusuf Al-Doseri',
      unitLabel: 'Amwaj Lagoon • Villa 12',
      offerTitle: 'Split & Central AC Tune-Up (25% OFF)',
      timeLabel: 'Nov 26, 2026',
      orderValueBhd: 64.0,
      status: MerchantRedemptionStatus.redeemed,
    ),
    const MerchantVoucherRedemption(
      code: 'DP-HVAC-2871',
      residentName: 'Mariam Salman',
      unitLabel: 'Riffa Views • Townhouse 4',
      offerTitle: 'Priority Landlord Callout Credit (15 BHD OFF)',
      timeLabel: 'Nov 22, 2026',
      orderValueBhd: 55.0,
      status: MerchantRedemptionStatus.redeemed,
    ),
  ];
}

// ============================================================================
// MERCHANT DASHBOARD PAGE
// ============================================================================

class MerchantDashboardPage extends StatefulWidget {
  final String merchantName;

  const MerchantDashboardPage({
    super.key,
    required this.merchantName,
  });

  @override
  State<MerchantDashboardPage> createState() => _MerchantDashboardPageState();
}

class _MerchantDashboardPageState extends State<MerchantDashboardPage> {
  int _currentIndex = 0;
  String? _merchantName;

  String get _resolvedMerchantName => _merchantName ?? widget.merchantName;

  static const List<_GlassNavItem> _merchantNavItems = [
    (
      label: 'Home',
      icon: CupertinoIcons.house,
      activeIcon: CupertinoIcons.house_fill,
    ),
    (
      label: 'Offers',
      icon: CupertinoIcons.tag,
      activeIcon: CupertinoIcons.tag_fill,
    ),
    (
      label: 'Vouchers',
      icon: CupertinoIcons.ticket,
      activeIcon: CupertinoIcons.ticket_fill,
    ),
    (
      label: 'Profile',
      icon: CupertinoIcons.person,
      activeIcon: CupertinoIcons.person_fill,
    ),
  ];

  void _openVerifyCodeSheet() {
    final codeController = TextEditingController();
    String? errorText;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDark =
                CupertinoTheme.brightnessOf(context) == Brightness.dark;
            final bgColor = kAppBackgroundColor.resolveFrom(context);
            final headingColor = kHeadingColor.resolveFrom(context);
            final secondaryText = kSecondaryTextColor.resolveFrom(context);
            final borderColor = kBorderColor.resolveFrom(context);
            final cardColor = isDark ? kObsidianSurface : CupertinoColors.white;

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 28.0),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24.0),
                  ),
                  border: Border(
                    top: BorderSide(color: borderColor, width: 1.0),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40.0,
                          height: 4.5,
                          decoration: BoxDecoration(
                            color: borderColor,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Verify Resident Voucher',
                            style: TextStyle(
                              fontSize: 19.0,
                              fontWeight: FontWeight.w800,
                              color: headingColor,
                            ),
                          ),
                          CupertinoButton(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            onPressed: () => Navigator.pop(sheetContext),
                            child: Icon(
                              CupertinoIcons.xmark_circle_fill,
                              size: 22.0,
                              color: secondaryText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        'Enter a voucher code (e.g. DP-HVAC-4829) or any new code from a DaarPal resident.',
                        style: TextStyle(fontSize: 12.5, color: secondaryText),
                      ),
                      const SizedBox(height: 14.0),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14.0),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(kControlRadius),
                          border: Border.all(color: borderColor, width: 1.0),
                        ),
                        child: CupertinoTextField.borderless(
                          controller: codeController,
                          placeholder: 'DP-HVAC-XXXX',
                          textCapitalization: TextCapitalization.characters,
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            color: headingColor,
                          ),
                          placeholderStyle: TextStyle(color: secondaryText),
                          padding: const EdgeInsets.symmetric(vertical: 13.0),
                        ),
                      ),
                      if (errorText != null) ...[
                        const SizedBox(height: 10.0),
                        _ErrorBanner(message: errorText!),
                      ],
                      const SizedBox(height: 18.0),
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoButton(
                          color: kPrimaryButtonColor.resolveFrom(context),
                          borderRadius: BorderRadius.circular(kControlRadius),
                          onPressed: () {
                            final normalized =
                                codeController.text.trim().toUpperCase();
                            if (normalized.length < 4) {
                              setSheetState(() {
                                errorText =
                                    'Please enter a valid voucher code.';
                              });
                              return;
                            }

                            final existingIdx =
                                MerchantAccountState.redemptions.indexWhere(
                              (r) => r.code.toUpperCase() == normalized,
                            );

                            late final MerchantVoucherRedemption verifiedEntry;
                            if (existingIdx != -1) {
                              verifiedEntry = MerchantAccountState
                                  .redemptions[existingIdx]
                                  .copyWith(
                                status: MerchantRedemptionStatus.redeemed,
                              );
                              MerchantAccountState.redemptions[existingIdx] =
                                  verifiedEntry;
                            } else {
                              verifiedEntry = MerchantVoucherRedemption(
                                code: normalized,
                                residentName: 'Verified DaarPal Resident',
                                unitLabel: 'Bahrain Registered Unit',
                                offerTitle:
                                    MerchantAccountState.offers.first.title,
                                timeLabel: 'Just now',
                                orderValueBhd: 25.0,
                                status: MerchantRedemptionStatus.redeemed,
                              );
                              MerchantAccountState.redemptions
                                  .insert(0, verifiedEntry);
                            }

                            HapticFeedback.heavyImpact();
                            setState(() {});
                            Navigator.pop(sheetContext);

                            showCupertinoDialog<void>(
                              context: context,
                              builder: (BuildContext confirmContext) {
                                return CupertinoAlertDialog(
                                  title: const Text('Voucher Redeemed'),
                                  content: Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      'Code ${verifiedEntry.code} for ${verifiedEntry.residentName} '
                                      '(${verifiedEntry.unitLabel}) is now marked as Redeemed.',
                                    ),
                                  ),
                                  actions: [
                                    CupertinoDialogAction(
                                      isDefaultAction: true,
                                      onPressed: () =>
                                          Navigator.pop(confirmContext),
                                      child: const Text('Done'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Text(
                            'Verify & Redeem Code',
                            style: TextStyle(
                              fontSize: 16.0,
                              fontWeight: FontWeight.w700,
                              color: kPrimaryButtonTextColor
                                  .resolveFrom(context),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openCreateOfferSheet() {
    final titleController = TextEditingController();
    final subtitleController = TextEditingController();
    final badgeController = TextEditingController(text: '20% OFF');
    int pointsCost = 200;
    String? errorText;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDark =
                CupertinoTheme.brightnessOf(context) == Brightness.dark;
            final bgColor = kAppBackgroundColor.resolveFrom(context);
            final headingColor = kHeadingColor.resolveFrom(context);
            final bodyColor = kBodyTextColor.resolveFrom(context);
            final secondaryText = kSecondaryTextColor.resolveFrom(context);
            final warmAccentColor = kWarmAccentColor.resolveFrom(context);
            final borderColor = kBorderColor.resolveFrom(context);
            final cardColor = isDark ? kObsidianSurface : CupertinoColors.white;

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 28.0),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24.0),
                  ),
                  border: Border(
                    top: BorderSide(color: borderColor, width: 1.0),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 40.0,
                            height: 4.5,
                            decoration: BoxDecoration(
                              color: borderColor,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Create Resident Offer',
                              style: TextStyle(
                                fontSize: 19.0,
                                fontWeight: FontWeight.w800,
                                color: headingColor,
                              ),
                            ),
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              onPressed: () => Navigator.pop(sheetContext),
                              child: Icon(
                                CupertinoIcons.xmark_circle_fill,
                                size: 22.0,
                                color: secondaryText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12.0),
                        _RoundedTextField(
                          controller: titleController,
                          icon: CupertinoIcons.tag_fill,
                          placeholder: 'Offer title (e.g. Seasonal Duct Check)',
                          textCapitalization: TextCapitalization.words,
                        ),
                        const SizedBox(height: 10.0),
                        _RoundedTextField(
                          controller: badgeController,
                          icon: CupertinoIcons.percent,
                          placeholder: 'Badge (e.g. 20% OFF or 10 BHD OFF)',
                        ),
                        const SizedBox(height: 10.0),
                        _RoundedTextField(
                          controller: subtitleController,
                          icon: CupertinoIcons.doc_text,
                          placeholder: 'Short description for tenants',
                          textCapitalization: TextCapitalization.sentences,
                        ),
                        const SizedBox(height: 14.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Points Required to Redeem',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: headingColor,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 4.0,
                              ),
                              decoration: BoxDecoration(
                                color: kAmberGold,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Text(
                                '$pointsCost pts',
                                style: const TextStyle(
                                  fontSize: 13.0,
                                  fontWeight: FontWeight.w900,
                                  color: kObsidian,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8.0),
                        Row(
                          children: [150, 200, 250, 350].map((cost) {
                            final selected = pointsCost == cost;
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  right: cost != 350 ? 8.0 : 0.0,
                                ),
                                child: CupertinoButton(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  minimumSize: Size.zero,
                                  color: selected ? warmAccentColor : cardColor,
                                  borderRadius: BorderRadius.circular(10.0),
                                  onPressed: () {
                                    setSheetState(() => pointsCost = cost);
                                  },
                                  child: Text(
                                    '$cost',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: selected
                                          ? (isDark ? kObsidian : kCream)
                                          : bodyColor,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        if (errorText != null) ...[
                          const SizedBox(height: 10.0),
                          _ErrorBanner(message: errorText!),
                        ],
                        const SizedBox(height: 18.0),
                        SizedBox(
                          width: double.infinity,
                          child: CupertinoButton(
                            color: kPrimaryButtonColor.resolveFrom(context),
                            borderRadius: BorderRadius.circular(kControlRadius),
                            onPressed: () {
                              final title = titleController.text.trim();
                              final badge = badgeController.text.trim();
                              final subtitle = subtitleController.text.trim();
                              if (title.isEmpty || badge.isEmpty) {
                                setSheetState(() {
                                  errorText =
                                      'Please enter an offer title and badge.';
                                });
                                return;
                              }

                              MerchantAccountState.offers.insert(
                                0,
                                MerchantPartnerOffer(
                                  id: 'MCH-OFF-${100 + Random().nextInt(899)}',
                                  title: title,
                                  subtitle: subtitle.isEmpty
                                      ? 'Exclusive offer for verified DaarPal residents'
                                      : subtitle,
                                  discountBadge: badge,
                                  pointsCost: pointsCost,
                                  claimsCount: 0,
                                  revenueGeneratedBhd: 0.0,
                                  status: MerchantOfferStatus.active,
                                  icon: CupertinoIcons.tag_fill,
                                ),
                              );

                              HapticFeedback.mediumImpact();
                              setState(() {});
                              Navigator.pop(sheetContext);
                            },
                            child: Text(
                              'Publish Offer',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                                color: kPrimaryButtonTextColor
                                    .resolveFrom(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = kAppBackgroundColor.resolveFrom(context);
    final List<Widget> pages = [
      MerchantHomeTab(
        merchantName: _resolvedMerchantName,
        onVerifyCodePressed: _openVerifyCodeSheet,
        onCreateOfferPressed: _openCreateOfferSheet,
        onOpenOffersTab: () => setState(() => _currentIndex = 1),
        onOpenVouchersTab: () => setState(() => _currentIndex = 2),
        onStateChanged: () => setState(() {}),
      ),
      MerchantOffersTab(
        onCreateOfferPressed: _openCreateOfferSheet,
        onStateChanged: () => setState(() {}),
      ),
      MerchantVouchersTab(
        onVerifyCodePressed: _openVerifyCodeSheet,
        onStateChanged: () => setState(() {}),
      ),
      MerchantProfileTab(
        merchantName: _resolvedMerchantName,
        onNameUpdated: (String updatedName) {
          setState(() => _merchantName = updatedName);
        },
        onOpenOffersTab: () => setState(() => _currentIndex = 1),
        onOpenVouchersTab: () => setState(() => _currentIndex = 2),
      ),
    ];

    return ColoredBox(
      color: bgColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          IndexedStack(
            index: _currentIndex,
            children: pages,
          ),
          Positioned(
            left: 12.0,
            right: 12.0,
            bottom: 0.0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: _IosGlassTabBar(
                  currentIndex: _currentIndex,
                  items: _merchantNavItems,
                  onTap: (int index) {
                    HapticFeedback.selectionClick();
                    setState(() => _currentIndex = index);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// MERCHANT HOME TAB
// ============================================================================

class MerchantHomeTab extends StatelessWidget {
  final String merchantName;
  final VoidCallback onVerifyCodePressed;
  final VoidCallback onCreateOfferPressed;
  final VoidCallback onOpenOffersTab;
  final VoidCallback onOpenVouchersTab;
  final VoidCallback onStateChanged;

  const MerchantHomeTab({
    super.key,
    required this.merchantName,
    required this.onVerifyCodePressed,
    required this.onCreateOfferPressed,
    required this.onOpenOffersTab,
    required this.onOpenVouchersTab,
    required this.onStateChanged,
  });

  void _showNotificationsSheet(BuildContext context) {
    final pendingCount = MerchantAccountState.redemptions
        .where((r) => r.status == MerchantRedemptionStatus.pendingVerification)
        .length;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Merchant Notifications'),
          message: Text(
            '• $pendingCount resident voucher code(s) awaiting verification.\n'
            '• Your active offers are visible to on-time DaarPal tenants.',
          ),
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Close'),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final int activeOffersCount = MerchantAccountState.offers
        .where((o) => o.status == MerchantOfferStatus.active)
        .length;
    final int totalClaims = MerchantAccountState.offers
        .fold(0, (sum, o) => sum + o.claimsCount);
    final double totalPartnerSalesBhd = MerchantAccountState.offers
        .fold(0.0, (sum, o) => sum + o.revenueGeneratedBhd);
    final int pendingCount = MerchantAccountState.redemptions
        .where((r) => r.status == MerchantRedemptionStatus.pendingVerification)
        .length;

    final recentRedemptions = MerchantAccountState.redemptions.take(3).toList();

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        padding: const EdgeInsetsDirectional.only(start: 16.0, end: 12.0),
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/icons/logo.png',
                width: 32.0,
                height: 32.0,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 10.0),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DaarPal Partner',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    color: headingColor,
                  ),
                ),
                Text(
                  MerchantAccountState.profile.branchArea,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: () => _showNotificationsSheet(context),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                CupertinoIcons.bell_fill,
                size: 22.0,
                color: headingColor,
              ),
              if (pendingCount > 0)
                Positioned(
                  right: -1,
                  top: -1,
                  child: Container(
                    width: 8.5,
                    height: 8.5,
                    decoration: BoxDecoration(
                      color: warmAccentColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello $merchantName',
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.4,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Track resident voucher redemptions and attract local tenants.',
                  style: TextStyle(fontSize: 14.0, color: secondaryText),
                ),
                const SizedBox(height: 18.0),

                // PARTNER REVENUE & REDEMPTIONS CARD
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.graph_circle_fill,
                                size: 17.0,
                                color: warmAccentColor,
                              ),
                              const SizedBox(width: 6.0),
                              Text(
                                'Partner Offer Sales (Nov 2026)',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 4.0,
                            ),
                            decoration: BoxDecoration(
                              color: warmAccentColor.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(20.0),
                              border: Border.all(
                                color: warmAccentColor,
                                width: 0.8,
                              ),
                            ),
                            child: Text(
                              '$activeOffersCount active offers',
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w700,
                                color: headingColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            totalPartnerSalesBhd.toStringAsFixed(3),
                            style: TextStyle(
                              fontSize: 30.0,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: headingColor,
                            ),
                          ),
                          const SizedBox(width: 6.0),
                          Text(
                            'BHD',
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w700,
                              color: warmAccentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        children: [
                          _SummaryPill(
                            icon: CupertinoIcons.ticket_fill,
                            label: '$totalClaims Claims',
                          ),
                          const SizedBox(width: 8.0),
                          _SummaryPill(
                            icon: CupertinoIcons.clock_fill,
                            label: '$pendingCount Pending',
                            highlight: pendingCount > 0,
                          ),
                          const SizedBox(width: 8.0),
                          _SummaryPill(
                            icon: CupertinoIcons.star_fill,
                            label:
                                '${MerchantAccountState.profile.rating.toStringAsFixed(1)} ★',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16.0),

                // QUICK ACTIONS ROW
                Row(
                  children: [
                    Expanded(
                      child: CupertinoButton(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        color: kPrimaryButtonColor.resolveFrom(context),
                        borderRadius: BorderRadius.circular(kControlRadius),
                        onPressed: onVerifyCodePressed,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              CupertinoIcons.qrcode_viewfinder,
                              size: 17.0,
                              color: kPrimaryButtonTextColor
                                  .resolveFrom(context),
                            ),
                            const SizedBox(width: 6.0),
                            Text(
                              'Verify Code',
                              style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w700,
                                color: kPrimaryButtonTextColor
                                    .resolveFrom(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: CupertinoButton(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        color: kAmberGold,
                        borderRadius: BorderRadius.circular(kControlRadius),
                        onPressed: onCreateOfferPressed,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              CupertinoIcons.plus_circle_fill,
                              size: 17.0,
                              color: kObsidian,
                            ),
                            SizedBox(width: 6.0),
                            Text(
                              'New Offer',
                              style: TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w700,
                                color: kObsidian,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22.0),

                // RECENT RESIDENT VOUCHERS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Resident Vouchers',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: onOpenVouchersTab,
                      child: Text(
                        'View all',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w700,
                          color: warmAccentColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    itemCount: recentRedemptions.length,
                    separatorBuilder: (_, _) => Container(
                      height: 0.5,
                      margin: const EdgeInsets.symmetric(horizontal: 14.0),
                      color: borderColor,
                    ),
                    itemBuilder: (context, index) {
                      final item = recentRedemptions[index];
                      final isPending = item.status ==
                          MerchantRedemptionStatus.pendingVerification;

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 11.0,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 38.0,
                              height: 38.0,
                              decoration: BoxDecoration(
                                color: warmAccentColor.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(11.0),
                              ),
                              child: Icon(
                                CupertinoIcons.ticket_fill,
                                size: 18.0,
                                color: warmAccentColor,
                              ),
                            ),
                            const SizedBox(width: 11.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${item.code} • ${item.residentName}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w700,
                                      color: bodyColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    '${item.unitLabel} • ${item.timeLabel}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12.0,
                                      color: secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8.0),
                            if (isPending)
                              CupertinoButton(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9.0,
                                  vertical: 5.0,
                                ),
                                minimumSize: Size.zero,
                                color: kAmberGold,
                                borderRadius: BorderRadius.circular(8.0),
                                onPressed: () {
                                  final idx = MerchantAccountState.redemptions
                                      .indexWhere((r) => r.code == item.code);
                                  if (idx != -1) {
                                    MerchantAccountState.redemptions[idx] =
                                        MerchantAccountState.redemptions[idx]
                                            .copyWith(
                                      status: MerchantRedemptionStatus.redeemed,
                                    );
                                    HapticFeedback.mediumImpact();
                                    onStateChanged();
                                  }
                                },
                                child: const Text(
                                  'Redeem',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                    color: kObsidian,
                                  ),
                                ),
                              )
                            else
                              Text(
                                'Redeemed',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? const Color(0xFF4ADE80)
                                      : const Color(0xFF166534),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22.0),

                // MY ACTIVE OFFERS PREVIEW
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your Published Offers',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: onOpenOffersTab,
                      child: Text(
                        'Manage',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w700,
                          color: warmAccentColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                ...MerchantAccountState.offers.take(2).map((offer) {
                  final isActive = offer.status == MerchantOfferStatus.active;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: cardSurfaceColor,
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(color: borderColor, width: 1.0),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            offer.icon,
                            size: 20.0,
                            color: warmAccentColor,
                          ),
                          const SizedBox(width: 12.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  offer.title,
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: bodyColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  '${offer.discountBadge} • ${offer.pointsCost} pts • ${offer.claimsCount} claims',
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    color: secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.5,
                              vertical: 3.5,
                            ),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? (isDark
                                      ? const Color(0xFF14532D)
                                      : const Color(0xFFDCFCE7))
                                  : (isDark
                                      ? const Color(0x26ECE7CD)
                                      : const Color(0x1402111B)),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Text(
                              isActive ? 'Active' : 'Paused',
                              style: TextStyle(
                                fontSize: 11.0,
                                fontWeight: FontWeight.w700,
                                color: isActive
                                    ? (isDark
                                        ? const Color(0xFFBBF7D0)
                                        : const Color(0xFF166534))
                                    : secondaryText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// MERCHANT OFFERS TAB
// ============================================================================

class MerchantOffersTab extends StatelessWidget {
  final VoidCallback onCreateOfferPressed;
  final VoidCallback onStateChanged;

  const MerchantOffersTab({
    super.key,
    required this.onCreateOfferPressed,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Merchant Offers',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: onCreateOfferPressed,
          child: Icon(
            CupertinoIcons.plus_circle_fill,
            size: 22.0,
            color: warmAccentColor,
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Resident Deals',
                          style: TextStyle(
                            fontSize: 23.0,
                            fontWeight: FontWeight.bold,
                            color: headingColor,
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        Text(
                          '${MerchantAccountState.offers.length} campaigns configured',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: secondaryText,
                          ),
                        ),
                      ],
                    ),
                    CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 7.0,
                      ),
                      minimumSize: Size.zero,
                      color: kAmberGold,
                      borderRadius: BorderRadius.circular(10.0),
                      onPressed: onCreateOfferPressed,
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            CupertinoIcons.plus,
                            size: 13.0,
                            color: kObsidian,
                          ),
                          SizedBox(width: 4.0),
                          Text(
                            'Add Offer',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: kObsidian,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: MerchantAccountState.offers.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12.0),
                  itemBuilder: (context, index) {
                    final offer = MerchantAccountState.offers[index];
                    final isActive = offer.status == MerchantOfferStatus.active;

                    return Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: cardSurfaceColor,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(color: borderColor, width: 1.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 42.0,
                                height: 42.0,
                                decoration: BoxDecoration(
                                  color:
                                      warmAccentColor.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                child: Icon(
                                  offer.icon,
                                  size: 20.0,
                                  color: warmAccentColor,
                                ),
                              ),
                              const SizedBox(width: 12.0),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      offer.title,
                                      style: TextStyle(
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      offer.subtitle,
                                      style: TextStyle(
                                        fontSize: 12.0,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8.0),
                              CupertinoSwitch(
                                value: isActive,
                                activeTrackColor: warmAccentColor,
                                onChanged: (bool val) {
                                  MerchantAccountState.offers[index] =
                                      offer.copyWith(
                                    status: val
                                        ? MerchantOfferStatus.active
                                        : MerchantOfferStatus.paused,
                                  );
                                  HapticFeedback.selectionClick();
                                  onStateChanged();
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 12.0),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 10.0,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0x14ECE7CD)
                                  : const Color(0x0D02111B),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${offer.discountBadge} • ${offer.pointsCost} pts',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: warmAccentColor,
                                  ),
                                ),
                                Text(
                                  '${offer.claimsCount} claims • ${offer.revenueGeneratedBhd.toStringAsFixed(3)} BHD',
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w700,
                                    color: headingColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// MERCHANT VOUCHERS TAB
// ============================================================================

class MerchantVouchersTab extends StatelessWidget {
  final VoidCallback onVerifyCodePressed;
  final VoidCallback onStateChanged;

  const MerchantVouchersTab({
    super.key,
    required this.onVerifyCodePressed,
    required this.onStateChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Voucher Redemptions',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: onVerifyCodePressed,
          child: Text(
            'Verify',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w700,
              color: warmAccentColor,
            ),
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: kPrimaryButtonColor.resolveFrom(context),
                    borderRadius: BorderRadius.circular(kControlRadius),
                    onPressed: onVerifyCodePressed,
                    child: Text(
                      'Enter & Redeem Resident Code',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: kPrimaryButtonTextColor.resolveFrom(context),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18.0),
                Text(
                  'Voucher Log (${MerchantAccountState.redemptions.length})',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: MerchantAccountState.redemptions.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10.0),
                  itemBuilder: (context, index) {
                    final item = MerchantAccountState.redemptions[index];
                    final isPending = item.status ==
                        MerchantRedemptionStatus.pendingVerification;

                    return Container(
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: cardSurfaceColor,
                        borderRadius: BorderRadius.circular(15.0),
                        border: Border.all(color: borderColor, width: 1.0),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.code,
                                  style: TextStyle(
                                    fontSize: 15.0,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.6,
                                    color: headingColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  '${item.residentName} • ${item.unitLabel}',
                                  style: TextStyle(
                                    fontSize: 13.0,
                                    fontWeight: FontWeight.w600,
                                    color: bodyColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  '${item.offerTitle} • ${item.timeLabel}',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10.0),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${item.orderValueBhd.toStringAsFixed(3)} BHD',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: headingColor,
                                ),
                              ),
                              const SizedBox(height: 6.0),
                              if (isPending)
                                CupertinoButton(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10.0,
                                    vertical: 5.0,
                                  ),
                                  minimumSize: Size.zero,
                                  color: kAmberGold,
                                  borderRadius: BorderRadius.circular(8.0),
                                  onPressed: () {
                                    MerchantAccountState.redemptions[index] =
                                        item.copyWith(
                                      status: MerchantRedemptionStatus.redeemed,
                                    );
                                    HapticFeedback.mediumImpact();
                                    onStateChanged();
                                  },
                                  child: const Text(
                                    'Mark Redeemed',
                                    style: TextStyle(
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.w800,
                                      color: kObsidian,
                                    ),
                                  ),
                                )
                              else
                                Text(
                                  'Redeemed',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: isDark
                                        ? const Color(0xFF4ADE80)
                                        : const Color(0xFF166534),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// MERCHANT PROFILE TAB
// ============================================================================

class MerchantProfileTab extends StatefulWidget {
  final String merchantName;
  final ValueChanged<String> onNameUpdated;
  final VoidCallback onOpenOffersTab;
  final VoidCallback onOpenVouchersTab;

  const MerchantProfileTab({
    super.key,
    required this.merchantName,
    required this.onNameUpdated,
    required this.onOpenOffersTab,
    required this.onOpenVouchersTab,
  });

  @override
  State<MerchantProfileTab> createState() => _MerchantProfileTabState();
}

class _MerchantProfileTabState extends State<MerchantProfileTab> {
  bool _instantVoucherAlerts = true;

  String get _displayPhone {
    final saved = UserSession.registeredPhone;
    if (saved != null && saved.isNotEmpty) {
      return saved;
    }
    return MerchantAccountState.profile.contactPhone;
  }

  void _showEditMerchantDialog() {
    final nameController = TextEditingController(text: widget.merchantName);
    final phoneController = TextEditingController(text: _displayPhone);
    String? errorText;

    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return CupertinoAlertDialog(
              title: const Text('Edit Merchant Profile'),
              content: Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CupertinoTextField(
                      controller: nameController,
                      placeholder: 'Business / Merchant name',
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 8.0),
                    CupertinoTextField(
                      controller: phoneController,
                      placeholder: 'Dispatch phone (+973...)',
                      keyboardType: TextInputType.phone,
                    ),
                    if (errorText != null) ...[
                      const SizedBox(height: 6.0),
                      Text(
                        errorText!,
                        style: const TextStyle(
                          color: CupertinoColors.systemRed,
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: () {
                    final newName = nameController.text.trim();
                    final newPhone = phoneController.text.trim();
                    if (newName.isEmpty || newPhone.isEmpty) {
                      setDialogState(() {
                        errorText = 'Business name and phone are required.';
                      });
                      return;
                    }
                    UserSession.registeredFullName = newName;
                    UserSession.registeredPhone = newPhone;
                    widget.onNameUpdated(newName);
                    setState(() {});
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _confirmSignOut() {
    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return CupertinoAlertDialog(
          title: const Text('Sign Out'),
          content: const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text('Are you sure you want to sign out of DaarPal Partner?'),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushAndRemoveUntil(
                  context,
                  CupertinoPageRoute(
                    builder: (_) => const OnboardingScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    const profile = MerchantAccountState.profile;
    final totalClaims = MerchantAccountState.offers
        .fold(0, (sum, o) => sum + o.claimsCount);

    final initials = widget.merchantName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Merchant Profile',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: _showEditMerchantDialog,
          child: Text(
            'Edit',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w700,
              color: warmAccentColor,
            ),
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 62.0,
                            height: 62.0,
                            decoration: BoxDecoration(
                              color: kBurgundy,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: warmAccentColor,
                                width: 2.0,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              initials.isEmpty ? 'GB' : initials,
                              style: const TextStyle(
                                fontSize: 22.0,
                                fontWeight: FontWeight.w800,
                                color: kCream,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.merchantName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  profile.categoryLabel,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: secondaryText,
                                  ),
                                ),
                                const SizedBox(height: 6.0),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.5,
                                    vertical: 3.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF14532D)
                                        : const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  child: Text(
                                    'Verified DaarPal Merchant',
                                    style: TextStyle(
                                      fontSize: 11.0,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? const Color(0xFFBBF7D0)
                                          : const Color(0xFF166534),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10.0,
                          vertical: 12.0,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0x14ECE7CD)
                              : const Color(0x0D02111B),
                          borderRadius: BorderRadius.circular(13.0),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onOpenOffersTab,
                                child: Column(
                                  children: [
                                    Text(
                                      '${MerchantAccountState.offers.length}',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      'Offers',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 28.0,
                              width: 1.0,
                              color: borderColor,
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onOpenVouchersTab,
                                child: Column(
                                  children: [
                                    Text(
                                      '$totalClaims',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      'Claims',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 28.0,
                              width: 1.0,
                              color: borderColor,
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    '${profile.rating.toStringAsFixed(1)} ★',
                                    style: TextStyle(
                                      fontSize: 17.0,
                                      fontWeight: FontWeight.w800,
                                      color: headingColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    '${profile.totalReviews} Jobs',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),
                Text(
                  'Business & Settlement Details',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      _ProfileInfoRow(
                        icon: CupertinoIcons.doc_checkmark_fill,
                        label: 'Commercial Registration (CR)',
                        value: profile.crNumber,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.phone_fill,
                        label: 'Dispatch Phone',
                        value: _displayPhone,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.clock_fill,
                        label: 'Operating Hours',
                        value: profile.operatingHours,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.building_2_fill,
                        label: 'Settlement Account',
                        value: UserSession.payoutMethod,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14.0,
                    vertical: 8.0,
                  ),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.bell_fill,
                        size: 18.0,
                        color: warmAccentColor,
                      ),
                      const SizedBox(width: 12.0),
                      Expanded(
                        child: Text(
                          'Instant Voucher Claim Alerts',
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w600,
                            color: bodyColor,
                          ),
                        ),
                      ),
                      CupertinoSwitch(
                        value: _instantVoucherAlerts,
                        activeTrackColor: warmAccentColor,
                        onChanged: (bool val) {
                          setState(() => _instantVoucherAlerts = val);
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: isDark
                        ? const Color(0xFF7F1D1D)
                        : const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(kControlRadius),
                    onPressed: _confirmSignOut,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.square_arrow_left,
                          size: 18.0,
                          color: isDark
                              ? const Color(0xFFFECACA)
                              : const Color(0xFF991B1B),
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Sign Out',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? const Color(0xFFFECACA)
                                : const Color(0xFF991B1B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LandlordDashboardPage extends StatefulWidget {
  final String landlordName;

  const LandlordDashboardPage({
    super.key,
    required this.landlordName,
  });

  @override
  State<LandlordDashboardPage> createState() => _LandlordDashboardPageState();
}

class _LandlordDashboardPageState extends State<LandlordDashboardPage> {
  int _currentIndex = 0;
  String? _landlordName;

  String get _resolvedLandlordName => _landlordName ?? widget.landlordName;

  static const List<_GlassNavItem> _landlordNavItems = [
    (
      label: 'Home',
      icon: CupertinoIcons.house,
      activeIcon: CupertinoIcons.house_fill,
    ),
    (
      label: 'Units',
      icon: CupertinoIcons.building_2_fill,
      activeIcon: CupertinoIcons.building_2_fill,
    ),
    (
      label: 'Payments',
      icon: CupertinoIcons.creditcard,
      activeIcon: CupertinoIcons.creditcard_fill,
    ),
    (
      label: 'Offers',
      icon: CupertinoIcons.tag,
      activeIcon: CupertinoIcons.tag_fill,
    ),
    (
      label: 'Services',
      icon: CupertinoIcons.wrench,
      activeIcon: CupertinoIcons.wrench_fill,
    ),
    (
      label: 'Profile',
      icon: CupertinoIcons.person,
      activeIcon: CupertinoIcons.person_fill,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bgColor = kAppBackgroundColor.resolveFrom(context);
    final List<Widget> pages = [
      LandlordHomeTab(
        landlordName: _resolvedLandlordName,
        onOpenOffersTab: () => setState(() => _currentIndex = 3),
      ),
      LandlordUnitsTab(
        onOpenOffersTab: () => setState(() => _currentIndex = 3),
        onPortfolioUpdated: () => setState(() {}),
      ),
      const LandlordPaymentsTab(),
      const MaintenanceOffersTab(),
      LandlordServicesTab(
        onServiceBooked: () => setState(() {}),
      ),
      LandlordProfileTab(
        landlordName: _resolvedLandlordName,
        onNameUpdated: (String updatedName) {
          setState(() => _landlordName = updatedName);
        },
        onOpenUnitsTab: () => setState(() => _currentIndex = 1),
        onOpenPaymentsTab: () => setState(() => _currentIndex = 2),
      ),
    ];

    return ColoredBox(
      color: bgColor,
      child: Stack(
        fit: StackFit.expand,
        children: [
          IndexedStack(
            index: _currentIndex,
            children: pages,
          ),
          Positioned(
            left: 10.0,
            right: 10.0,
            bottom: 0.0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: _IosGlassTabBar(
                  currentIndex: _currentIndex,
                  items: _landlordNavItems,
                  onTap: (int index) {
                    HapticFeedback.selectionClick();
                    setState(() => _currentIndex = index);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum TenantFilterOption { all, overdue, paidOnTime, paidLate, due }

enum TenantSortOption { pastToFuture, futureToPast }

class LandlordHomeTab extends StatefulWidget {
  final String landlordName;
  final VoidCallback onOpenOffersTab;

  const LandlordHomeTab({
    super.key,
    required this.landlordName,
    required this.onOpenOffersTab,
  });

  @override
  State<LandlordHomeTab> createState() => _LandlordHomeTabState();
}

class _LandlordHomeTabState extends State<LandlordHomeTab> {
  TenantFilterOption _selectedFilter = TenantFilterOption.all;
  TenantSortOption _selectedSort = TenantSortOption.pastToFuture;

  List<TenantRentRecord> get _filteredAndSortedTenants {
    final filtered = kDummyTenants.where((tenant) {
      switch (_selectedFilter) {
        case TenantFilterOption.all:
          return true;
        case TenantFilterOption.overdue:
          return tenant.status == RentPaymentStatus.overdue;
        case TenantFilterOption.paidOnTime:
          return tenant.status == RentPaymentStatus.paidOnTime;
        case TenantFilterOption.paidLate:
          return tenant.status == RentPaymentStatus.paidLate;
        case TenantFilterOption.due:
          return tenant.status == RentPaymentStatus.due;
      }
    }).toList();

    filtered.sort((a, b) {
      return _selectedSort == TenantSortOption.pastToFuture
          ? a.dueDate.compareTo(b.dueDate)
          : b.dueDate.compareTo(a.dueDate);
    });

    return filtered;
  }

  String get _activeFilterLabel {
    switch (_selectedFilter) {
      case TenantFilterOption.all:
        return 'All';
      case TenantFilterOption.overdue:
        return 'Overdue';
      case TenantFilterOption.paidOnTime:
        return 'Paid on Time';
      case TenantFilterOption.paidLate:
        return 'Paid Late';
      case TenantFilterOption.due:
        return 'Due';
    }
  }

  String get _activeSortLabel {
    switch (_selectedSort) {
      case TenantSortOption.pastToFuture:
        return 'Past to Future';
      case TenantSortOption.futureToPast:
        return 'Future to Past';
    }
  }

  void _showNotificationsSheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Notifications'),
          message: const Text(
            '• Tariq Al-Mansoor (Apt 402) rent is overdue.\n'
            '• Mariam Salman paid 520.000 BHD on time.',
          ),
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Close'),
          ),
        );
      },
    );
  }

  void _showFilterSheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Filter Tenants'),
          message: Text('Current filter: $_activeFilterLabel'),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = TenantFilterOption.all);
                Navigator.pop(sheetContext);
              },
              child: const Text('All Tenants'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = TenantFilterOption.overdue);
                Navigator.pop(sheetContext);
              },
              child: const Text('Overdue'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = TenantFilterOption.paidOnTime);
                Navigator.pop(sheetContext);
              },
              child: const Text('Paid on Time'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = TenantFilterOption.paidLate);
                Navigator.pop(sheetContext);
              },
              child: const Text('Paid Late'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = TenantFilterOption.due);
                Navigator.pop(sheetContext);
              },
              child: const Text('Due'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  void _showSortSheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Sort Tenants'),
          message: Text('Current order: $_activeSortLabel'),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                setState(
                  () => _selectedSort = TenantSortOption.pastToFuture,
                );
                Navigator.pop(sheetContext);
              },
              child: const Text('Past Due to Future Due'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(
                  () => _selectedSort = TenantSortOption.futureToPast,
                );
                Navigator.pop(sheetContext);
              },
              child: const Text('Recent / Future to Past'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final int totalUnits = kDummyTenants.length;
    final int paidUnits = kDummyTenants.where((t) => t.isPaid).length;
    final double totalExpectedBhd =
        kDummyTenants.fold(0.0, (sum, t) => sum + t.rentBhd);
    final double totalCollectedBhd = kDummyTenants
        .where((t) => t.isPaid)
        .fold(0.0, (sum, t) => sum + t.rentBhd);
    final double collectionRatio = totalExpectedBhd > 0
        ? (totalCollectedBhd / totalExpectedBhd).clamp(0.0, 1.0)
        : 0.0;

    final visibleTenants = _filteredAndSortedTenants;
    final featuredOffers = kDummyMaintenanceOffers.take(3).toList();

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        padding: const EdgeInsetsDirectional.only(start: 16.0, end: 12.0),
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/icons/logo.png',
                width: 32.0,
                height: 32.0,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 10.0),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DaarPal',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    color: headingColor,
                  ),
                ),
                Text(
                  'Welcome back to your portfolio',
                  style: TextStyle(
                    fontSize: 12.0,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: _showNotificationsSheet,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(
                CupertinoIcons.bell_fill,
                size: 22.0,
                color: headingColor,
              ),
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 8.5,
                  height: 8.5,
                  decoration: BoxDecoration(
                    color: warmAccentColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello ${widget.landlordName}',
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.4,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Here is how your properties are performing this month.',
                  style: TextStyle(fontSize: 14.0, color: secondaryText),
                ),
                const SizedBox(height: 18.0),
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                CupertinoIcons.calendar,
                                size: 16.0,
                                color: warmAccentColor,
                              ),
                              const SizedBox(width: 6.0),
                              Text(
                                'November 2026 Rent',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 4.0,
                            ),
                            decoration: BoxDecoration(
                              color: warmAccentColor.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(20.0),
                              border: Border.all(
                                color: warmAccentColor,
                                width: 0.8,
                              ),
                            ),
                            child: Text(
                              '$paidUnits out of $totalUnits paid',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: headingColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Text(
                        'Total Amount Collected',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: secondaryText,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            totalCollectedBhd.toStringAsFixed(3),
                            style: TextStyle(
                              fontSize: 30.0,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: headingColor,
                            ),
                          ),
                          const SizedBox(width: 6.0),
                          Text(
                            'BHD',
                            style: TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w700,
                              color: warmAccentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return Container(
                            height: 10.0,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0x26ECE7CD)
                                  : const Color(0x1F02111B),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 350),
                                height: 10.0,
                                width: constraints.maxWidth * collectionRatio,
                                decoration: BoxDecoration(
                                  color: warmAccentColor,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 8.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Collected: ${totalCollectedBhd.toStringAsFixed(3)} BHD of ${totalExpectedBhd.toStringAsFixed(3)} BHD',
                            style: TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.w500,
                              color: secondaryText,
                            ),
                          ),
                          Text(
                            '${(collectionRatio * 100).round()}%',
                            style: TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.w700,
                              color: headingColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tenants & Rent Status',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 5.0,
                          ),
                          minimumSize: Size.zero,
                          color: cardSurfaceColor,
                          borderRadius: BorderRadius.circular(10.0),
                          onPressed: _showFilterSheet,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                CupertinoIcons.line_horizontal_3_decrease,
                                size: 14.0,
                                color: warmAccentColor,
                              ),
                              const SizedBox(width: 5.0),
                              Text(
                                _selectedFilter == TenantFilterOption.all
                                    ? 'Filter'
                                    : _activeFilterLabel,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: headingColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 5.0,
                          ),
                          minimumSize: Size.zero,
                          color: cardSurfaceColor,
                          borderRadius: BorderRadius.circular(10.0),
                          onPressed: _showSortSheet,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                CupertinoIcons.arrow_up_arrow_down,
                                size: 14.0,
                                color: warmAccentColor,
                              ),
                              const SizedBox(width: 5.0),
                              Text(
                                'Sort',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: headingColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                Container(
                  height: 255.0,
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: visibleTenants.isEmpty
                      ? Center(
                          child: Text(
                            'No tenants match "$_activeFilterLabel".',
                            style: TextStyle(
                              fontSize: 14.0,
                              color: secondaryText,
                            ),
                          ),
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(16.0),
                          child: CupertinoScrollbar(
                            child: ListView.separated(
                              padding: const EdgeInsets.symmetric(vertical: 6.0),
                              itemCount: visibleTenants.length,
                              separatorBuilder: (_, _) => Container(
                                height: 0.5,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 14.0,
                                ),
                                color: borderColor,
                              ),
                              itemBuilder: (_, index) =>
                                  _TenantRentRow(tenant: visibleTenants[index]),
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 22.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Maintenance Offers',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      onPressed: widget.onOpenOffersTab,
                      child: Text(
                        'View all',
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w700,
                          color: warmAccentColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                Row(
                  children: List.generate(featuredOffers.length, (i) {
                    final offer = featuredOffers[i];
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: i < featuredOffers.length - 1 ? 10.0 : 0.0,
                        ),
                        child: _MaintenanceOfferCard(
                          offer: offer,
                          onPressed: () =>
                              _showOfferDetailsDialog(context, offer),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum UnitFilterOption { all, needsAttention, allClear }

class LandlordUnitsTab extends StatefulWidget {
  final VoidCallback onOpenOffersTab;
  final VoidCallback? onPortfolioUpdated;

  const LandlordUnitsTab({
    super.key,
    required this.onOpenOffersTab,
    this.onPortfolioUpdated,
  });

  @override
  State<LandlordUnitsTab> createState() => _LandlordUnitsTabState();
}

class _LandlordUnitsTabState extends State<LandlordUnitsTab> {
  UnitFilterOption _selectedFilter = UnitFilterOption.all;

  List<OwnedUnit> get _filteredUnits {
    return kDummyOwnedUnits.where((unit) {
      switch (_selectedFilter) {
        case UnitFilterOption.all:
          return true;
        case UnitFilterOption.needsAttention:
          return unit.needsAttention;
        case UnitFilterOption.allClear:
          return !unit.needsAttention;
      }
    }).toList();
  }

  String get _activeFilterLabel {
    switch (_selectedFilter) {
      case UnitFilterOption.all:
        return 'All';
      case UnitFilterOption.needsAttention:
        return 'Needs Attention';
      case UnitFilterOption.allClear:
        return 'All Clear';
    }
  }

  TenantRentRecord? _findOverdueTenantForUnit(OwnedUnit unit) {
    final label = '${unit.location} • ${unit.unitName}';
    for (final tenant in kDummyTenants) {
      if (tenant.unitLabel == label &&
          tenant.status == RentPaymentStatus.overdue) {
        return tenant;
      }
    }
    return null;
  }

  void _showFilterSheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Filter Units'),
          message: Text('Current filter: $_activeFilterLabel'),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = UnitFilterOption.all);
                Navigator.pop(sheetContext);
              },
              child: const Text('All Units'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(
                  () => _selectedFilter = UnitFilterOption.needsAttention,
                );
                Navigator.pop(sheetContext);
              },
              child: const Text('Needs Maintenance / Action'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = UnitFilterOption.allClear);
                Navigator.pop(sheetContext);
              },
              child: const Text('All Clear'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  void _updateUnitMonthlyRent(OwnedUnit targetUnit, double newRentBhd) {
    final unitIndex = kDummyOwnedUnits.indexWhere(
      (u) =>
          u.unitName == targetUnit.unitName &&
          u.location == targetUnit.location,
    );
    if (unitIndex != -1) {
      kDummyOwnedUnits[unitIndex] =
          kDummyOwnedUnits[unitIndex].copyWith(monthlyRentBhd: newRentBhd);
    }

    final expectedLabel = '${targetUnit.location} • ${targetUnit.unitName}';
    final tenantIndex = kDummyTenants.indexWhere(
      (t) => t.unitLabel == expectedLabel,
    );
    if (tenantIndex != -1) {
      kDummyTenants[tenantIndex] =
          kDummyTenants[tenantIndex].copyWith(rentBhd: newRentBhd);
    }

    setState(() {});
    widget.onPortfolioUpdated?.call();
  }

  void _showAdjustRentDialog(OwnedUnit unit) {
    final rentController = TextEditingController(
      text: unit.monthlyRentBhd.toStringAsFixed(3),
    );
    String? validationError;

    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return CupertinoAlertDialog(
              title: Text(
                'Adjust Monthly Rent\n${unit.location} • ${unit.unitName}',
              ),
              content: Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Current rate: ${unit.monthlyRentBhd.toStringAsFixed(3)} BHD / mo',
                      style: const TextStyle(fontSize: 13.0),
                    ),
                    const SizedBox(height: 10.0),
                    CupertinoTextField(
                      controller: rentController,
                      placeholder: 'New monthly rent (BHD)',
                      suffix: const Padding(
                        padding: EdgeInsets.only(right: 10.0),
                        child: Text(
                          'BHD',
                          style: TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,3}'),
                        ),
                      ],
                      autofocus: true,
                    ),
                    if (validationError != null) ...[
                      const SizedBox(height: 6.0),
                      Text(
                        validationError!,
                        style: const TextStyle(
                          color: CupertinoColors.systemRed,
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: () {
                    final parsed = double.tryParse(rentController.text.trim());
                    if (parsed == null || parsed <= 0) {
                      setDialogState(() {
                        validationError = 'Enter a valid amount above 0 BHD.';
                      });
                      return;
                    }
                    _updateUnitMonthlyRent(unit, parsed);
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save Rate'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showUnitDetailsDialog(OwnedUnit unit) {
    final overdueTenant = _findOverdueTenantForUnit(unit);

    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return CupertinoAlertDialog(
          title: Text('${unit.location} • ${unit.unitName}'),
          content: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              'Type: ${unit.propertyType}\n'
              'Tenants: ${unit.tenantCount} of ${unit.maxCapacity}\n'
              'Monthly Rate: ${unit.monthlyRentBhd.toStringAsFixed(3)} BHD\n'
              'Total Rent Taken: ${unit.totalRentCollectedBhd.toStringAsFixed(3)} BHD\n'
              'Status: ${unit.activeNeed ?? "No pending needs"}',
            ),
          ),
          actions: [
            if (overdueTenant != null)
              CupertinoDialogAction(
                isDestructiveAction: true,
                onPressed: () {
                  Navigator.pop(dialogContext);
                  _showPingTenantDialog(context, overdueTenant);
                },
                child: Text('Ping ${overdueTenant.tenantName}'),
              ),
            CupertinoDialogAction(
              onPressed: () {
                Navigator.pop(dialogContext);
                _showAdjustRentDialog(unit);
              },
              child: const Text('Adjust Rent'),
            ),
            if (unit.needsMaintenance)
              CupertinoDialogAction(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  widget.onOpenOffersTab();
                },
                child: const Text('View Repair Offers'),
              ),
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final int totalUnits = kDummyOwnedUnits.length;
    final int totalTenants = kDummyOwnedUnits.fold(
      0,
      (sum, unit) => sum + unit.tenantCount,
    );
    final int attentionCount =
        kDummyOwnedUnits.where((u) => u.needsAttention).length;
    final double cumulativeRentTaken = kDummyOwnedUnits.fold(
      0.0,
      (sum, unit) => sum + unit.totalRentCollectedBhd,
    );

    final visibleUnits = _filteredUnits;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Owned Units',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cumulative Rent Taken',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: secondaryText,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            cumulativeRentTaken.toStringAsFixed(3),
                            style: TextStyle(
                              fontSize: 28.0,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: headingColor,
                            ),
                          ),
                          const SizedBox(width: 6.0),
                          Text(
                            'BHD',
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w700,
                              color: warmAccentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        children: [
                          _SummaryPill(
                            icon: CupertinoIcons.building_2_fill,
                            label: '$totalUnits Units',
                          ),
                          const SizedBox(width: 8.0),
                          _SummaryPill(
                            icon: CupertinoIcons.person_2_fill,
                            label: '$totalTenants Tenants',
                          ),
                          const SizedBox(width: 8.0),
                          _SummaryPill(
                            icon: CupertinoIcons.exclamationmark_triangle_fill,
                            label: '$attentionCount Need Action',
                            highlight: attentionCount > 0,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your Properties (${visibleUnits.length})',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 6.0,
                      ),
                      minimumSize: Size.zero,
                      color: cardSurfaceColor,
                      borderRadius: BorderRadius.circular(10.0),
                      onPressed: _showFilterSheet,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            CupertinoIcons.line_horizontal_3_decrease,
                            size: 14.0,
                            color: warmAccentColor,
                          ),
                          const SizedBox(width: 5.0),
                          Text(
                            _selectedFilter == UnitFilterOption.all
                                ? 'Filter'
                                : _activeFilterLabel,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: headingColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12.0),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleUnits.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12.0),
                  itemBuilder: (context, index) {
                    final unit = visibleUnits[index];
                    final overdueTenant = _findOverdueTenantForUnit(unit);
                    return _OwnedUnitCard(
                      unit: unit,
                      onTap: () => _showUnitDetailsDialog(unit),
                      onAdjustRent: () => _showAdjustRentDialog(unit),
                      onPingTenant: overdueTenant != null
                          ? () => _showPingTenantDialog(context, overdueTenant)
                          : null,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool highlight;

  const _SummaryPill({
    required this.icon,
    required this.label,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 7.0),
        decoration: BoxDecoration(
          color: highlight
              ? warmAccentColor.withValues(alpha: 0.2)
              : (isDark
                  ? const Color(0x1FECE7CD)
                  : const Color(0x127A323E)),
          borderRadius: BorderRadius.circular(10.0),
          border: highlight
              ? Border.all(color: warmAccentColor, width: 0.8)
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 13.0,
              color: highlight ? warmAccentColor : headingColor,
            ),
            const SizedBox(width: 4.0),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.0,
                  fontWeight: FontWeight.w700,
                  color: headingColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OwnedUnitCard extends StatelessWidget {
  final OwnedUnit unit;
  final VoidCallback onTap;
  final VoidCallback onAdjustRent;
  final VoidCallback? onPingTenant;

  const _OwnedUnitCard({
    required this.unit,
    required this.onTap,
    required this.onAdjustRent,
    this.onPingTenant,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final Color statusBg = unit.needsAttention
        ? (isDark ? const Color(0xFF7F1D1D) : const Color(0xFFFEE2E2))
        : (isDark ? const Color(0xFF14532D) : const Color(0xFFDCFCE7));
    final Color statusText = unit.needsAttention
        ? (isDark ? const Color(0xFFFECACA) : const Color(0xFF991B1B))
        : (isDark ? const Color(0xFFBBF7D0) : const Color(0xFF166534));
    final Color statusBorder = unit.needsAttention
        ? (isDark ? const Color(0xFFEF4444) : const Color(0xFFFCA5A5))
        : (isDark ? const Color(0xFF22C55E) : const Color(0xFF86EFAC));

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: cardSurfaceColor,
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: unit.needsAttention
                ? warmAccentColor.withValues(alpha: 0.6)
                : borderColor,
            width: 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    color: warmAccentColor.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(11.0),
                  ),
                  child: Icon(
                    CupertinoIcons.building_2_fill,
                    size: 20.0,
                    color: warmAccentColor,
                  ),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${unit.location} • ${unit.unitName}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: headingColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.5,
                              vertical: 4.0,
                            ),
                            decoration: BoxDecoration(
                              color: statusBg,
                              borderRadius: BorderRadius.circular(8.0),
                              border: Border.all(color: statusBorder, width: 0.8),
                            ),
                            child: Text(
                              unit.needsAttention ? 'Needs Action' : 'All Clear',
                              style: TextStyle(
                                fontSize: 11.0,
                                fontWeight: FontWeight.w700,
                                color: statusText,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${unit.propertyType} • ${unit.monthlyRentBhd.toStringAsFixed(0)} BHD / mo',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: secondaryText,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          CupertinoButton(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.5,
                              vertical: 3.5,
                            ),
                            minimumSize: Size.zero,
                            color: kAmberGold.withAlpha(70),
                            borderRadius: BorderRadius.circular(7.0),
                            onPressed: onAdjustRent,
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  CupertinoIcons.pencil,
                                  size: 11.5,
                                  color: kObsidian,
                                ),
                                SizedBox(width: 3.5),
                                Text(
                                  'Adjust',
                                  style: TextStyle(
                                    fontSize: 11.0,
                                    fontWeight: FontWeight.w700,
                                    color: kObsidian,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14.0),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 10.0,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0x14ECE7CD)
                    : const Color(0x0D02111B),
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Total Rent Taken',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: secondaryText,
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        Text(
                          '${unit.totalRentCollectedBhd.toStringAsFixed(3)} BHD',
                          style: TextStyle(
                            fontSize: 15.0,
                            fontWeight: FontWeight.w800,
                            color: headingColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 26.0,
                    width: 1.0,
                    margin: const EdgeInsets.symmetric(horizontal: 12.0),
                    color: borderColor,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tenants',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: secondaryText,
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        Row(
                          children: [
                            Icon(
                              CupertinoIcons.person_2_fill,
                              size: 14.0,
                              color: warmAccentColor,
                            ),
                            const SizedBox(width: 5.0),
                            Text(
                              '${unit.tenantCount} ${unit.tenantCount == 1 ? "Tenant" : "Tenants"}',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: headingColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (unit.activeNeed != null) ...[
              const SizedBox(height: 10.0),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 7.0,
                ),
                decoration: BoxDecoration(
                  color: warmAccentColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(9.0),
                  border: Border.all(
                    color: warmAccentColor.withValues(alpha: 0.5),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      unit.needsMaintenance
                          ? CupertinoIcons.wrench_fill
                          : CupertinoIcons.exclamationmark_circle_fill,
                      size: 14.0,
                      color: warmAccentColor,
                    ),
                    const SizedBox(width: 6.0),
                    Expanded(
                      child: Text(
                        'Needs: ${unit.activeNeed!}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                          color: headingColor,
                        ),
                      ),
                    ),
                    if (onPingTenant != null) ...[
                      const SizedBox(width: 8.0),
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8.0,
                          vertical: 3.5,
                        ),
                        minimumSize: Size.zero,
                        color: statusBg,
                        borderRadius: BorderRadius.circular(7.0),
                        onPressed: onPingTenant,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.bell_fill,
                              size: 11.0,
                              color: statusText,
                            ),
                            const SizedBox(width: 4.0),
                            Text(
                              'Ping',
                              style: TextStyle(
                                fontSize: 11.0,
                                fontWeight: FontWeight.w700,
                                color: statusText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

enum PaymentLedgerFilter { all, tenantToLandlord, landlordToService }

class LandlordPaymentsTab extends StatefulWidget {
  const LandlordPaymentsTab({super.key});

  @override
  State<LandlordPaymentsTab> createState() => _LandlordPaymentsTabState();
}

class _LandlordPaymentsTabState extends State<LandlordPaymentsTab> {
  PaymentLedgerFilter _selectedFilter = PaymentLedgerFilter.all;

  List<PortfolioTransaction> get _filteredTransactions {
    final list = kDummyTransactions.where((tx) {
      switch (_selectedFilter) {
        case PaymentLedgerFilter.all:
          return true;
        case PaymentLedgerFilter.tenantToLandlord:
          return tx.partyType == TransactionPartyType.tenantToLandlord;
        case PaymentLedgerFilter.landlordToService:
          return tx.partyType == TransactionPartyType.landlordToService;
      }
    }).toList();

    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  void _showAddPaymentMethodSheet() {
    const List<String> methodTypes = [
      'BenefitPay',
      'Bank IBAN',
      'Debit / Credit Card',
      'Apple Pay',
    ];

    String selectedType = methodTypes[0];
    final labelController = TextEditingController();
    final accountController = TextEditingController();
    bool setAsDefault = true;
    String? errorText;

    String placeholderForType(String type) {
      switch (type) {
        case 'BenefitPay':
          return 'Mobile number or IBAN (e.g. +973 3642 8910)';
        case 'Bank IBAN':
          return 'Bahrain IBAN (e.g. BH67 NBOB 0000 1234 5678 90)';
        case 'Debit / Credit Card':
          return 'Card number (16 digits)';
        case 'Apple Pay':
          return 'Linked card last 4 digits (e.g. 4412)';
        default:
          return 'Account details';
      }
    }

    IconData iconForType(String type) {
      switch (type) {
        case 'BenefitPay':
          return CupertinoIcons.device_phone_portrait;
        case 'Bank IBAN':
          return CupertinoIcons.building_2_fill;
        case 'Debit / Credit Card':
        case 'Apple Pay':
        default:
          return CupertinoIcons.creditcard_fill;
      }
    }

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDark =
                CupertinoTheme.brightnessOf(context) == Brightness.dark;
            final bgColor = kAppBackgroundColor.resolveFrom(context);
            final headingColor = kHeadingColor.resolveFrom(context);
            final bodyColor = kBodyTextColor.resolveFrom(context);
            final secondaryText = kSecondaryTextColor.resolveFrom(context);
            final warmAccentColor = kWarmAccentColor.resolveFrom(context);
            final borderColor = kBorderColor.resolveFrom(context);
            final cardColor = isDark ? kObsidianSurface : CupertinoColors.white;

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 28.0),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24.0),
                  ),
                  border: Border(
                    top: BorderSide(color: borderColor, width: 1.0),
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 38.0,
                            height: 4.5,
                            decoration: BoxDecoration(
                              color: borderColor,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Add Payment Method',
                              style: TextStyle(
                                fontSize: 19.0,
                                fontWeight: FontWeight.w800,
                                color: headingColor,
                              ),
                            ),
                            CupertinoButton(
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              onPressed: () => Navigator.pop(sheetContext),
                              child: Icon(
                                CupertinoIcons.xmark_circle_fill,
                                size: 22.0,
                                color: secondaryText,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          'Receive rent payouts and pay maintenance vendors.',
                          style: TextStyle(
                            fontSize: 13.0,
                            color: secondaryText,
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        Text(
                          'Method Type',
                          style: TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w700,
                            color: headingColor,
                          ),
                        ),
                        const SizedBox(height: 8.0),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: methodTypes.map((type) {
                            final isSelected = selectedType == type;
                            return CupertinoButton(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12.0,
                                vertical: 8.0,
                              ),
                              minimumSize: Size.zero,
                              color: isSelected ? warmAccentColor : cardColor,
                              borderRadius: BorderRadius.circular(10.0),
                              onPressed: () {
                                setSheetState(() {
                                  selectedType = type;
                                  errorText = null;
                                });
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    iconForType(type),
                                    size: 14.0,
                                    color: isSelected
                                        ? (isDark ? kObsidian : kCream)
                                        : headingColor,
                                  ),
                                  const SizedBox(width: 6.0),
                                  Text(
                                    type,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected
                                          ? (isDark ? kObsidian : kCream)
                                          : headingColor,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16.0),
                        Text(
                          'Account / Bank Name (Optional)',
                          style: TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w700,
                            color: headingColor,
                          ),
                        ),
                        const SizedBox(height: 6.0),
                        CupertinoTextField(
                          controller: labelController,
                          placeholder: 'e.g. BBK Business, Personal BenefitPay',
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 12.0,
                          ),
                          decoration: BoxDecoration(
                            color: CupertinoColors.white,
                            borderRadius: BorderRadius.circular(kControlRadius),
                            border: Border.all(color: borderColor, width: 1.0),
                          ),
                          style: const TextStyle(color: kObsidian),
                          placeholderStyle:
                              const TextStyle(color: Color(0x7302111B)),
                        ),
                        const SizedBox(height: 14.0),
                        Text(
                          'Account / Card Details',
                          style: TextStyle(
                            fontSize: 13.0,
                            fontWeight: FontWeight.w700,
                            color: headingColor,
                          ),
                        ),
                        const SizedBox(height: 6.0),
                        CupertinoTextField(
                          controller: accountController,
                          placeholder: placeholderForType(selectedType),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 12.0,
                          ),
                          decoration: BoxDecoration(
                            color: CupertinoColors.white,
                            borderRadius: BorderRadius.circular(kControlRadius),
                            border: Border.all(color: borderColor, width: 1.0),
                          ),
                          style: const TextStyle(color: kObsidian),
                          placeholderStyle:
                              const TextStyle(color: Color(0x7302111B)),
                        ),
                        const SizedBox(height: 14.0),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14.0,
                            vertical: 8.0,
                          ),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(kControlRadius),
                            border: Border.all(color: borderColor, width: 1.0),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Set as primary payout method',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                              CupertinoSwitch(
                                value: setAsDefault,
                                activeTrackColor: warmAccentColor,
                                onChanged: (bool val) {
                                  setSheetState(() => setAsDefault = val);
                                },
                              ),
                            ],
                          ),
                        ),
                        if (errorText != null) ...[
                          const SizedBox(height: 10.0),
                          _ErrorBanner(message: errorText!),
                        ],
                        const SizedBox(height: 18.0),
                        SizedBox(
                          width: double.infinity,
                          child: CupertinoButton(
                            color: kPrimaryButtonColor.resolveFrom(context),
                            borderRadius: BorderRadius.circular(kControlRadius),
                            onPressed: () {
                              final rawAccount = accountController.text.trim();
                              if (rawAccount.length < 4) {
                                setSheetState(() {
                                  errorText =
                                      'Enter at least the last 4 characters of your account or card.';
                                });
                                return;
                              }

                              final customTitle = labelController.text.trim();
                              final lastFour = rawAccount.substring(
                                rawAccount.length - 4,
                              );
                              final formattedDetail =
                                  selectedType == 'Bank IBAN'
                                      ? 'IBAN ****$lastFour'
                                      : '****$lastFour';

                              final newItem = PaymentMethodItem(
                                id: 'PM-${DateTime.now().millisecondsSinceEpoch}',
                                type: selectedType,
                                title: customTitle.isNotEmpty
                                    ? customTitle
                                    : selectedType,
                                detail: formattedDetail,
                                icon: iconForType(selectedType),
                                isDefault: setAsDefault,
                              );

                              HapticFeedback.mediumImpact();
                              setState(() {
                                UserSession.addPaymentMethod(newItem);
                              });
                              Navigator.pop(sheetContext);
                            },
                            child: Text(
                              'Save Payment Method',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                                color: kPrimaryButtonTextColor
                                    .resolveFrom(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showPaymentMethodOptions(PaymentMethodItem method) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: Text(method.title),
          message: Text(
            '${method.type} • ${method.detail}'
            '${method.isDefault ? " (Primary Payout)" : ""}',
          ),
          actions: [
            if (!method.isDefault)
              CupertinoActionSheetAction(
                onPressed: () {
                  setState(() {
                    UserSession.setDefaultPaymentMethod(method.id);
                  });
                  Navigator.pop(sheetContext);
                },
                child: const Text('Set as Primary Payout Method'),
              ),
            if (UserSession.savedPaymentMethods.length > 1)
              CupertinoActionSheetAction(
                isDestructiveAction: true,
                onPressed: () {
                  setState(() {
                    UserSession.removePaymentMethod(method.id);
                  });
                  Navigator.pop(sheetContext);
                },
                child: const Text('Remove Method'),
              ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  void _showTransactionReceipt(PortfolioTransaction tx) {
    final directionLabel = tx.isIncoming
        ? 'Tenant → Landlord (Rent Inflow)'
        : 'Landlord → Service Provider (Maintenance Outflow)';
    final statusLabel =
        tx.status == TransactionStatus.completed ? 'Completed' : 'Pending';

    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return CupertinoAlertDialog(
          title: Text('Transaction ${tx.id}'),
          content: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              'Type: $directionLabel\n'
              'Party: ${tx.counterpartyName}\n'
              'Unit: ${tx.unitLabel}\n'
              'Details: ${tx.description}\n'
              'Amount: ${tx.isIncoming ? "+" : "-"}${tx.amountBhd.toStringAsFixed(3)} BHD\n'
              'Method: ${tx.paymentMethod}\n'
              'Date: ${tx.dateLabel} ($statusLabel)',
            ),
          ),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSegmentLabel(
    BuildContext context,
    PaymentLedgerFilter filter,
    String label,
  ) {
    final isSelected = _selectedFilter == filter;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: isSelected
              ? kSegmentActiveTextColor.resolveFrom(context)
              : kBodyTextColor.resolveFrom(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final double totalInflowBhd = kDummyTransactions
        .where((tx) => tx.isIncoming)
        .fold(0.0, (sum, tx) => sum + tx.amountBhd);
    final double totalOutflowBhd = kDummyTransactions
        .where((tx) => !tx.isIncoming)
        .fold(0.0, (sum, tx) => sum + tx.amountBhd);
    final double netCashflowBhd = totalInflowBhd - totalOutflowBhd;

    final visibleTransactions = _filteredTransactions;
    final paymentMethods = UserSession.savedPaymentMethods;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Payments & Ledger',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: _showAddPaymentMethodSheet,
          child: Icon(
            CupertinoIcons.plus_circle_fill,
            size: 22.0,
            color: warmAccentColor,
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Net Portfolio Cashflow (Nov 2026)',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: secondaryText,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            netCashflowBhd.toStringAsFixed(3),
                            style: TextStyle(
                              fontSize: 28.0,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: headingColor,
                            ),
                          ),
                          const SizedBox(width: 6.0),
                          Text(
                            'BHD',
                            style: TextStyle(
                              fontSize: 14.0,
                              fontWeight: FontWeight.w700,
                              color: warmAccentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14.0),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0x14ECE7CD)
                                    : const Color(0x0D02111B),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.arrow_down_left,
                                        size: 13.0,
                                        color: isDark
                                            ? const Color(0xFF4ADE80)
                                            : const Color(0xFF166534),
                                      ),
                                      const SizedBox(width: 4.0),
                                      Text(
                                        'Tenant Rent In',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: secondaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3.0),
                                  Text(
                                    '+${totalInflowBhd.toStringAsFixed(3)} BHD',
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w800,
                                      color: headingColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10.0),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0x14ECE7CD)
                                    : const Color(0x0D02111B),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.arrow_up_right,
                                        size: 13.0,
                                        color: warmAccentColor,
                                      ),
                                      const SizedBox(width: 4.0),
                                      Text(
                                        'Services Paid',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: secondaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3.0),
                                  Text(
                                    '-${totalOutflowBhd.toStringAsFixed(3)} BHD',
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w800,
                                      color: headingColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Payment Methods (${paymentMethods.length})',
                      style: TextStyle(
                        fontSize: 17.0,
                        fontWeight: FontWeight.w700,
                        color: headingColor,
                      ),
                    ),
                    CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 5.0,
                      ),
                      minimumSize: Size.zero,
                      color: kAmberGold,
                      borderRadius: BorderRadius.circular(9.0),
                      onPressed: _showAddPaymentMethodSheet,
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            CupertinoIcons.plus,
                            size: 12.5,
                            color: kObsidian,
                          ),
                          SizedBox(width: 4.0),
                          Text(
                            'Add Method',
                            style: TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.w700,
                              color: kObsidian,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                SizedBox(
                  height: 86.0,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: paymentMethods.length + 1,
                    separatorBuilder: (_, _) => const SizedBox(width: 10.0),
                    itemBuilder: (context, index) {
                      if (index == paymentMethods.length) {
                        return CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: _showAddPaymentMethodSheet,
                          child: Container(
                            width: 128.0,
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: cardSurfaceColor,
                              borderRadius: BorderRadius.circular(14.0),
                              border: Border.all(
                                color: warmAccentColor.withValues(alpha: 0.6),
                                width: 1.0,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  CupertinoIcons.plus_circle_fill,
                                  size: 22.0,
                                  color: warmAccentColor,
                                ),
                                const SizedBox(height: 6.0),
                                Text(
                                  'Add New',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: headingColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      final method = paymentMethods[index];
                      return CupertinoButton(
                        padding: EdgeInsets.zero,
                        onPressed: () => _showPaymentMethodOptions(method),
                        child: Container(
                          width: 178.0,
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            color: cardSurfaceColor,
                            borderRadius: BorderRadius.circular(14.0),
                            border: Border.all(
                              color: method.isDefault
                                  ? warmAccentColor
                                  : borderColor,
                              width: method.isDefault ? 1.3 : 1.0,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    method.icon,
                                    size: 17.0,
                                    color: warmAccentColor,
                                  ),
                                  if (method.isDefault)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6.0,
                                        vertical: 2.0,
                                      ),
                                      decoration: BoxDecoration(
                                        color: warmAccentColor
                                            .withValues(alpha: 0.2),
                                        borderRadius:
                                            BorderRadius.circular(6.0),
                                      ),
                                      child: Text(
                                        'PRIMARY',
                                        style: TextStyle(
                                          fontSize: 9.0,
                                          fontWeight: FontWeight.w800,
                                          color: headingColor,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    method.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.0,
                                      fontWeight: FontWeight.w700,
                                      color: headingColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    method.detail,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20.0),
                ClipRRect(
                  borderRadius: BorderRadius.circular(kControlRadius),
                  child: SizedBox(
                    width: double.infinity,
                    child: CupertinoSlidingSegmentedControl<PaymentLedgerFilter>(
                      groupValue: _selectedFilter,
                      thumbColor: warmAccentColor,
                      backgroundColor: kSegmentTrackColor.resolveFrom(context),
                      padding: const EdgeInsets.all(4.0),
                      children: {
                        PaymentLedgerFilter.all: _buildSegmentLabel(
                          context,
                          PaymentLedgerFilter.all,
                          'All (${kDummyTransactions.length})',
                        ),
                        PaymentLedgerFilter.tenantToLandlord: _buildSegmentLabel(
                          context,
                          PaymentLedgerFilter.tenantToLandlord,
                          'Tenants',
                        ),
                        PaymentLedgerFilter.landlordToService:
                            _buildSegmentLabel(
                          context,
                          PaymentLedgerFilter.landlordToService,
                          'Services',
                        ),
                      },
                      onValueChanged: (PaymentLedgerFilter? value) {
                        if (value != null) {
                          setState(() => _selectedFilter = value);
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 18.0),
                Text(
                  'Transaction History (${visibleTransactions.length})',
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleTransactions.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10.0),
                  itemBuilder: (context, index) {
                    final tx = visibleTransactions[index];
                    return _TransactionCard(
                      transaction: tx,
                      onTap: () => _showTransactionReceipt(tx),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final PortfolioTransaction transaction;
  final VoidCallback onTap;

  const _TransactionCard({
    required this.transaction,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final bool isIncoming = transaction.isIncoming;
    final Color directionBg = isIncoming
        ? (isDark ? const Color(0xFF14532D) : const Color(0xFFDCFCE7))
        : warmAccentColor.withValues(alpha: 0.18);
    final Color directionColor = isIncoming
        ? (isDark ? const Color(0xFFBBF7D0) : const Color(0xFF166534))
        : warmAccentColor;

    final bool isPending = transaction.status == TransactionStatus.pending;

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.all(14.0),
        decoration: BoxDecoration(
          color: cardSurfaceColor,
          borderRadius: BorderRadius.circular(15.0),
          border: Border.all(color: borderColor, width: 1.0),
        ),
        child: Row(
          children: [
            Container(
              width: 42.0,
              height: 42.0,
              decoration: BoxDecoration(
                color: directionBg,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Icon(
                isIncoming
                    ? CupertinoIcons.arrow_down_left
                    : CupertinoIcons.wrench_fill,
                size: 19.0,
                color: directionColor,
              ),
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          transaction.counterpartyName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: bodyColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6.0),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6.0,
                          vertical: 2.0,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0x1FECE7CD)
                              : const Color(0x127A323E),
                          borderRadius: BorderRadius.circular(5.0),
                        ),
                        child: Text(
                          isIncoming ? 'Tenant → You' : 'You → Service',
                          style: TextStyle(
                            fontSize: 10.0,
                            fontWeight: FontWeight.w700,
                            color: headingColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3.0),
                  Text(
                    '${transaction.description} • ${transaction.unitLabel}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.0,
                      color: secondaryText,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    '${transaction.dateLabel} • ${transaction.paymentMethod}',
                    style: TextStyle(
                      fontSize: 11.0,
                      color: secondaryText,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8.0),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isIncoming ? "+" : "-"}${transaction.amountBhd.toStringAsFixed(3)} BHD',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: isIncoming
                        ? (isDark
                            ? const Color(0xFF4ADE80)
                            : const Color(0xFF166534))
                        : headingColor,
                  ),
                ),
                const SizedBox(height: 4.0),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7.5,
                    vertical: 2.5,
                  ),
                  decoration: BoxDecoration(
                    color: isPending
                        ? (isDark
                            ? const Color(0xFF7C2D12)
                            : const Color(0xFFFFEDD5))
                        : (isDark
                            ? const Color(0x1FECE7CD)
                            : const Color(0x1202111B)),
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  child: Text(
                    isPending ? 'Pending' : 'Settled',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: isPending
                          ? (isDark
                              ? const Color(0xFFFED7AA)
                              : const Color(0xFF9A3412))
                          : secondaryText,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

enum OfferFilterOption { all, ac, plumbing, cleaning, electrical }

enum OfferSortOption { ratingHighToLow, titleAZ }

class MaintenanceOffersTab extends StatefulWidget {
  const MaintenanceOffersTab({super.key});

  @override
  State<MaintenanceOffersTab> createState() => _MaintenanceOffersTabState();
}

class _MaintenanceOffersTabState extends State<MaintenanceOffersTab> {
  OfferFilterOption _selectedFilter = OfferFilterOption.all;
  OfferSortOption _selectedSort = OfferSortOption.ratingHighToLow;

  List<MaintenanceOffer> get _filteredAndSortedOffers {
    final filtered = kDummyMaintenanceOffers.where((offer) {
      switch (_selectedFilter) {
        case OfferFilterOption.all:
          return true;
        case OfferFilterOption.ac:
          return offer.category == OfferCategory.ac;
        case OfferFilterOption.plumbing:
          return offer.category == OfferCategory.plumbing;
        case OfferFilterOption.cleaning:
          return offer.category == OfferCategory.cleaning;
        case OfferFilterOption.electrical:
          return offer.category == OfferCategory.electrical;
      }
    }).toList();

    filtered.sort((a, b) {
      switch (_selectedSort) {
        case OfferSortOption.ratingHighToLow:
          return b.rating.compareTo(a.rating);
        case OfferSortOption.titleAZ:
          return a.title.compareTo(b.title);
      }
    });

    return filtered;
  }

  String get _activeFilterLabel {
    switch (_selectedFilter) {
      case OfferFilterOption.all:
        return 'All';
      case OfferFilterOption.ac:
        return 'AC';
      case OfferFilterOption.plumbing:
        return 'Plumbing';
      case OfferFilterOption.cleaning:
        return 'Cleaning';
      case OfferFilterOption.electrical:
        return 'Electrical';
    }
  }

  String get _activeSortLabel {
    switch (_selectedSort) {
      case OfferSortOption.ratingHighToLow:
        return 'Highest Rated';
      case OfferSortOption.titleAZ:
        return 'Title (A–Z)';
    }
  }

  void _showFilterSheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Filter Maintenance Offers'),
          message: Text('Current filter: $_activeFilterLabel'),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = OfferFilterOption.all);
                Navigator.pop(sheetContext);
              },
              child: const Text('All Categories'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = OfferFilterOption.ac);
                Navigator.pop(sheetContext);
              },
              child: const Text('AC Services'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = OfferFilterOption.plumbing);
                Navigator.pop(sheetContext);
              },
              child: const Text('Plumbing'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = OfferFilterOption.cleaning);
                Navigator.pop(sheetContext);
              },
              child: const Text('Cleaning'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedFilter = OfferFilterOption.electrical);
                Navigator.pop(sheetContext);
              },
              child: const Text('Electrical'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  void _showSortSheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Sort Maintenance Offers'),
          message: Text('Current sort: $_activeSortLabel'),
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                setState(
                  () => _selectedSort = OfferSortOption.ratingHighToLow,
                );
                Navigator.pop(sheetContext);
              },
              child: const Text('Highest Rated First'),
            ),
            CupertinoActionSheetAction(
              onPressed: () {
                setState(() => _selectedSort = OfferSortOption.titleAZ);
                Navigator.pop(sheetContext);
              },
              child: const Text('Name (A to Z)'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final visibleOffers = _filteredAndSortedOffers;

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Maintenance Offers',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Local Deals',
                          style: TextStyle(
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.3,
                            color: headingColor,
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        Text(
                          '$_activeSortLabel • ${visibleOffers.length} offers',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: secondaryText,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 6.0,
                          ),
                          minimumSize: Size.zero,
                          color: cardSurfaceColor,
                          borderRadius: BorderRadius.circular(10.0),
                          onPressed: _showFilterSheet,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                CupertinoIcons.line_horizontal_3_decrease,
                                size: 14.0,
                                color: warmAccentColor,
                              ),
                              const SizedBox(width: 5.0),
                              Text(
                                _selectedFilter == OfferFilterOption.all
                                    ? 'Filter'
                                    : _activeFilterLabel,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: headingColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        CupertinoButton(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 6.0,
                          ),
                          minimumSize: Size.zero,
                          color: cardSurfaceColor,
                          borderRadius: BorderRadius.circular(10.0),
                          onPressed: _showSortSheet,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                CupertinoIcons.arrow_up_arrow_down,
                                size: 14.0,
                                color: warmAccentColor,
                              ),
                              const SizedBox(width: 5.0),
                              Text(
                                'Sort',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: headingColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleOffers.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12.0,
                    mainAxisSpacing: 12.0,
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, index) {
                    final offer = visibleOffers[index];
                    return _MaintenanceOfferCard(
                      offer: offer,
                      onPressed: () => _showOfferDetailsDialog(context, offer),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MaintenanceOfferCard extends StatelessWidget {
  final MaintenanceOffer offer;
  final VoidCallback onPressed;

  const _MaintenanceOfferCard({
    required this.offer,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 14.0),
        decoration: BoxDecoration(
          color: isDark ? kObsidianSurface : CupertinoColors.white,
          borderRadius: BorderRadius.circular(14.0),
          border: Border.all(color: borderColor, width: 1.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(offer.icon, size: 18.0, color: headingColor),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6.0,
                    vertical: 2.5,
                  ),
                  decoration: BoxDecoration(
                    color: warmAccentColor,
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  child: Text(
                    'OFFER',
                    style: TextStyle(
                      fontSize: 9.0,
                      fontWeight: FontWeight.w800,
                      color: isDark ? kObsidian : kCream,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10.0),
            Text(
              offer.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: headingColor,
              ),
            ),
            const SizedBox(height: 3.0),
            Text(
              offer.discountBadge,
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w700,
                color: warmAccentColor,
              ),
            ),
            const SizedBox(height: 2.0),
            Text(
              offer.subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.0,
                height: 1.25,
                color: secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LandlordServicesTab extends StatefulWidget {
  final VoidCallback? onServiceBooked;

  const LandlordServicesTab({
    super.key,
    this.onServiceBooked,
  });

  @override
  State<LandlordServicesTab> createState() => _LandlordServicesTabState();
}

class _LandlordServicesTabState extends State<LandlordServicesTab> {
  OfferFilterOption _selectedCategory = OfferFilterOption.all;

  List<ServiceProviderListing> get _filteredServices {
    return kDummyServiceProviders.where((service) {
      switch (_selectedCategory) {
        case OfferFilterOption.all:
          return true;
        case OfferFilterOption.ac:
          return service.category == OfferCategory.ac;
        case OfferFilterOption.plumbing:
          return service.category == OfferCategory.plumbing;
        case OfferFilterOption.cleaning:
          return service.category == OfferCategory.cleaning;
        case OfferFilterOption.electrical:
          return service.category == OfferCategory.electrical;
      }
    }).toList();
  }

  void _showServiceDetailsSheet(ServiceProviderListing service) {
    OwnedUnit selectedUnit = kDummyOwnedUnits.first;
    PaymentMethodItem selectedMethod = UserSession.savedPaymentMethods.firstWhere(
      (m) => m.isDefault,
      orElse: () => UserSession.savedPaymentMethods.first,
    );

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final isDark =
                CupertinoTheme.brightnessOf(context) == Brightness.dark;
            final bgColor = kAppBackgroundColor.resolveFrom(context);
            final headingColor = kHeadingColor.resolveFrom(context);
            final bodyColor = kBodyTextColor.resolveFrom(context);
            final secondaryText = kSecondaryTextColor.resolveFrom(context);
            final warmAccentColor = kWarmAccentColor.resolveFrom(context);
            final borderColor = kBorderColor.resolveFrom(context);
            final cardColor = isDark ? kObsidianSurface : CupertinoColors.white;

            return Container(
              height: MediaQuery.of(context).size.height * 0.84,
              padding: const EdgeInsets.fromLTRB(20.0, 12.0, 20.0, 24.0),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24.0),
                ),
                border: Border(
                  top: BorderSide(color: borderColor, width: 1.0),
                ),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  children: [
                    Center(
                      child: Container(
                        width: 40.0,
                        height: 4.5,
                        decoration: BoxDecoration(
                          color: borderColor,
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9.0,
                            vertical: 4.0,
                          ),
                          decoration: BoxDecoration(
                            color: warmAccentColor.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Text(
                            service.specialtyBadge,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: headingColor,
                            ),
                          ),
                        ),
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          onPressed: () => Navigator.pop(sheetContext),
                          child: Icon(
                            CupertinoIcons.xmark_circle_fill,
                            size: 24.0,
                            color: secondaryText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service.serviceTitle,
                              style: TextStyle(
                                fontSize: 22.0,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                                color: headingColor,
                              ),
                            ),
                            const SizedBox(height: 12.0),
                            Container(
                              padding: const EdgeInsets.all(14.0),
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(15.0),
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.0,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 40.0,
                                        height: 40.0,
                                        decoration: BoxDecoration(
                                          color: kBurgundy,
                                          borderRadius:
                                              BorderRadius.circular(11.0),
                                        ),
                                        child: Icon(
                                          service.isCompany
                                              ? CupertinoIcons.building_2_fill
                                              : CupertinoIcons.person_fill,
                                          size: 20.0,
                                          color: kCream,
                                        ),
                                      ),
                                      const SizedBox(width: 11.0),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              service.providerName,
                                              style: TextStyle(
                                                fontSize: 15.0,
                                                fontWeight: FontWeight.w800,
                                                color: headingColor,
                                              ),
                                            ),
                                            const SizedBox(height: 2.0),
                                            Text(
                                              '★ ${service.rating.toStringAsFixed(1)} (${service.completedJobs} jobs) • ${service.area}',
                                              style: TextStyle(
                                                fontSize: 12.0,
                                                color: secondaryText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10.0),
                                  Container(
                                    height: 0.5,
                                    color: borderColor,
                                  ),
                                  const SizedBox(height: 10.0),
                                  Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.phone_fill,
                                        size: 14.0,
                                        color: warmAccentColor,
                                      ),
                                      const SizedBox(width: 6.0),
                                      Text(
                                        service.phone,
                                        style: TextStyle(
                                          fontSize: 13.0,
                                          fontWeight: FontWeight.w600,
                                          color: bodyColor,
                                        ),
                                      ),
                                      const Spacer(),
                                      Icon(
                                        CupertinoIcons.mail_solid,
                                        size: 14.0,
                                        color: warmAccentColor,
                                      ),
                                      const SizedBox(width: 6.0),
                                      Flexible(
                                        child: Text(
                                          service.email,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12.0,
                                            color: secondaryText,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16.0),
                            Text(
                              'Included Service Features',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                                color: headingColor,
                              ),
                            ),
                            const SizedBox(height: 8.0),
                            Container(
                              padding: const EdgeInsets.all(14.0),
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(15.0),
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.0,
                                ),
                              ),
                              child: Column(
                                children: List.generate(
                                  service.features.length,
                                  (index) {
                                    return Padding(
                                      padding: EdgeInsets.only(
                                        bottom: index <
                                                service.features.length - 1
                                            ? 10.0
                                            : 0.0,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Icon(
                                            CupertinoIcons
                                                .checkmark_circle_fill,
                                            size: 17.0,
                                            color: warmAccentColor,
                                          ),
                                          const SizedBox(width: 9.0),
                                          Expanded(
                                            child: Text(
                                              service.features[index],
                                              style: TextStyle(
                                                fontSize: 13.5,
                                                height: 1.3,
                                                color: bodyColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 16.0),
                            Text(
                              'Target Property & Payment Option',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w700,
                                color: headingColor,
                              ),
                            ),
                            const SizedBox(height: 8.0),
                            SizedBox(
                              height: 38.0,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: kDummyOwnedUnits.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(width: 8.0),
                                itemBuilder: (context, index) {
                                  final unit = kDummyOwnedUnits[index];
                                  final isSelected =
                                      unit.unitName == selectedUnit.unitName &&
                                          unit.location ==
                                              selectedUnit.location;
                                  return CupertinoButton(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0,
                                      vertical: 6.0,
                                    ),
                                    minimumSize: Size.zero,
                                    color:
                                        isSelected ? warmAccentColor : cardColor,
                                    borderRadius: BorderRadius.circular(10.0),
                                    onPressed: () {
                                      setSheetState(() => selectedUnit = unit);
                                    },
                                    child: Text(
                                      '${unit.location} • ${unit.unitName}',
                                      style: TextStyle(
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? (isDark ? kObsidian : kCream)
                                            : headingColor,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 10.0),
                            Container(
                              padding: const EdgeInsets.all(12.0),
                              decoration: BoxDecoration(
                                color: cardColor,
                                borderRadius: BorderRadius.circular(15.0),
                                border: Border.all(
                                  color: borderColor,
                                  width: 1.0,
                                ),
                              ),
                              child: Column(
                                children: UserSession.savedPaymentMethods
                                    .map((method) {
                                  final isChosen =
                                      method.id == selectedMethod.id;
                                  return CupertinoButton(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 7.0,
                                    ),
                                    minimumSize: Size.zero,
                                    onPressed: () {
                                      setSheetState(
                                        () => selectedMethod = method,
                                      );
                                    },
                                    child: Row(
                                      children: [
                                        Icon(
                                          method.icon,
                                          size: 17.0,
                                          color: warmAccentColor,
                                        ),
                                        const SizedBox(width: 10.0),
                                        Expanded(
                                          child: Text(
                                            method.summaryLabel,
                                            style: TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w600,
                                              color: bodyColor,
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          isChosen
                                              ? CupertinoIcons
                                                  .largecircle_fill_circle
                                              : CupertinoIcons.circle,
                                          size: 19.0,
                                          color: isChosen
                                              ? warmAccentColor
                                              : secondaryText,
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            const SizedBox(height: 14.0),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.only(top: 12.0),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(color: borderColor, width: 0.8),
                        ),
                      ),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Service Total',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: secondaryText,
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    '${service.priceBhd.toStringAsFixed(3)} BHD',
                                    style: TextStyle(
                                      fontSize: 20.0,
                                      fontWeight: FontWeight.w900,
                                      color: headingColor,
                                    ),
                                  ),
                                  const SizedBox(width: 5.0),
                                  Text(
                                    service.priceUnit,
                                    style: TextStyle(
                                      fontSize: 11.0,
                                      color: secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(width: 14.0),
                          Expanded(
                            child: CupertinoButton(
                              color: kPrimaryButtonColor.resolveFrom(context),
                              borderRadius:
                                  BorderRadius.circular(kControlRadius),
                              onPressed: () {
                                final newTx = PortfolioTransaction(
                                  id: 'TXN-${9000 + Random().nextInt(999)}',
                                  counterpartyName: service.providerName,
                                  description: service.serviceTitle,
                                  unitLabel:
                                      '${selectedUnit.location} • ${selectedUnit.unitName}',
                                  amountBhd: service.priceBhd,
                                  date: DateTime(2026, 11, 29),
                                  dateLabel: 'Nov 29, 2026',
                                  paymentMethod: selectedMethod.title,
                                  partyType:
                                      TransactionPartyType.landlordToService,
                                  status: TransactionStatus.completed,
                                );

                                kDummyTransactions.insert(0, newTx);
                                widget.onServiceBooked?.call();
                                HapticFeedback.mediumImpact();
                                Navigator.pop(sheetContext);

                                showCupertinoDialog<void>(
                                  context: context,
                                  builder: (BuildContext confirmContext) {
                                    return CupertinoAlertDialog(
                                      title: const Text('Service Paid & Booked'),
                                      content: Padding(
                                        padding:
                                            const EdgeInsets.only(top: 8.0),
                                        child: Text(
                                          'Paid ${service.priceBhd.toStringAsFixed(3)} BHD to ${service.providerName} '
                                          'via ${selectedMethod.summaryLabel} for ${selectedUnit.location} • ${selectedUnit.unitName}.\n\n'
                                          'Receipt ${newTx.id} has been added to your Payments ledger.',
                                        ),
                                      ),
                                      actions: [
                                        CupertinoDialogAction(
                                          isDefaultAction: true,
                                          onPressed: () =>
                                              Navigator.pop(confirmContext),
                                          child: const Text('Done'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Text(
                                'Pay & Book',
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.w700,
                                  color: kPrimaryButtonTextColor
                                      .resolveFrom(context),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final visibleServices = _filteredServices;

    const List<({OfferFilterOption option, String label})> categories = [
      (option: OfferFilterOption.all, label: 'All'),
      (option: OfferFilterOption.ac, label: 'AC'),
      (option: OfferFilterOption.plumbing, label: 'Plumbing'),
      (option: OfferFilterOption.cleaning, label: 'Cleaning'),
      (option: OfferFilterOption.electrical, label: 'Electrical'),
    ];

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Service Providers',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trusted Bahrain Specialists',
                  style: TextStyle(
                    fontSize: 23.0,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.3,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  'Tap any provider to inspect features, pricing, and pay directly.',
                  style: TextStyle(fontSize: 13.5, color: secondaryText),
                ),
                const SizedBox(height: 14.0),
                SizedBox(
                  height: 36.0,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8.0),
                    itemBuilder: (context, index) {
                      final item = categories[index];
                      final isSelected = _selectedCategory == item.option;
                      return CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 6.0,
                        ),
                        minimumSize: Size.zero,
                        color: isSelected ? warmAccentColor : cardSurfaceColor,
                        borderRadius: BorderRadius.circular(10.0),
                        onPressed: () {
                          setState(() => _selectedCategory = item.option);
                        },
                        child: Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? (isDark ? kObsidian : kCream)
                                : headingColor,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16.0),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleServices.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12.0),
                  itemBuilder: (context, index) {
                    final service = visibleServices[index];
                    return CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => _showServiceDetailsSheet(service),
                      child: Container(
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: cardSurfaceColor,
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(color: borderColor, width: 1.0),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 44.0,
                                  height: 44.0,
                                  decoration: BoxDecoration(
                                    color:
                                        warmAccentColor.withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: Icon(
                                    service.icon,
                                    size: 21.0,
                                    color: warmAccentColor,
                                  ),
                                ),
                                const SizedBox(width: 12.0),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        service.serviceTitle,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w800,
                                          color: headingColor,
                                        ),
                                      ),
                                      const SizedBox(height: 3.0),
                                      Text(
                                        service.providerName,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 13.0,
                                          fontWeight: FontWeight.w600,
                                          color: warmAccentColor,
                                        ),
                                      ),
                                      const SizedBox(height: 3.0),
                                      Text(
                                        '★ ${service.rating.toStringAsFixed(1)} • ${service.specialtyBadge}',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: secondaryText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8.0),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '${service.priceBhd.toStringAsFixed(3)} BHD',
                                      style: TextStyle(
                                        fontSize: 14.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      service.priceUnit,
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12.0),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 11.0,
                                vertical: 8.0,
                              ),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? const Color(0x14ECE7CD)
                                    : const Color(0x0D02111B),
                                borderRadius: BorderRadius.circular(11.0),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.phone_fill,
                                    size: 13.0,
                                    color: warmAccentColor,
                                  ),
                                  const SizedBox(width: 6.0),
                                  Text(
                                    service.phone,
                                    style: TextStyle(
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.w600,
                                      color: headingColor,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    'View Features & Pay',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: warmAccentColor,
                                    ),
                                  ),
                                  const SizedBox(width: 3.0),
                                  Icon(
                                    CupertinoIcons.chevron_right,
                                    size: 13.0,
                                    color: warmAccentColor,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TenantRentRow extends StatelessWidget {
  final TenantRentRecord tenant;

  const _TenantRentRow({required this.tenant});

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);

    late final String statusLabel;
    late final Color badgeBackground;
    late final Color badgeTextColor;
    late final Color badgeBorderColor;

    switch (tenant.status) {
      case RentPaymentStatus.paidOnTime:
        statusLabel = 'Paid on Time';
        badgeBackground =
            isDark ? const Color(0xFF14532D) : const Color(0xFFDCFCE7);
        badgeTextColor =
            isDark ? const Color(0xFFBBF7D0) : const Color(0xFF166534);
        badgeBorderColor =
            isDark ? const Color(0xFF22C55E) : const Color(0xFF86EFAC);
        break;
      case RentPaymentStatus.overdue:
        statusLabel = 'Overdue';
        badgeBackground =
            isDark ? const Color(0xFF7F1D1D) : const Color(0xFFFEE2E2);
        badgeTextColor =
            isDark ? const Color(0xFFFECACA) : const Color(0xFF991B1B);
        badgeBorderColor =
            isDark ? const Color(0xFFEF4444) : const Color(0xFFFCA5A5);
        break;
      case RentPaymentStatus.paidLate:
        statusLabel = 'Paid Late';
        badgeBackground =
            isDark ? const Color(0xFF7C2D12) : const Color(0xFFFFEDD5);
        badgeTextColor =
            isDark ? const Color(0xFFFED7AA) : const Color(0xFF9A3412);
        badgeBorderColor =
            isDark ? const Color(0xFFF97316) : const Color(0xFFFDBA74);
        break;
      case RentPaymentStatus.due:
        statusLabel = 'Due';
        badgeBackground =
            isDark ? const Color(0xFF1E3A8A) : const Color(0xFFDBEAFE);
        badgeTextColor =
            isDark ? const Color(0xFFBFDBFE) : const Color(0xFF1E40AF);
        badgeBorderColor =
            isDark ? const Color(0xFF3B82F6) : const Color(0xFF93C5FD);
        break;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 11.0),
      child: Row(
        children: [
          Container(
            width: 38.0,
            height: 38.0,
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0x26ECE7CD)
                  : const Color(0x1A7A323E),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              tenant.tenantName.substring(0, 1).toUpperCase(),
              style: TextStyle(
                fontSize: 15.0,
                fontWeight: FontWeight.w700,
                color: headingColor,
              ),
            ),
          ),
          const SizedBox(width: 11.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tenant.tenantName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: bodyColor,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  '${tenant.unitLabel} • ${tenant.dueDateLabel}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.0, color: secondaryText),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${tenant.rentBhd.toStringAsFixed(0)} BHD',
                style: TextStyle(
                  fontSize: 13.0,
                  fontWeight: FontWeight.w700,
                  color: headingColor,
                ),
              ),
              const SizedBox(height: 4.0),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (tenant.status == RentPaymentStatus.overdue) ...[
                    CupertinoButton(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7.5,
                        vertical: 3.0,
                      ),
                      minimumSize: Size.zero,
                      color: badgeBackground,
                      borderRadius: BorderRadius.circular(8.0),
                      onPressed: () => _showPingTenantDialog(context, tenant),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            CupertinoIcons.bell_fill,
                            size: 10.5,
                            color: badgeTextColor,
                          ),
                          const SizedBox(width: 3.0),
                          Text(
                            'Ping',
                            style: TextStyle(
                              fontSize: 11.0,
                              fontWeight: FontWeight.w700,
                              color: badgeTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 5.0),
                  ],
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.5,
                      vertical: 3.0,
                    ),
                    decoration: BoxDecoration(
                      color: badgeBackground,
                      borderRadius: BorderRadius.circular(8.0),
                      border: Border.all(color: badgeBorderColor, width: 0.8),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        fontSize: 11.0,
                        fontWeight: FontWeight.w700,
                        color: badgeTextColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class LandlordProfileTab extends StatefulWidget {
  final String landlordName;
  final ValueChanged<String> onNameUpdated;
  final VoidCallback onOpenUnitsTab;
  final VoidCallback onOpenPaymentsTab;

  const LandlordProfileTab({
    super.key,
    required this.landlordName,
    required this.onNameUpdated,
    required this.onOpenUnitsTab,
    required this.onOpenPaymentsTab,
  });

  @override
  State<LandlordProfileTab> createState() => _LandlordProfileTabState();
}

class _LandlordProfileTabState extends State<LandlordProfileTab> {
  bool _autoRentReminders = true;
  bool _maintenanceAlerts = true;

  String get _displayUsername {
    final saved = UserSession.registeredUsername;
    if (saved != null && saved.isNotEmpty) {
      return saved.startsWith('@') ? saved : '@$saved';
    }
    final sanitized =
        widget.landlordName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return '@${sanitized.isEmpty ? "landlord" : sanitized}';
  }

  String get _displayPhone {
    final saved = UserSession.registeredPhone;
    if (saved != null && saved.isNotEmpty) {
      return saved;
    }
    return '+973 3642 8910';
  }

  void _showEditProfileDialog() {
    final nameController = TextEditingController(text: widget.landlordName);
    final usernameController = TextEditingController(
      text: _displayUsername.replaceFirst('@', ''),
    );
    final phoneController = TextEditingController(text: _displayPhone);
    String? errorText;

    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return CupertinoAlertDialog(
              title: const Text('Edit Landlord Profile'),
              content: Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CupertinoTextField(
                      controller: nameController,
                      placeholder: 'Full name',
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 8.0),
                    CupertinoTextField(
                      controller: usernameController,
                      placeholder: 'Username',
                      prefix: const Padding(
                        padding: EdgeInsets.only(left: 8.0),
                        child: Text('@'),
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    CupertinoTextField(
                      controller: phoneController,
                      placeholder: 'Phone number (+973...)',
                      keyboardType: TextInputType.phone,
                    ),
                    if (errorText != null) ...[
                      const SizedBox(height: 6.0),
                      Text(
                        errorText!,
                        style: const TextStyle(
                          color: CupertinoColors.systemRed,
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: [
                CupertinoDialogAction(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                CupertinoDialogAction(
                  isDefaultAction: true,
                  onPressed: () {
                    final newName = nameController.text.trim();
                    final newUsername = usernameController.text.trim();
                    final newPhone = phoneController.text.trim();
                    if (newName.isEmpty ||
                        newUsername.isEmpty ||
                        newPhone.isEmpty) {
                      setDialogState(() {
                        errorText = 'All profile fields are required.';
                      });
                      return;
                    }
                    UserSession.registeredFullName = newName;
                    UserSession.registeredUsername = newUsername;
                    UserSession.registeredPhone = newPhone;
                    widget.onNameUpdated(newName);
                    setState(() {});
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showPayoutMethodSheet() {
    final methods = UserSession.savedPaymentMethods;

    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return CupertinoActionSheet(
          title: const Text('Rent Payout Destination'),
          message: const Text('Select where tenant rent transfers settle'),
          actions: methods.map((method) {
            return CupertinoActionSheetAction(
              onPressed: () {
                setState(() {
                  UserSession.setDefaultPaymentMethod(method.id);
                });
                Navigator.pop(sheetContext);
              },
              child: Text(method.summaryLabel),
            );
          }).toList(),
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(sheetContext),
            child: const Text('Cancel'),
          ),
        );
      },
    );
  }

  void _confirmSignOut() {
    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return CupertinoAlertDialog(
          title: const Text('Sign Out'),
          content: const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text('Are you sure you want to sign out of DaarPal?'),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pushAndRemoveUntil(
                  context,
                  CupertinoPageRoute(
                    builder: (_) => const OnboardingScreen(),
                  ),
                  (route) => false,
                );
              },
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = CupertinoTheme.brightnessOf(context) == Brightness.dark;
    final headingColor = kHeadingColor.resolveFrom(context);
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);
    final borderColor = kBorderColor.resolveFrom(context);
    final cardSurfaceColor = isDark ? kObsidianSurface : CupertinoColors.white;

    final int totalUnits = kDummyOwnedUnits.length;
    final int totalTenants = kDummyOwnedUnits.fold(
      0,
      (sum, u) => sum + u.tenantCount,
    );
    final double totalCollectedBhd = kDummyOwnedUnits.fold(
      0.0,
      (sum, u) => sum + u.totalRentCollectedBhd,
    );

    final String initials = widget.landlordName
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 0.5),
        ),
        middle: Text(
          'Landlord Profile',
          style: TextStyle(color: headingColor, fontWeight: FontWeight.w700),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          onPressed: _showEditProfileDialog,
          child: Text(
            'Edit',
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.w700,
              color: warmAccentColor,
            ),
          ),
        ),
      ),
      child: SizedBox.expand(
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20.0, 18.0, 20.0, 110.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(18.0),
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(18.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 62.0,
                            height: 62.0,
                            decoration: BoxDecoration(
                              color: kBurgundy,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: warmAccentColor,
                                width: 2.0,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              initials.isEmpty ? 'DP' : initials,
                              style: const TextStyle(
                                fontSize: 22.0,
                                fontWeight: FontWeight.w800,
                                color: kCream,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14.0),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.landlordName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.w800,
                                    color: headingColor,
                                  ),
                                ),
                                const SizedBox(height: 2.0),
                                Text(
                                  _displayUsername,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: secondaryText,
                                  ),
                                ),
                                const SizedBox(height: 6.0),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.5,
                                    vertical: 3.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF14532D)
                                        : const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(7.0),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        CupertinoIcons.checkmark_seal_fill,
                                        size: 12.0,
                                        color: isDark
                                            ? const Color(0xFFBBF7D0)
                                            : const Color(0xFF166534),
                                      ),
                                      const SizedBox(width: 4.0),
                                      Text(
                                        'Verified Bahrain Landlord',
                                        style: TextStyle(
                                          fontSize: 11.0,
                                          fontWeight: FontWeight.w700,
                                          color: isDark
                                              ? const Color(0xFFBBF7D0)
                                              : const Color(0xFF166534),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16.0),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10.0,
                          vertical: 12.0,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0x14ECE7CD)
                              : const Color(0x0D02111B),
                          borderRadius: BorderRadius.circular(13.0),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onOpenUnitsTab,
                                child: Column(
                                  children: [
                                    Text(
                                      '$totalUnits',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      'Properties',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              height: 28.0,
                              width: 1.0,
                              color: borderColor,
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    '$totalTenants',
                                    style: TextStyle(
                                      fontSize: 17.0,
                                      fontWeight: FontWeight.w800,
                                      color: headingColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    'Active Tenants',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: 28.0,
                              width: 1.0,
                              color: borderColor,
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: widget.onOpenPaymentsTab,
                                child: Column(
                                  children: [
                                    Text(
                                      '${totalCollectedBhd.toStringAsFixed(0)} BHD',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontWeight: FontWeight.w800,
                                        color: headingColor,
                                      ),
                                    ),
                                    const SizedBox(height: 2.0),
                                    Text(
                                      'YTD Rent',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),
                Text(
                  'Account & Contact Details',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      _ProfileInfoRow(
                        icon: CupertinoIcons.phone_fill,
                        label: 'Mobile Number',
                        value: _displayPhone,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.at,
                        label: 'Username',
                        value: _displayUsername,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      _ProfileInfoRow(
                        icon: CupertinoIcons.doc_checkmark_fill,
                        label: 'Landlord Registry ID',
                        value: UserSession.registrationNumber,
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      const _ProfileInfoRow(
                        icon: CupertinoIcons.location_solid,
                        label: 'Jurisdiction',
                        value: 'Kingdom of Bahrain (BHD)',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22.0),
                Text(
                  'Payouts & Preferences',
                  style: TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: headingColor,
                  ),
                ),
                const SizedBox(height: 10.0),
                Container(
                  decoration: BoxDecoration(
                    color: cardSurfaceColor,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(color: borderColor, width: 1.0),
                  ),
                  child: Column(
                    children: [
                      CupertinoButton(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 12.0,
                        ),
                        onPressed: _showPayoutMethodSheet,
                        child: Row(
                          children: [
                            Icon(
                              CupertinoIcons.building_2_fill,
                              size: 18.0,
                              color: warmAccentColor,
                            ),
                            const SizedBox(width: 12.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Payout Account',
                                    style: TextStyle(
                                      fontSize: 12.0,
                                      color: secondaryText,
                                    ),
                                  ),
                                  const SizedBox(height: 2.0),
                                  Text(
                                    UserSession.payoutMethod,
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w700,
                                      color: bodyColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              CupertinoIcons.chevron_right,
                              size: 16.0,
                              color: secondaryText,
                            ),
                          ],
                        ),
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 8.0,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              CupertinoIcons.bell_fill,
                              size: 18.0,
                              color: warmAccentColor,
                            ),
                            const SizedBox(width: 12.0),
                            Expanded(
                              child: Text(
                                'Auto-Ping Overdue Tenants',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                            ),
                            CupertinoSwitch(
                              value: _autoRentReminders,
                              activeTrackColor: warmAccentColor,
                              onChanged: (bool val) {
                                setState(() => _autoRentReminders = val);
                              },
                            ),
                          ],
                        ),
                      ),
                      _ProfileDivider(borderColor: borderColor),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 8.0,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              CupertinoIcons.wrench_fill,
                              size: 18.0,
                              color: warmAccentColor,
                            ),
                            const SizedBox(width: 12.0),
                            Expanded(
                              child: Text(
                                'Unit Maintenance Alerts',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                  color: bodyColor,
                                ),
                              ),
                            ),
                            CupertinoSwitch(
                              value: _maintenanceAlerts,
                              activeTrackColor: warmAccentColor,
                              onChanged: (bool val) {
                                setState(() => _maintenanceAlerts = val);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24.0),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoButton(
                    color: isDark
                        ? const Color(0xFF7F1D1D)
                        : const Color(0xFFFEE2E2),
                    borderRadius: BorderRadius.circular(kControlRadius),
                    onPressed: _confirmSignOut,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.square_arrow_left,
                          size: 18.0,
                          color: isDark
                              ? const Color(0xFFFECACA)
                              : const Color(0xFF991B1B),
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Sign Out',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? const Color(0xFFFECACA)
                                : const Color(0xFF991B1B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final bodyColor = kBodyTextColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final warmAccentColor = kWarmAccentColor.resolveFrom(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
      child: Row(
        children: [
          Icon(icon, size: 18.0, color: warmAccentColor),
          const SizedBox(width: 12.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12.0, color: secondaryText),
                ),
                const SizedBox(height: 2.0),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: bodyColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileDivider extends StatelessWidget {
  final Color borderColor;

  const _ProfileDivider({required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.5,
      margin: const EdgeInsets.symmetric(horizontal: 14.0),
      color: borderColor,
    );
  }
}