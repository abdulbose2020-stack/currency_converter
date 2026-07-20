import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'widgets/currency_dropdown.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  double result = 0;

  final TextEditingController amountController = TextEditingController();

  String selectedCurrency = "USD";
  String targetCurrency = "NGN";

  final Map<String, double> exchangeRates = {
    "USD": 1350,
    "EUR": 1550,
    "GBP": 1800,
    "NGN": 1,
  };

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Currency Converter"),
          centerTitle: true,
        ),
        body: Center(
          child: Card(
            elevation: 10,
            margin: const EdgeInsets.all(20),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    NumberFormat.currency(
                      locale: 'en_NG',
                      symbol: '',
                    ).format(result),
                    style: const TextStyle(
                      fontSize: 40,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "From",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const CurrencyDropdown(),

                  DropdownButton<String>(
                    value: selectedCurrency,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                        value: "USD",
                        child: Text("USD"),
                      ),
                      DropdownMenuItem(
                        value: "EUR",
                        child: Text("EUR"),
                      ),
                      DropdownMenuItem(
                        value: "GBP",
                        child: Text("GBP"),
                      ),
                      DropdownMenuItem(
                        value: "NGN",
                        child: Text("NGN"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedCurrency = value!;
                      });
                    },
                  ),

                  IconButton(
                    icon: const Icon(
                      Icons.swap_vert,
                      size: 35,
                    ),
                    onPressed: () {
                      setState(() {
                        final temp = selectedCurrency;
                        selectedCurrency = targetCurrency;
                        targetCurrency = temp;
                      });
                    },
                  ),

                  const Text(
                    "To",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  DropdownButton<String>(
                    value: targetCurrency,
                    isExpanded: true,
                    items: const [
                      DropdownMenuItem(
                        value: "USD",
                        child: Text("USD"),
                      ),
                      DropdownMenuItem(
                        value: "EUR",
                        child: Text("EUR"),
                      ),
                      DropdownMenuItem(
                        value: "GBP",
                        child: Text("GBP"),
                      ),
                      DropdownMenuItem(
                        value: "NGN",
                        child: Text("NGN"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        targetCurrency = value!;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller: amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'[0-9.]'),
                      ),
                    ],
                    decoration: InputDecoration(
                      labelText: "Amount ($selectedCurrency)",
                      hintText: "Enter amount",
                      prefixIcon: const Icon(Icons.currency_exchange),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        final enteredAmount =
                            double.tryParse(amountController.text);

                        if (enteredAmount == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please enter a valid number."),
                            ),
                          );
                          return;
                        }

                        final fromRate = exchangeRates[selectedCurrency]!;
                        final toRate = exchangeRates[targetCurrency]!;

                        setState(() {
                          result = (enteredAmount * fromRate) / toRate;
                        });
                      },
                      child: const Text(
                        "Convert",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          amountController.clear();
                          result = 0;
                        });
                      },
                      child: const Text(
                        'Clear'
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}