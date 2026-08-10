import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============================================================================
// MyOrderScreen — exact pixel copy of the "My Orders" design screenshot
// Sections: Header (logo strip), Back + title row,
//           Order summary card (order/amount/payment-mode/status/date),
//           Plan detail rows (Plan Id/Name/Amount/Payment/Status/Date),
//           Discount/Coupon rows, Total Payable, footer note,
//           Bottom navigation bar (Group 874.png)
// ============================================================================

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  int _selectedNavIndex = 0;

  // ── Order data (replace with real API data later) ───────────────────────
  // Everything below is dynamic — driven entirely from this model, not
  // hardcoded anywhere in the widgets.
  final Map<String, String> _order = const {
    'orderId': 'ODR003334',
    'paidAmount': '₹4000',
    'paymentMode': 'QR Code',
    'status': 'Success',
    'date': '9/29/2024',
    'planId': 'PLAN12',
    'planName': 'TFM-PREMIUM',
    'planAmount': '4000',
    'planPaymentMode': 'QR code',
    'planStatus': 'Success',
    'planDate': '9/29/2024',
    'discount': '0%',
    'coupon': '—',
    'totalPayable': '4000',
  };

  // ── Button handlers ───────────────────────────────────────────────────
  void _onBack() {
    Navigator.pop(context);
  }

  void _onNavTap(int index) {
    setState(() => _selectedNavIndex = index);

    switch (index) {
      case 0:
        Navigator.pushNamedAndRemoveUntil(
            context, '/dashboard', (route) => false);
        break;
      case 1:
        Navigator.pushNamed(context, '/matches');
        break;
      case 2:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening search...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        // TODO: navigate to Search screen
        break;
      case 3:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening inbox...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        // TODO: navigate to Inbox screen
        break;
      case 4:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Opening settings...'),
            backgroundColor: Color(0xFF3E0528),
          ),
        );
        // TODO: navigate to Settings screen
        break;
    }
  }

  void _onNotificationTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening notifications...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
  }

  void _onRewardsTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening rewards...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
  }

  void _onMenuTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening menu...'),
        backgroundColor: Color(0xFF3E0528),
      ),
    );
    // TODO: open drawer / side menu
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        // Prevents keyboard / small-screen height changes from pushing
        // the bottom nav into overflow.
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Column(
            children: [
              // ── Top header bar (Group 867.png strip) ──────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onMenuTap,
                      child: const Icon(
                        Icons.menu,
                        color: Color(0xFF4A1830),
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Image.asset(
                        'assets/Group 867.png',
                        height: 34,
                        errorBuilder: (_, __, ___) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/group_8.png',
                              width: 30,
                              height: 30,
                              errorBuilder: (_, __, ___) =>
                                  const SizedBox(width: 30, height: 30),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ShaderMask(
                                    blendMode: BlendMode.srcIn,
                                    shaderCallback: (bounds) =>
                                        const LinearGradient(
                                      colors: [
                                        Color(0xFF4A1830),
                                        Color(0xFF9C0864),
                                      ],
                                    ).createShader(bounds),
                                    child: const Text(
                                      'TRUE FRIEND',
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                        letterSpacing: 0.3,
                                      ),
                                    ),
                                  ),
                                  const Text(
                                    'MATRIMONY',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF9C0864),
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: _onRewardsTap,
                      child: const Icon(
                        Icons.workspace_premium_outlined,
                        color: Color(0xFFB8860B),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    GestureDetector(
                      onTap: _onNotificationTap,
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: Color(0xFF9C0864),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Back + title row ───────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 4, 16, 10),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: _onBack,
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.arrow_back,
                          color: Color(0xFF2B2B2B),
                          size: 22,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: Text(
                        'My Orders',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2B2B2B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Scrollable content ─────────────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Order summary card ─────────────────────────────
                      // NEW: subtle maroon-pink gradient header strip +
                      // receipt icon so this card reads as a real order
                      // summary, not a plain list of rows.
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F1EC),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF9C0864).withOpacity(0.08),
                              blurRadius: 14,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  topRight: Radius.circular(16),
                                ),
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF3E0528),
                                    Color(0xFF9C0864),
                                  ],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.receipt_long,
                                      color: Colors.white, size: 18),
                                  SizedBox(width: 8),
                                  Text(
                                    'Order Summary',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(16, 16, 16, 16),
                              child: Column(
                                children: [
                                  _SummaryRow(
                                      label: 'order',
                                      value: _order['orderId']!),
                                  const SizedBox(height: 14),
                                  _SummaryRow(
                                      label: 'Paid Amount',
                                      value: _order['paidAmount']!),
                                  const SizedBox(height: 14),
                                  _SummaryRow(
                                      label: 'Mode of Payment',
                                      value: _order['paymentMode']!),
                                  const SizedBox(height: 14),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Status',
                                        style: TextStyle(
                                          fontSize: 13.5,
                                          color: Color(0xFF8A7A6E),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      _StatusBadge(label: _order['status']!),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  _SummaryRow(
                                      label: 'Date', value: _order['date']!),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // ── Plan detail card ────────────────────────────────
                      // NEW: wrapped plan-detail rows + discount/coupon +
                      // total-payable in a white elevated card so the page
                      // has clear visual sections instead of a flat list.
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: const Color(0xFFEDEDED),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.workspace_premium_outlined,
                                    color: Color(0xFF9C0864), size: 17),
                                SizedBox(width: 7),
                                Text(
                                  'Plan Details',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF2B2B2B),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            _DetailRow(
                                label: 'Plan Id', value: _order['planId']!),
                            const SizedBox(height: 16),
                            _DetailRow(
                                label: 'Name', value: _order['planName']!),
                            const SizedBox(height: 16),
                            _DetailRow(
                                label: 'Plan Amount',
                                value: _order['planAmount']!),
                            const SizedBox(height: 16),
                            _DetailRow(
                                label: 'Mode of Payment',
                                value: _order['planPaymentMode']!),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Status',
                                  style: TextStyle(
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF2B2B2B),
                                  ),
                                ),
                                _StatusBadge(label: _order['planStatus']!),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _DetailRow(
                                label: 'Dote', value: _order['planDate']!),
                            const SizedBox(height: 18),

                            const Divider(
                              height: 1,
                              thickness: 1,
                              color: Color(0xFFE5E5E5),
                            ),
                            const SizedBox(height: 14),

                            // ── Discount / Coupon rows ──────────────────
                            _PlainRow(
                                label: 'Discount (if any)',
                                value: _order['discount']!),
                            const SizedBox(height: 8),
                            _PlainRow(
                                label: 'Coupon (if any)',
                                value: _order['coupon']!),
                            const SizedBox(height: 14),

                            const Divider(
                              height: 1,
                              thickness: 1,
                              color: Color(0xFFE5E5E5),
                            ),
                            const SizedBox(height: 14),

                            // ── Total Payable — highlighted pill ────────
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFDF1F8),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color:
                                      const Color(0xFF9C0864).withOpacity(0.2),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Total Payable',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF2B2B2B),
                                    ),
                                  ),
                                  Text(
                                    '₹${_order['totalPayable']!}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF9C0864),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // ── Footer note ──────────────────────────────────────
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F7F7),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Icon(Icons.info_outline,
                                size: 13, color: Color(0xFFB7AFA9)),
                            SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'Note: Orders marked as pending are still awaiting '
                                'the payment.',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: Color(0xFFB7AFA9),
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Bottom navigation bar (Group 874.png) ─────────────────
              _BottomNavBar(
                selectedIndex: _selectedNavIndex,
                onTap: _onNavTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Order-summary card row (label left, value right, muted style) ─────────
class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            color: Color(0xFF8A7A6E),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13.5,
            color: Color(0xFF6B5B4F),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ── Plan-detail row (bold label left, value right) ─────────────────────────
class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2B2B2B),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF4A4A4A),
          ),
        ),
      ],
    );
  }
}

