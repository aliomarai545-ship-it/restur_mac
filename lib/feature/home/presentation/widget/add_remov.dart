
import 'package:flutter/material.dart';
import 'package:restur_mac/feature/home/presentation/models/item_models.dart';

class ContanerAddAndRemove extends StatefulWidget {
  final ItemModels item;
  final Function(int) onCountChanged;

  const ContanerAddAndRemove({
    super.key,
    required this.item,
    required this.onCountChanged,
  });

  @override
  State<ContanerAddAndRemove> createState() =>
      _ContanerAddAndRemoveState();
}

class _ContanerAddAndRemoveState extends State<ContanerAddAndRemove> {
  int count = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      decoration: BoxDecoration(
        border: Border.all(width: 0.4),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () {
              if (count > 1) {
                setState(() {
                  count--;
                });
                widget.onCountChanged(count);
              }
            },
            icon: const Icon(Icons.remove),
          ),
          Text('$count'),
          IconButton(
            onPressed: () {
              setState(() {
                count++;
              });
              widget.onCountChanged(count);
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
