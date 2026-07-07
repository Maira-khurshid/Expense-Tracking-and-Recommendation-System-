import 'package:flutter/cupertino.dart';
import '../types/widgets.dart';

class Add extends WidgetWithTitle {
  const Add({super.key}) : super(title: "Add");

  @override
  Widget build(BuildContext context) {
    return const MonthlyIncome();
  }
}

class MonthlyIncome extends WidgetWithTitle {
  const MonthlyIncome({super.key}) : super(title: "MonthlyIncome");

  @override
  Widget build(BuildContext context) {
    return const MonthlyIncomeForm();
  }
}

class MonthlyIncomeForm extends StatefulWidget {
  const MonthlyIncomeForm({super.key});

  @override
  _MonthlyIncomeFormState createState() => _MonthlyIncomeFormState();
}

class _MonthlyIncomeFormState extends State<MonthlyIncomeForm> {
  double monthlyIncome = 0.0;
  double spendingLimit = 0.0;

  final TextEditingController _incomeController = TextEditingController();
  final TextEditingController _spendingLimitController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialize with actual data
    loadMonthlyIncomeAndLimit();
  }

  Future<void> loadMonthlyIncomeAndLimit() async {
    // Replace with actual data fetching logic
    setState(() {
      monthlyIncome = 0; // Fetch from your data source
      spendingLimit = 0; // Fetch from your data source
    });
    _incomeController.text = monthlyIncome.toString();
    _spendingLimitController.text = spendingLimit.toString();
  }

  @override
  void dispose() {
    _incomeController.dispose();
    _spendingLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        backgroundColor: Color.fromARGB(0, 0, 0, 0),
        middle: Text("Monthly Income"),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 40, 15, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(244, 48, 48, 48),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.fromLTRB(5, 10, 5, 10),
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Savings',
                              style: TextStyle(
                                fontSize: 30,
                                color: CupertinoColors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'PKRs.${monthlyIncome.toInt() - spendingLimit.toInt()}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: CupertinoColors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Monthly Income: PKRs.',
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        monthlyIncome.toInt().toString(),
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Spending Limit: PKRs.',
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        spendingLimit.toInt().toString(),
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 50),
                  const Text(
                    'Note:',
                    style: TextStyle(
                      fontSize: 15,
                      color: Color.fromRGBO(178, 178, 178, 0.725),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Given the current 17.3% inflation rate, save enough to cover 6-12 months of expenses and invest in inflation-protected assets.',
                    style: TextStyle(
                      fontSize: 15,
                      color: Color.fromRGBO(230, 230, 230, 0.832),
                    ),
                    softWrap: true,
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: CupertinoFormSection.insetGrouped(
                  header: const Text('Budget Settings'),
                  children: [
                    CupertinoFormRow(
                      prefix: const Text('Monthly Income'),
                      child: CupertinoTextFormFieldRow(
                        controller: _incomeController,
                        placeholder: 'Enter amount',
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.end,
                      ),
                    ),
                    CupertinoFormRow(
                      prefix: const Text('Spending Limit'),
                      child: CupertinoTextFormFieldRow(
                        controller: _spendingLimitController,
                        placeholder: 'Enter amount',
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: CupertinoButton.filled(
                onPressed: () {
                  setState(() {
                    monthlyIncome = double.parse(_incomeController.text);
                    spendingLimit = double.parse(_spendingLimitController.text);
                  });

                  showCupertinoDialog(
                    context: context,
                    builder: (context) {
                      return CupertinoAlertDialog(
                        title: const Text("Budget Set"),
                        content: Text(
                          "Monthly Income: ${monthlyIncome.toInt()}\nSpending Limit: ${spendingLimit.toInt()}",
                        ),
                        actions: [
                          CupertinoDialogAction(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text(
                  'Set Budget',
                  style: TextStyle(
                    color: Color.fromARGB(255, 255, 255, 255),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
