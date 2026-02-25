import 'package:flutter/material.dart';

/// Generic Recharge and Bill Payment Screen
class RechargeBillScreen extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String
  type; // 'mobile', 'fastag', 'electricity', 'loan', 'dth', 'credit_card'

  const RechargeBillScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.type,
  });

  @override
  State<RechargeBillScreen> createState() => _RechargeBillScreenState();
}

class _RechargeBillScreenState extends State<RechargeBillScreen> {
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  String? selectedOperator;

  List<String> get operators {
    switch (widget.type) {
      case 'mobile':
        return ['Airtel', 'Jio', 'Vi (Vodafone Idea)', 'BSNL', 'MTNL'];
      case 'dth':
        return [
          'Tata Play',
          'Airtel Digital TV',
          'Dish TV',
          'Sun Direct',
          'd2h',
        ];
      case 'electricity':
        return ['BESCOM', 'MSEDCL', 'TNEB', 'WBSEDCL', 'BSES', 'Tata Power'];
      case 'fastag':
        return ['ICICI Bank', 'HDFC Bank', 'Paytm', 'Axis Bank', 'SBI'];
      case 'credit_card':
        return ['HDFC Bank', 'ICICI Bank', 'SBI Card', 'Axis Bank', 'Kotak'];
      case 'loan':
        return ['Home Loan', 'Car Loan', 'Personal Loan', 'Education Loan'];
      default:
        return [];
    }
  }

  String get numberLabel {
    switch (widget.type) {
      case 'mobile':
        return 'Mobile Number';
      case 'dth':
        return 'Subscriber ID';
      case 'electricity':
        return 'Consumer Number';
      case 'fastag':
        return 'Vehicle Number';
      case 'credit_card':
        return 'Card Number';
      case 'loan':
        return 'Loan Account Number';
      default:
        return 'Number';
    }
  }

  void _proceedToPay() {
    if (_numberController.text.isEmpty ||
        _amountController.text.isEmpty ||
        selectedOperator == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: widget.color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(widget.icon, color: widget.color, size: 48),
            ),
            const SizedBox(height: 16),
            Text(
              'Payment Successful!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: widget.color,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '₹${_amountController.text}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '$selectedOperator - ${_numberController.text}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: widget.color,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(widget.icon, color: Colors.white, size: 48),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Form
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Operator/Provider Selection
                  const Text(
                    'Select Provider',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        hint: const Text('Choose provider'),
                        value: selectedOperator,
                        items: operators.map((String operator) {
                          return DropdownMenuItem<String>(
                            value: operator,
                            child: Text(operator),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedOperator = value;
                          });
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Number Input
                  Text(
                    numberLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _numberController,
                    keyboardType: widget.type == 'mobile'
                        ? TextInputType.phone
                        : TextInputType.text,
                    decoration: InputDecoration(
                      hintText: 'Enter $numberLabel',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      prefixIcon: Icon(Icons.tag, color: widget.color),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Amount Input
                  const Text(
                    'Amount',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Enter amount',
                      prefixText: '₹ ',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      prefixIcon: Icon(
                        Icons.currency_rupee,
                        color: widget.color,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Quick Amount Buttons
                  const Text(
                    'Quick Amount',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildQuickAmountChip('100'),
                      _buildQuickAmountChip('200'),
                      _buildQuickAmountChip('500'),
                      _buildQuickAmountChip('1000'),
                      _buildQuickAmountChip('2000'),
                      _buildQuickAmountChip('5000'),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Recent Transactions
                  const Text(
                    'Recent Transactions',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'No recent transactions',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Proceed Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _proceedToPay,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      child: const Text(
                        'Proceed to Pay',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAmountChip(String amount) {
    return InkWell(
      onTap: () {
        setState(() {
          _amountController.text = amount;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: widget.color),
        ),
        child: Text(
          '₹$amount',
          style: TextStyle(color: widget.color, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _numberController.dispose();
    _amountController.dispose();
    _nameController.dispose();
    super.dispose();
  }
}
