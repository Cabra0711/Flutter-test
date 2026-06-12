import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/credit_card_widget.dart';
import 'credit_card_screen.dart';
import 'payment_history_screen.dart';
import 'deposit_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<_QuickService> _services = [
    _QuickService(Icons.account_balance_wallet_rounded, 'Account',
        AppColors.primary, const Color(0xFFEEF0FF)),
    _QuickService(Icons.compare_arrows_rounded, 'Transfer',
        const Color(0xFF00BFA5), const Color(0xFFE0F7F4)),
    _QuickService(Icons.atm_rounded, 'Withdraw',
        const Color(0xFFFFA500), const Color(0xFFFFF3E0)),
    _QuickService(Icons.smartphone_rounded, 'Mobile prepaid',
        const Color(0xFF4CAF50), const Color(0xFFE8F5E9)),
    _QuickService(Icons.receipt_long_rounded, 'Pay the bill',
        const Color(0xFF9C27B0), const Color(0xFFF3E5F5)),
    _QuickService(Icons.savings_rounded, 'Save online',
        const Color(0xFF00BFA5), const Color(0xFFE0F7F4)),
    _QuickService(Icons.credit_card_rounded, 'Credit card',
        const Color(0xFFEF4444), const Color(0xFFFFEBEE)),
    _QuickService(Icons.bar_chart_rounded, 'Transaction report',
        AppColors.primary, const Color(0xFFEEF0FF)),
    _QuickService(Icons.person_pin_rounded, 'Beneficiary',
        const Color(0xFFB5A642), const Color(0xFFFFFDE7)),
  ];

  void _onServiceTap(String label) {
    switch (label) {
      case 'Credit card':
        Navigator.push(context, MaterialPageRoute(builder: (_) => const CreditCardScreen()));
        break;
      case 'Pay the bill':
        Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentHistoryScreen()));
        break;
      case 'Account':
      case 'Transfer':
      case 'Withdraw':
        Navigator.push(context, MaterialPageRoute(builder: (_) => const DepositScreen()));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const CreditCardScreen())),
                    child: const CreditCardWidget(holderName: 'John Smith', showBalance: true),
                  ),
                  const SizedBox(height: 28),
                  _buildSectionHeader('Quick Services', 'View all', () {}),
                  const SizedBox(height: 12),
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.95,
                    children: _services.map((s) => _buildServiceItem(s)).toList(),
                  ),
                  const SizedBox(height: 28),
                  _buildSectionHeader('Recent Activity', 'See all', () {}),
                  const SizedBox(height: 12),
                  _buildActivityItem(
                    icon: Icons.shopping_cart_rounded,
                    bgColor: const Color(0xFFEEF0FF),
                    iconColor: AppColors.primary,
                    title: 'Amazon Marketplace',
                    subtitle: 'Today, 10:45 AM',
                    amount: '-\$84.50',
                    isNegative: true,
                  ),
                  const SizedBox(height: 10),
                  _buildActivityItem(
                    icon: Icons.trending_up_rounded,
                    bgColor: const Color(0xFFE8F5E9),
                    iconColor: AppColors.success,
                    title: 'Dividend Payment',
                    subtitle: 'Yesterday, 04:20 PM',
                    amount: '+\$12.00',
                    isNegative: false,
                  ),
                  const SizedBox(height: 10),
                  _buildActivityItem(
                    icon: Icons.restaurant_rounded,
                    bgColor: const Color(0xFFFFF3E0),
                    iconColor: const Color(0xFFFFA500),
                    title: 'The Grand Dining',
                    subtitle: '2 days ago, 08:00 PM',
                    amount: '-\$42.00',
                    isNegative: true,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: AppColors.primary,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 20, right: 20, bottom: 20,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: AppColors.white.withOpacity(0.2),
            child: ClipOval(
              child: Image.network(
                'https://i.pravatar.cc/100?img=68',
                width: 52, height: 52, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.person, color: AppColors.white, size: 28),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Welcome back,',
                    style: TextStyle(color: AppColors.white.withOpacity(0.75), fontSize: 13)),
                const Text('Hi, John Smith',
                    style: TextStyle(color: AppColors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Stack(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.18),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_outlined, color: AppColors.white, size: 22),
              ),
              Positioned(
                right: 8, top: 8,
                child: Container(
                  width: 16, height: 16,
                  decoration: const BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
                  child: const Center(
                    child: Text('3', style: TextStyle(color: AppColors.white, fontSize: 9, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: AppColors.textDark, fontSize: 18, fontWeight: FontWeight.bold)),
        TextButton(
          onPressed: onTap,
          child: Text(action, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildServiceItem(_QuickService service) {
    return GestureDetector(
      onTap: () => _onServiceTap(service.label),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 3))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(color: service.bgColor, borderRadius: BorderRadius.circular(14)),
              child: Icon(service.icon, color: service.color, size: 26),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                service.label,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: const TextStyle(color: AppColors.textDark, fontSize: 11, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem({
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String amount,
    required bool isNegative,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
              ],
            ),
          ),
          Text(amount,
              style: TextStyle(
                  color: isNegative ? AppColors.danger : AppColors.success,
                  fontWeight: FontWeight.bold,
                  fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = [
      _NavItem(Icons.home_rounded, 'Home'),
      _NavItem(Icons.search_rounded, 'Search'),
      _NavItem(Icons.mail_outline_rounded, 'Mail'),
      _NavItem(Icons.settings_outlined, 'Settings'),
    ];

    return Container(
      height: 72 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, -4))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(items.length, (i) {
          final active = i == _currentIndex;
          return GestureDetector(
            onTap: () {
              setState(() => _currentIndex = i);
              if (i == 3) {
                // Settings → logout
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (_) => false,
                );
              }
            },
            behavior: HitTestBehavior.opaque,
            child: active
                ? Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(items[i].icon, color: AppColors.white, size: 18),
                        const SizedBox(width: 5),
                        Text(items[i].label,
                            style: const TextStyle(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(items[i].icon, color: AppColors.textMuted, size: 22),
                        const SizedBox(height: 2),
                        Text(items[i].label,
                            style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
                      ],
                    ),
                  ),
          );
        }),
      ),
    );
  }
}

class _QuickService {
  final IconData icon;
  final String label;
  final Color color;
  final Color bgColor;
  const _QuickService(this.icon, this.label, this.color, this.bgColor);
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem(this.icon, this.label);
}
