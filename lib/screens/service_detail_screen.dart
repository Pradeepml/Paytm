import 'package:flutter/material.dart';
import '../screens/balance_history_screen.dart';

class ServiceDetailScreen extends StatefulWidget {
  final String type;

  const ServiceDetailScreen({super.key, required this.type});

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  final Map<String, TextEditingController> _controllers = {};

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  _ServiceDetailData get _data => _serviceData(widget.type);

  TextEditingController _getController(String key) {
    return _controllers.putIfAbsent(key, () => TextEditingController());
  }

  void _handlePrimaryAction() {
    if (widget.type == ServiceTypes.transactionHistory) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const BalanceHistoryScreen()),
      );
      return;
    }

    if (widget.type == ServiceTypes.creditScore) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Credit score refreshed'),
          backgroundColor: _data.color,
        ),
      );
      return;
    }

    final hasMissingRequired = _data.fields
        .where((field) => field.isRequired)
        .any((field) => _getController(field.key).text.trim().isEmpty);

    if (hasMissingRequired) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_data.primaryActionLabel} started'),
        backgroundColor: _data.color,
      ),
    );
  }

  void _handleSecondaryAction() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('${_data.title} - Details'),
        content: Text(_data.secondaryInfo),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _data;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: data.color,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(data.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(data),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.type == ServiceTypes.creditScore) ...[
                    _buildCreditScoreCard(data),
                    const SizedBox(height: 20),
                  ],
                  _buildSectionTitle('How it works'),
                  const SizedBox(height: 8),
                  _buildBulletList(data.steps),
                  const SizedBox(height: 20),
                  _buildSectionTitle('What you get'),
                  const SizedBox(height: 8),
                  _buildBulletList(data.benefits),
                  const SizedBox(height: 20),
                  if (data.fields.isNotEmpty) ...[
                    _buildSectionTitle('Quick start'),
                    const SizedBox(height: 12),
                    _buildFields(data.fields),
                    const SizedBox(height: 20),
                  ],
                  _buildActionButtons(data),
                  const SizedBox(height: 16),
                  _buildNoteCard(data.note),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(_ServiceDetailData data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: data.color,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(data.icon, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.subtitle,
                  style: TextStyle(
                    // ignore: deprecated_member_use
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildCreditScoreCard(_ServiceDetailData data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        // ignore: deprecated_member_use
        border: Border.all(color: data.color.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: data.color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '760',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: data.color,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Excellent score',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: data.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Range 300 - 900',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),
                Text(
                  'Last updated: Today',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletList(List<String> items) {
    return Column(
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(fontSize: 16)),
                  Expanded(
                    child: Text(
                      item,
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildFields(List<_ServiceField> fields) {
    return Column(
      children: fields
          .map(
            (field) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: TextField(
                controller: _getController(field.key),
                keyboardType: field.keyboardType,
                textCapitalization: field.textCapitalization,
                decoration: InputDecoration(
                  labelText: field.label,
                  hintText: field.hint,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildActionButtons(_ServiceDetailData data) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _handleSecondaryAction,
            style: OutlinedButton.styleFrom(
              foregroundColor: data.color,
              side: BorderSide(color: data.color),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(data.secondaryActionLabel),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: _handlePrimaryAction,
            style: ElevatedButton.styleFrom(
              backgroundColor: data.color,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(data.primaryActionLabel),
          ),
        ),
      ],
    );
  }

  Widget _buildNoteCard(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceTypes {
  static const String creditScore = 'credit_score';
  static const String referEarn = 'refer_earn';
  static const String saveGold = 'save_gold';
  static const String receiveMoney = 'receive_money';
  static const String cashbackOffers = 'cashback_offers';
  static const String transactionHistory = 'transaction_history';
}

class _ServiceField {
  final String key;
  final String label;
  final String hint;
  final bool isRequired;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;

  const _ServiceField({
    required this.key,
    required this.label,
    required this.hint,
    this.isRequired = true,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
  });
}

class _ServiceDetailData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<String> steps;
  final List<String> benefits;
  final List<_ServiceField> fields;
  final String primaryActionLabel;
  final String secondaryActionLabel;
  final String secondaryInfo;
  final String note;

  const _ServiceDetailData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.steps,
    required this.benefits,
    required this.fields,
    required this.primaryActionLabel,
    required this.secondaryActionLabel,
    required this.secondaryInfo,
    required this.note,
  });
}

_ServiceDetailData _serviceData(String type) {
  switch (type) {
    case ServiceTypes.creditScore:
      return const _ServiceDetailData(
        title: 'Credit Score',
        subtitle: 'Check score with soft enquiry in minutes',
        icon: Icons.show_chart,
        color: Colors.deepPurple,
        steps: [
          'Enter your full name and PAN details',
          'Verify mobile number with OTP',
          'View score, summary, and credit tips',
        ],
        benefits: [
          'No impact on your credit score',
          'Monthly refresh reminders',
          'Personalized improvement actions',
        ],
        fields: [
          _ServiceField(
            key: 'full_name',
            label: 'Full Name',
            hint: 'As per PAN card',
            isRequired: false,
            textCapitalization: TextCapitalization.words,
          ),
          _ServiceField(
            key: 'pan',
            label: 'PAN Number',
            hint: 'ABCDE1234F',
            isRequired: false,
            textCapitalization: TextCapitalization.characters,
          ),
          _ServiceField(
            key: 'mobile',
            label: 'Mobile Number',
            hint: '10-digit mobile number',
            isRequired: false,
            keyboardType: TextInputType.phone,
          ),
        ],
        primaryActionLabel: 'Check Score',
        secondaryActionLabel: 'Why we ask',
        secondaryInfo:
            'We need your PAN and mobile number to verify identity and fetch your credit profile securely.',
        note: 'Free score check available once every 30 days.',
      );
    case ServiceTypes.referEarn:
      return const _ServiceDetailData(
        title: 'Refer & Earn',
        subtitle: 'Invite friends and earn rewards',
        icon: Icons.card_giftcard,
        color: Colors.green,
        steps: [
          'Share your referral code or link',
          'Friend completes first transaction',
          'You receive cashback or reward points',
        ],
        benefits: [
          'Earn up to INR 500 per referral',
          'Track referral status in real time',
          'Bonuses for milestone referrals',
        ],
        fields: [
          _ServiceField(
            key: 'invite_mobile',
            label: 'Friend Mobile Number',
            hint: 'Enter number to send invite',
            keyboardType: TextInputType.phone,
          ),
        ],
        primaryActionLabel: 'Send Invite',
        secondaryActionLabel: 'View rules',
        secondaryInfo:
            'Rewards credited after the friend completes their first payment within 7 days.',
        note: 'Invite limit: 20 per month.',
      );
    case ServiceTypes.saveGold:
      return const _ServiceDetailData(
        title: 'Save in Gold',
        subtitle: 'Start saving with daily gold purchases',
        icon: Icons.savings,
        color: Colors.amber,
        steps: [
          'Choose a daily or one-time amount',
          'Gold is stored safely in your vault',
          'Sell or redeem anytime at live rates',
        ],
        benefits: [
          'Start from INR 10',
          'Secure vault with 24x7 access',
          'Instant sell to wallet balance',
        ],
        fields: [
          _ServiceField(
            key: 'gold_amount',
            label: 'Amount to Save',
            hint: 'Minimum INR 10',
            keyboardType: TextInputType.number,
          ),
          _ServiceField(
            key: 'frequency',
            label: 'Frequency',
            hint: 'Daily / Weekly / One-time',
          ),
        ],
        primaryActionLabel: 'Start Saving',
        secondaryActionLabel: 'Live rates',
        secondaryInfo:
            'Rates are updated every few minutes. Selling incurs a small spread.',
        note: 'Gold in vault is insured by partner bank.',
      );
    case ServiceTypes.receiveMoney:
      return const _ServiceDetailData(
        title: 'Receive Money',
        subtitle: 'Collect payments securely',
        icon: Icons.call_received,
        color: Colors.blue,
        steps: [
          'Generate your UPI QR and UPI ID',
          'Share the QR with payer',
          'Get instant confirmation in app',
        ],
        benefits: [
          'No extra charges for UPI receive',
          'Instant notifications',
          'Shareable QR for fast collection',
        ],
        fields: [
          _ServiceField(key: 'upi_id', label: 'UPI ID', hint: 'yourname@bank'),
          _ServiceField(
            key: 'amount_request',
            label: 'Request Amount (Optional)',
            hint: 'Enter amount to request',
            isRequired: false,
            keyboardType: TextInputType.number,
          ),
        ],
        primaryActionLabel: 'Create Request',
        secondaryActionLabel: 'View QR',
        secondaryInfo:
            'Share your QR to receive money instantly from any UPI app.',
        note: 'Keep your UPI PIN private. Never share it with anyone.',
      );
    case ServiceTypes.cashbackOffers:
      return const _ServiceDetailData(
        title: 'Cashback & Offers',
        subtitle: 'Find the best rewards for your payments',
        icon: Icons.local_offer,
        color: Colors.red,
        steps: [
          'Browse active offers and categories',
          'Activate the offer before payment',
          'Cashback credits after transaction',
        ],
        benefits: [
          'New offers added every week',
          'Stackable rewards on select bills',
          'Track redemption history easily',
        ],
        fields: [
          _ServiceField(
            key: 'offer_category',
            label: 'Offer Category',
            hint: 'Recharge / Bills / Shopping',
            isRequired: false,
          ),
        ],
        primaryActionLabel: 'View Offers',
        secondaryActionLabel: 'How it works',
        secondaryInfo:
            'Activate an offer before payment to be eligible for cashback. TnC apply.',
        note: 'Cashback credits within 24 hours of successful payment.',
      );
    case ServiceTypes.transactionHistory:
    default:
      return const _ServiceDetailData(
        title: 'Transaction History',
        subtitle: 'Track all payments and settlements',
        icon: Icons.history,
        color: Colors.teal,
        steps: [
          'View recent transactions by month',
          'Search by name or reference ID',
          'Download statements for records',
        ],
        benefits: [
          'Export summaries as PDF/CSV',
          'Quick dispute reporting',
          'Filters for status and category',
        ],
        fields: [
          _ServiceField(
            key: 'search',
            label: 'Search',
            hint: 'Name or reference ID',
            isRequired: false,
          ),
        ],
        primaryActionLabel: 'Open History',
        secondaryActionLabel: 'Download help',
        secondaryInfo: 'Download monthly statements from the history screen.',
        note: 'History shows last 12 months by default.',
      );
  }
}
