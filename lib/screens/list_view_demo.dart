import 'package:flutter/material.dart';
import '../widgets/demo_scaffold.dart';

class ListViewDemo extends StatefulWidget {
  const ListViewDemo({super.key});

  @override
  State<ListViewDemo> createState() => _ListViewDemoState();
}

class _ListViewDemoState extends State<ListViewDemo> {
  final List<String> _logs = [];
  final List<_Transaction> _transactions = [
    _Transaction('Coffee Shop', -4.50, Icons.coffee),
    _Transaction('Salary Deposit', 3200.00, Icons.attach_money),
    _Transaction('Electric Bill', -89.99, Icons.bolt),
    _Transaction('Grocery Store', -67.30, Icons.shopping_cart),
    _Transaction('ATM Withdrawal', -100.00, Icons.atm),
    _Transaction('Online Transfer', -250.00, Icons.send),
    _Transaction('Refund', 15.00, Icons.replay),
    _Transaction('Restaurant', -42.80, Icons.restaurant),
    _Transaction('Subscription', -9.99, Icons.subscriptions),
    _Transaction('Freelance Payment', 500.00, Icons.work),
  ];

  String _timestamp() {
    final now = TimeOfDay.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = DateTime.now().second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  static const String _sourceCode = '''
ListView.builder(
  itemCount: _transactions.length,
  itemBuilder: (context, index) {
    final tx = _transactions[index];
    return ListTile(
      leading: Icon(tx.icon),
      title: Text(tx.name),
      subtitle: Text(tx.amount > 0
          ? '+\\\$\${tx.amount.toStringAsFixed(2)}'
          : '-\\\$\${tx.amount.abs().toStringAsFixed(2)}'),
      trailing: Icon(Icons.chevron_right),
      onTap: () {
        // Handle tap
      },
    );
  },
)''';

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'ListView Demo',
      widgetName: 'ListView',
      widgetType: 'StatelessWidget',
      bankingUseCase:
          'Used for displaying transaction history, account lists, and payment records in a banking app.',
      sourceCode: _sourceCode,
      logs: _logs,
      child: SizedBox(
        height: 250,
        child: ListView.builder(
          itemCount: _transactions.length,
          itemBuilder: (context, index) {
            final tx = _transactions[index];
            final isPositive = tx.amount > 0;
            return ListTile(
              leading: Icon(tx.icon),
              title: Text(tx.name),
              subtitle: Text(
                isPositive
                    ? '+\$${tx.amount.toStringAsFixed(2)}'
                    : '-\$${tx.amount.abs().toStringAsFixed(2)}',
                style: TextStyle(
                  color: isPositive ? Colors.green : Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                setState(() {
                  _logs.add(
                    '[${_timestamp()}] ListView item tapped — onTap() called — index: $index — "${tx.name}"',
                  );
                });
              },
            );
          },
        ),
      ),
    );
  }
}

class _Transaction {
  final String name;
  final double amount;
  final IconData icon;

  const _Transaction(this.name, this.amount, this.icon);
}
