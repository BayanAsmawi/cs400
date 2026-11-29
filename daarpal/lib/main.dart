import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

const Color kCream = Color.fromARGB(255, 236, 231, 205); 
const Color kBurgundy = Color.fromARGB(255, 122, 50, 62); 
const Color kCoralRose = Color.fromARGB(255, 237, 107, 134); 
const Color kAmberGold = Color(0xFFFFB14B); 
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


class UserSession {
  static String? registeredFullName;
  static String? registeredUsername;
  static String? registeredPhone;
}

enum UserRole { landlord, tenant, merchant }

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

  bool get isPaid =>
      status == RentPaymentStatus.paidOnTime ||
      status == RentPaymentStatus.paidLate;
}

enum OfferCategory { ac, plumbing, cleaning, electrical }

class MaintenanceOffer {
  final String title;
  final String providerName;
  final String subtitle;
  final String discountBadge;
  final double rating;
  final OfferCategory category;
  final IconData icon;

  const MaintenanceOffer({
    required this.title,
    required this.providerName,
    required this.subtitle,
    required this.discountBadge,
    required this.rating,
    required this.category,
    required this.icon,
  });
}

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
    subtitle: 'Split & central duct tune-up',
    discountBadge: '25% OFF',
    rating: 4.9,
    category: OfferCategory.ac,
    icon: CupertinoIcons.snow,
  ),
  MaintenanceOffer(
    title: 'Plumbing',
    providerName: 'Bahrain Pipe & Flow',
    subtitle: 'Leak repair & heater check',
    discountBadge: '15 BHD',
    rating: 4.7,
    category: OfferCategory.plumbing,
    icon: CupertinoIcons.wrench_fill,
  ),
  MaintenanceOffer(
    title: 'Cleaning',
    providerName: 'Pearl Shine Home Care',
    subtitle: 'Move-in deep sanitization',
    discountBadge: '20% OFF',
    rating: 4.8,
    category: OfferCategory.cleaning,
    icon: CupertinoIcons.sparkles,
  ),
  MaintenanceOffer(
    title: 'AC Deep Wash',
    providerName: 'CoolAir Seef',
    subtitle: 'Coil flush & filter replacement',
    discountBadge: '30% OFF',
    rating: 4.6,
    category: OfferCategory.ac,
    icon: CupertinoIcons.snow,
  ),
  MaintenanceOffer(
    title: 'Electrical',
    providerName: 'VoltSafe Bahrain',
    subtitle: 'Breaker panel & socket safety',
    discountBadge: '10 BHD',
    rating: 4.9,
    category: OfferCategory.electrical,
    icon: CupertinoIcons.bolt_fill,
  ),
  MaintenanceOffer(
    title: 'Steam Sofa & Rug',
    providerName: 'FreshNest Services',
    subtitle: 'Odor & stain removal treatment',
    discountBadge: '15% OFF',
    rating: 4.5,
    category: OfferCategory.cleaning,
    icon: CupertinoIcons.sparkles,
  ),
];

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
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Claim Offer'),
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
                      color: kHeadingColor.resolveFrom(context),
                    ),
                  ),
                  const SizedBox(height: 12.0),
                  Text(
                    "To be the GCC's trusted home for renting, where every on-time rent payment builds value for the tenant, the landlord and the neighborhood.",
                    style: TextStyle(
                      fontSize: 16.0,
                      height: 1.4,
                      color: kSecondaryTextColor.resolveFrom(context),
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
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.textInputAction,
    this.autocorrect = true,
    this.suffix,
    this.onSubmitted,
  });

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
          if (suffix != null) suffix!,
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

    if (_selectedRole == UserRole.landlord) {
      Navigator.pushAndRemoveUntil(
        context,
        CupertinoPageRoute(
          builder: (_) => LandlordDashboardPage(landlordName: actualName),
        ),
        (route) => false,
      );
    }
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

    final actualName = UserSession.registeredFullName ?? 'Alex';

    Navigator.pushAndRemoveUntil(
      context,
      CupertinoPageRoute(
        builder: (_) => LandlordDashboardPage(landlordName: actualName),
      ),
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

  @override
  Widget build(BuildContext context) {
    final bgColor = kAppBackgroundColor.resolveFrom(context);
    final List<Widget> pages = [
      LandlordHomeTab(
        landlordName: widget.landlordName,
        onOpenOffersTab: () => setState(() => _currentIndex = 1),
      ),
      const MaintenanceOffersTab(),
      const _PlaceholderLandlordTab(
        title: 'Units',
        subtitle: 'Manage your properties & occupancy',
        icon: CupertinoIcons.building_2_fill,
      ),
      const _PlaceholderLandlordTab(
        title: 'Payments',
        subtitle: 'Track monthly rent & BHD payouts',
        icon: CupertinoIcons.creditcard_fill,
      ),
      _PlaceholderLandlordTab(
        title: 'Profile',
        subtitle: 'Signed in as ${widget.landlordName}',
        icon: CupertinoIcons.person_fill,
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
            left: 14.0,
            right: 14.0,
            bottom: 0.0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: _IosGlassTabBar(
                  currentIndex: _currentIndex,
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

class _IosGlassTabBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _IosGlassTabBar({
    required this.currentIndex,
    required this.onTap,
  });

  static const List<({String label, IconData icon, IconData activeIcon})>
      _items = [
    (
      label: 'Home',
      icon: CupertinoIcons.house,
      activeIcon: CupertinoIcons.house_fill,
    ),
    (
      label: 'Offers',
      icon: CupertinoIcons.wrench,
      activeIcon: CupertinoIcons.wrench_fill,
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
      label: 'Profile',
      icon: CupertinoIcons.person,
      activeIcon: CupertinoIcons.person_fill,
    ),
  ];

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
            padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 6.0),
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
              children: List.generate(_items.length, (index) {
                final item = _items[index];
                final isSelected = index == currentIndex;

                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onTap(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      margin: const EdgeInsets.symmetric(horizontal: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? activeAccentColor.withValues(
                                alpha: isDark ? 0.24 : 0.22,
                              )
                            : const Color(0x00000000),
                        borderRadius: BorderRadius.circular(22.0),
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
                            size: 19.0,
                            color: isSelected ? activeAccentColor : inactiveColor,
                          ),
                          const SizedBox(height: 2.0),
                          Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10.5,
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
                              separatorBuilder: (_, __) => Container(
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
                          onPressed: () => _showOfferDetailsDialog(context, offer),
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
    );
  }
}

class _PlaceholderLandlordTab extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _PlaceholderLandlordTab({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final headingColor = kHeadingColor.resolveFrom(context);
    final secondaryText = kSecondaryTextColor.resolveFrom(context);
    final accentColor = kWarmAccentColor.resolveFrom(context);

    return CupertinoPageScaffold(
      backgroundColor: kAppBackgroundColor,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: kAppBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color: kBorderColor.resolveFrom(context),
            width: 0.5,
          ),
        ),
        middle: Text(title, style: TextStyle(color: headingColor)),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 44.0, color: accentColor),
              const SizedBox(height: 12.0),
              Text(
                title,
                style: TextStyle(
                  fontSize: 22.0,
                  fontWeight: FontWeight.bold,
                  color: headingColor,
                ),
              ),
              const SizedBox(height: 6.0),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.0, color: secondaryText),
              ),
            ],
          ),
        ),
      ),
    );
  }
}