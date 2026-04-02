import 'package:flutter/material.dart';

class DemoScaffold extends StatefulWidget {
  final String title;
  final String widgetName;
  final String widgetType;
  final String bankingUseCase;
  final String sourceCode;
  final Widget child;
  final List<String> logs;

  const DemoScaffold({
    super.key,
    required this.title,
    required this.widgetName,
    required this.widgetType,
    required this.bankingUseCase,
    required this.sourceCode,
    required this.child,
    required this.logs,
  });

  @override
  State<DemoScaffold> createState() => _DemoScaffoldState();
}

class _DemoScaffoldState extends State<DemoScaffold>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Top half: live widget + info card
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Live interactive widget
                  widget.child,
                  const SizedBox(height: 16),
                  // Info card
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.widgetName,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Type: ${widget.widgetType}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.bankingUseCase,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom half: Code / Log tabs
          Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: colorScheme.outlineVariant),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(icon: Icon(Icons.code), text: 'Code'),
                Tab(icon: Icon(Icons.list_alt), text: 'Log'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Code tab
                Container(
                  color: const Color(0xFF1E1E1E),
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      widget.sourceCode,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 13,
                        color: Color(0xFFD4D4D4),
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
                // Log tab
                Container(
                  color: const Color(0xFF1E1E1E),
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  child: widget.logs.isEmpty
                      ? const Center(
                          child: Text(
                            'No interactions yet.\nTry the widget above!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF808080),
                              fontFamily: 'monospace',
                            ),
                          ),
                        )
                      : ListView.builder(
                          reverse: true,
                          itemCount: widget.logs.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 2),
                              child: Text(
                                widget.logs[widget.logs.length - 1 - index],
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 12,
                                  color: Color(0xFF4EC9B0),
                                  height: 1.4,
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
