import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class PaymentHistoryScreen extends StatefulWidget {
  const PaymentHistoryScreen({super.key});
  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen> {
  int _selectedTab = 0;
  final List<String> _tabs = ['Electric', 'Water', 'Mobile', 'Internet', 'Gas'];

  // Datos por categoría
  final Map<int, List<_PaymentItem>> _allData = {
    0: [ // Electric
      _PaymentItem('May', '24 May 2024', true, '\$480.00', Icons.bolt_rounded),
      _PaymentItem('April', '18 April 2024', true, '\$480.00', Icons.bolt_rounded),
      _PaymentItem('March', '12 March 2024', false, '\$480.00', Icons.warning_amber_rounded),
      _PaymentItem('February', '15 February 2024', true, '\$480.00', Icons.bolt_rounded),
      _PaymentItem('January', '10 January 2024', true, '\$480.00', Icons.bolt_rounded),
      _PaymentItem('December', '20 December 2023', true, '\$480.00', Icons.bolt_rounded),
      _PaymentItem('November', '14 November 2023', true, '\$480.00', Icons.bolt_rounded),
      _PaymentItem('October', '22 October 2023', true, '\$480.00', Icons.bolt_rounded),
    ],
    1: [ // Water
      _PaymentItem('May', '28 May 2024', true, '\$95.00', Icons.water_drop_rounded),
      _PaymentItem('April', '25 April 2024', true, '\$95.00', Icons.water_drop_rounded),
      _PaymentItem('March', '26 March 2024', true, '\$102.50', Icons.water_drop_rounded),
      _PaymentItem('February', '22 February 2024', false, '\$95.00', Icons.warning_amber_rounded),
      _PaymentItem('January', '20 January 2024', true, '\$95.00', Icons.water_drop_rounded),
      _PaymentItem('December', '18 December 2023', true, '\$88.00', Icons.water_drop_rounded),
    ],
    2: [ // Mobile
      _PaymentItem('May', '1 May 2024', true, '\$35.00', Icons.smartphone_rounded),
      _PaymentItem('April', '1 April 2024', true, '\$35.00', Icons.smartphone_rounded),
      _PaymentItem('March', '1 March 2024', true, '\$35.00', Icons.smartphone_rounded),
      _PaymentItem('February', '1 February 2024', false, '\$35.00', Icons.warning_amber_rounded),
      _PaymentItem('January', '1 January 2024', true, '\$35.00', Icons.smartphone_rounded),
    ],
    3: [ // Internet
      _PaymentItem('May', '5 May 2024', true, '\$65.00', Icons.wifi_rounded),
      _PaymentItem('April', '5 April 2024', true, '\$65.00', Icons.wifi_rounded),
      _PaymentItem('March', '5 March 2024', true, '\$65.00', Icons.wifi_rounded),
      _PaymentItem('February', '5 February 2024', true, '\$65.00', Icons.wifi_rounded),
    ],
    4: [ // Gas
      _PaymentItem('May', '10 May 2024', true, '\$55.00', Icons.local_fire_department_rounded),
      _PaymentItem('April', '10 April 2024', false, '\$55.00', Icons.warning_amber_rounded),
      _PaymentItem('March', '10 March 2024', true, '\$55.00', Icons.local_fire_department_rounded),
    ],
  };

  List<_PaymentItem> get _currentPayments => _allData[_selectedTab] ?? [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPage,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Payment history',
            style: TextStyle(color: AppColors.textDark, fontSize: 20, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          // Tabs
          SizedBox(
            height: 56,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: _tabs.length,
              itemBuilder: (_, i) {
                final active = i == _selectedTab;
                return GestureDetector(
                  onTap: () => setState(() => _selectedTab = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 6),
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : AppColors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: active ? null : Border.all(color: Colors.grey[300]!),
                    ),
                    child: Text(
                      _tabs[i],
                      style: TextStyle(
                        color: active ? AppColors.white : Colors.grey[600],
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Stats bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                _statChip(
                  '${_currentPayments.where((p) => p.success).length} pagos exitosos',
                  AppColors.primary.withOpacity(0.1),
                  AppColors.primary,
                ),
                const SizedBox(width: 8),
                _statChip(
                  '${_currentPayments.where((p) => !p.success).length} fallidos',
                  AppColors.danger.withOpacity(0.1),
                  AppColors.danger,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // List
          Expanded(
            child: _currentPayments.isEmpty
                ? const Center(
                    child: Text('No hay pagos registrados',
                        style: TextStyle(color: AppColors.textMuted, fontSize: 16)))
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    itemCount: _currentPayments.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) => _buildPaymentCard(_currentPayments[i]),
                  ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _statChip(String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildPaymentCard(_PaymentItem item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.bgLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              border: Border.all(
                  color: item.success ? Colors.grey[200]! : AppColors.danger.withOpacity(0.3),
                  width: 1.5),
            ),
            child: Icon(item.icon,
                color: item.success ? AppColors.primary : AppColors.danger, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.month,
                    style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text(item.date,
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                const SizedBox(height: 2),
                Text(
                  item.success ? 'Successfully' : 'Unsuccessfully',
                  style: TextStyle(
                    color: item.success ? AppColors.primary : AppColors.danger,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Text(item.amount,
              style: const TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 72 + MediaQuery.of(context).padding.bottom,
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, -4))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _navItem(Icons.home_rounded, 'Home'),
          _navItem(Icons.search_rounded, 'Search'),
          _navItem(Icons.mail_outline_rounded, 'Mail'),
          _navItemActive(Icons.settings_outlined, 'Settings'),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.textMuted, size: 22),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _navItemActive(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(30)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.white, size: 18),
          const SizedBox(width: 5),
          Text(label, style: const TextStyle(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _PaymentItem {
  final String month;
  final String date;
  final bool success;
  final String amount;
  final IconData icon;
  const _PaymentItem(this.month, this.date, this.success, this.amount, this.icon);
}