// ── Plain row (Discount / Coupon — light label, right-aligned value) ──────
class _PlainRow extends StatelessWidget {
  final String label;
  final String value;

  const _PlainRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13.5,
            color: Color(0xFF6B6B6B),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13.5,
            color: Color(0xFF6B6B6B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ── Green "Success" status pill ─────────────────────────────────────────────
class _StatusBadge extends StatelessWidget {
  final String label;

  const _StatusBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    final isSuccess = label.toLowerCase() == 'success';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: isSuccess
            ? const Color(0xFF3FB35B)
            : const Color(0xFFE0A93F),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: (isSuccess
                    ? const Color(0xFF3FB35B)
                    : const Color(0xFFE0A93F))
                .withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSuccess ? Icons.check_circle : Icons.access_time,
            size: 12,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Bottom navigation bar — uses Group 874.png as the background strip ────
class _BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _BottomNavBar({required this.selectedIndex, required this.onTap});

  static const List<_NavItem> _items = [
    _NavItem(icon: Icons.home_filled, label: 'Home'),
    _NavItem(icon: Icons.favorite, label: 'Matches'),
    _NavItem(icon: Icons.search, label: 'Search'),
    _NavItem(icon: Icons.mail_outline, label: 'Inbox'),
    _NavItem(icon: Icons.settings_outlined, label: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/Group 874.png'),
          fit: BoxFit.cover,
        ),
      ),
      // Fixed, slightly reduced height + tighter padding so the icon +
      // label combo never exceeds the available vertical space (this was
      // the source of the "BOTTOM OVERFLOWED BY x PIXELS" error).
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: List.generate(_items.length, (index) {
            final item = _items[index];
            final isSelected = index == selectedIndex;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF3E0528),
                                  Color(0xFF9C0864),
                                ],
                              )
                            : null,
                        color: isSelected ? null : Colors.transparent,
                      ),
                      child: Icon(
                        item.icon,
                        size: 19,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF9C0864),
                      ),
                    ),
                    const SizedBox(height: 2),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? const Color(0xFF7A1854)
                              : const Color(0xFF999999),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}