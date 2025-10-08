import 'package:flutter/material.dart';

const cards = <Map<String, dynamic>>[
  {'elevation': 1.0, 'label': 'Elevation 1'},
  {'elevation': 2.0, 'label': 'Elevation 2'},
  {'elevation': 3.0, 'label': 'Elevation 3'},
  {'elevation': 4.0, 'label': 'Elevation 4'},
  {'elevation': 5.0, 'label': 'Elevation 5'},
];

class CardsScreen extends StatelessWidget {
  static const name = 'cards_screen';

  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cards Screen')),
      body: _CardView(),
    );
  }
}

class _CardView extends StatelessWidget {
  const _CardView();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          spacing: 5,
          children: [
            ...cards.map(
              (card) => _CustomCard(
                elevation: card['elevation'],
                label: card['label'],
              ),
            ),

            ...cards.map(
              (card) => _CustomCardBorder(
                elevation: card['elevation'],
                label: card['label'],
              ),
            ),

            ...cards.map(
              (card) => _CustomCardImage(
                elevation: card['elevation'],
                label: card['label'],
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _CustomCard extends StatelessWidget {
  final double elevation;
  final String label;

  const _CustomCard({required this.elevation, required this.label});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Card(
      elevation: elevation,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Icon(Icons.favorite, color: color.primary),
            ),

            Align(alignment: Alignment.centerLeft, child: Text(label)),
          ],
        ),
      ),
    );
  }
}

class _CustomCardBorder extends StatelessWidget {
  final double elevation;
  final String label;

  const _CustomCardBorder({required this.elevation, required this.label});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: color.outline),
      ),
      elevation: elevation,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 10, 20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Icon(Icons.favorite, color: color.primary),
            ),

            Align(
              alignment: Alignment.centerLeft,
              child: Text('$label - outline'),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomCardImage extends StatelessWidget {
  final double elevation;
  final String label;

  const _CustomCardImage({required this.elevation, required this.label});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.hardEdge, // iamgen respeta el borderRadius circular
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: color.outline),
      ),
      elevation: elevation,
      child: Stack(
        children: [
          Image.network(
            'https://picsum.photos/id/237/200/300',
            height: 350,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                ),
                color: Colors.white,
              ),
              child: Icon(Icons.favorite, color: color.primary),
            ),
          ),
        ],
      ),
    );
  }
}
