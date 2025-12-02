import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaymentScreen extends StatefulWidget {
  final Function({
  required String paymentMethod,
  String cardNumber,
  String expirationDate,
  String securityCode,
  }) onNext;

  const PaymentScreen({required this.onNext, super.key});

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameOnCardController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expirationDateController = TextEditingController();
  final TextEditingController _securityCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadPaymentDetails();
  }

  Future<void> _loadPaymentDetails() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nameOnCardController.text = prefs.getString('paymentNameOnCard') ?? '';
      _cardNumberController.text = prefs.getString('paymentCardNumber') ?? '';
      _expirationDateController.text = prefs.getString('paymentExpirationDate') ?? '';
      _securityCodeController.text = prefs.getString('paymentSecurityCode') ?? '';
    });
  }

  @override
  void dispose() {
    _nameOnCardController.dispose();
    _cardNumberController.dispose();
    _expirationDateController.dispose();
    _securityCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            )),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StepIndicator(stepNumber: '1', label: 'Shipping', isActive: false),
                  StepIndicator(stepNumber: '2', label: 'Payment', isActive: true),
                  StepIndicator(stepNumber: '3', label: 'Review', isActive: false),
                ],
              ),
              SizedBox(height: 20),
              CreditCardInput(
                nameOnCardController: _nameOnCardController,
                cardNumberController: _cardNumberController,
                expirationDateController: _expirationDateController,
                securityCodeController: _securityCodeController,
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    widget.onNext(
                      paymentMethod: 'Credit Card',
                      cardNumber: _cardNumberController.text,
                      expirationDate: _expirationDateController.text,
                      securityCode: _securityCodeController.text,
                    );
                  }
                },
                child: Text(
                  'Confirm and Continue',
                  style: GoogleFonts.poppins(
                    color: Colors.deepPurpleAccent,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StepIndicator extends StatelessWidget {
  final String stepNumber;
  final String label;
  final bool isActive;

  const StepIndicator({
    required this.stepNumber,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 10,
          backgroundColor: isActive ? Colors.black : Colors.grey,
          child: Text(
            stepNumber,
            style: TextStyle(color: Colors.white),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: isActive ? Colors.black : Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class CreditCardInput extends StatelessWidget {
  final TextEditingController nameOnCardController;
  final TextEditingController cardNumberController;
  final TextEditingController expirationDateController;
  final TextEditingController securityCodeController;

  const CreditCardInput({
    required this.nameOnCardController,
    required this.cardNumberController,
    required this.expirationDateController,
    required this.securityCodeController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                'Name on Card',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              flex: 7,
              child: TextFormField(
                controller: nameOnCardController,
                decoration: InputDecoration(
                  labelText: 'Required',
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the name on your card';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                'Card Number',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              flex: 7,
              child: TextFormField(
                controller: cardNumberController,
                decoration: InputDecoration(
                  labelText: 'Required',
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your card number';
                  }
                  if (value.length != 16 || !RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return 'Please enter a valid 16-digit card number';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                'Expiration Date',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              flex: 7,
              child: TextFormField(
                controller: expirationDateController,
                decoration: InputDecoration(
                  labelText: 'Required',
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your card\'s expiration date';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: Text(
                'Security Code',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              flex: 7,
              child: TextFormField(
                controller: securityCodeController,
                decoration: InputDecoration(
                  labelText: 'Required',
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your card\'s security code';
                  }
                  if (value.length < 3 || value.length > 4 || !RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return 'Please enter a valid 3 or 4-digit security code';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
