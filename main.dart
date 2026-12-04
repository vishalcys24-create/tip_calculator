import 'package:flutter/material.dart';

void main() => runApp(const TipCalculatorApp());

class TipCalculatorApp extends StatelessWidget {
  const TipCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Tip Calculator',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F8C)),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF4F7FA),
        ),
        home: const TipPage(),
      );
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});
  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  double get tip => bill * tipPercent / 100;
  double get total => bill + tip;
  double get tipPerPerson => tip / people;
  double get totalPerPerson => total / people;

  String money(double value) => value.toStringAsFixed(2);

  void updateBill(String value) {
    final parsed = double.tryParse(value.trim());
    setState(() => bill =
        parsed != null && parsed.isFinite && parsed >= 0 ? parsed : 0);
  }

  void changePeople(int amount) {
    setState(() => people = (people + amount).clamp(1, 999));
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tip Calculator'),
        centerTitle: true,
        backgroundColor: primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text('Split the bill, simply.',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text('Enter the bill, choose a tip, and see what each person pays.'),
                const SizedBox(height: 22),
                Card(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Bill amount',
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 10),
                        TextField(
                          key: const Key('billField'),
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          onChanged: updateBill,
                          decoration: const InputDecoration(
                            prefixText: '₹ ',
                            hintText: 'e.g. 1000',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Tip percentage',
                                style: Theme.of(context).textTheme.titleMedium),
                            Text('${tipPercent.round()}%',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: primary, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Slider(
                          key: const Key('tipSlider'),
                          value: tipPercent,
                          min: 0,
                          max: 30,
                          divisions: 30,
                          label: '${tipPercent.round()}%',
                          onChanged: (v) => setState(() => tipPercent = v),
                        ),
                        const Divider(height: 28),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Split between',
                                style: Theme.of(context).textTheme.titleMedium),
                            Row(children: [
                              IconButton.filledTonal(
                                key: const Key('decreasePeople'),
                                onPressed: people > 1 ? () => changePeople(-1) : null,
                                icon: const Icon(Icons.remove),
                              ),
                              SizedBox(
                                width: 38,
                                child: Text('$people', textAlign: TextAlign.center,
                                    style: Theme.of(context).textTheme.titleLarge),
                              ),
                              IconButton.filledTonal(
                                key: const Key('increasePeople'),
                                onPressed: people < 999 ? () => changePeople(1) : null,
                                icon: const Icon(Icons.add),
                              ),
                            ]),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Card(
                  color: const Color(0xFFE6F4F3),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Your breakdown',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 18),
                        _ResultRow(label: 'Tip amount', value: '₹${money(tip)}'),
                        const SizedBox(height: 12),
                        _ResultRow(label: 'Total bill', value: '₹${money(total)}'),
                        const Divider(height: 28),
                        _ResultRow(
                            label: 'Tip per person',
                            value: '₹${money(tipPerPerson)}'),
                        const SizedBox(height: 12),
                        Text('Total per person',
                            style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 6),
                        Text('₹${money(totalPerPerson)}',
                            key: const Key('perPersonResult'),
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                color: primary, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Example: ₹1,000 bill · 10% tip · 4 people = ₹275.00 per person',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      );
}
