import 'package:flutter/material.dart';

class MarketPriceList extends StatefulWidget {
  const MarketPriceList({super.key});

  @override
  State<MarketPriceList> createState() => _MarketPriceListState();
}

class _MarketPriceListState extends State<MarketPriceList> {
  bool _showGrid = false;

  final List<Map<String, Object>> _items = [
    {'name': 'Matooke', 'price': 35000},
    {'name': 'Tomatoes', 'price': 5000},
    {'name': 'Onions', 'price': 4000},
    {'name': 'Irish potatoes', 'price': 3000},
    {'name': 'Sweet potatoes', 'price': 2500},
    {'name': 'Cassava', 'price': 2500},
    {'name': 'Cabbage', 'price': 3500},
    {'name': 'Spinach', 'price': 1500},
    {'name': 'Green peppers', 'price': 3000},
    {'name': 'Eggplant', 'price': 5000},
    {'name': 'Carrots', 'price': 4000},
    {'name': 'Beans', 'price': 6000},
    {'name': 'Groundnuts', 'price': 8000},
    {'name': 'Rice', 'price': 7000},
    {'name': 'Maize flour', 'price': 4500},
    {'name': 'Mangoes', 'price': 4000},
    {'name': 'Pineapples', 'price': 5000},
    {'name': 'Bananas', 'price': 6000},
    {'name': 'Avocados', 'price': 3000},
    {'name': 'Passion fruit', 'price': 8000},
  ];

  String _formatPrice(Object price) {
    final value = price.toString();
    return 'UGX ${value.replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (match) => '${match[1]},')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Owino Market Prices'),
        actions: [
          IconButton(
            tooltip: _showGrid ? 'Show list' : 'Show grid',
            onPressed: () => setState(() => _showGrid = !_showGrid),
            icon: Icon(_showGrid ? Icons.view_list : Icons.grid_view),
          ),
        ],
      ),
      body: _showGrid ? _buildGrid() : _buildList(),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return ListTile(
          title: Text(item['name'] as String),
          trailing: Text(_formatPrice(item['price'] as Object)),
        );
      },
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item['name'] as String,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(_formatPrice(item['price'] as Object)),
              ],
            ),
          ),
        );
      },
    );
  }
}
