import 'package:flutter/material.dart';
import '../utils/constants.dart';

class DeliveryPage extends StatefulWidget {
  @override
  State<DeliveryPage> createState() => _DeliveryPageState();
}

class _DeliveryPageState extends State<DeliveryPage> {
  final List<Map<String, dynamic>> _deliveries = List.generate(15, (index) {
    return {
      "customer": "Customer ${index + 1}",
      "address": "Area ${index + 1}",
      "bottlesPlanned": 10 + (index % 3) * 10,
      "bottlesDelivered": index % 2 == 0 ? 10 + (index % 3) * 10 : 0,
      "skipped": index % 2 != 0,
      "priority": ["High", "Medium", "Low"][index % 3],
    };
  });

  void _toggleDelivery(int index) {
    setState(() {
      if (_deliveries[index]["skipped"]) {
        _deliveries[index]["skipped"] = false;
        _deliveries[index]["bottlesDelivered"] =
            _deliveries[index]["bottlesPlanned"];
      } else {
        _deliveries[index]["skipped"] = true;
        _deliveries[index]["bottlesDelivered"] = 0;
      }
    });
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case "High":
        return Colors.red;
      case "Medium":
        return Colors.orange;
      case "Low":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  "Today's Deliveries",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ),
              Chip(
                backgroundColor: kPrimaryColor.withOpacity(0.1),
                label: Text(
                  "${_deliveries.where((d) => !d["skipped"]).length}/${_deliveries.length} completed",
                  style: TextStyle(color: kPrimaryColor),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _deliveries.length,
            itemBuilder: (context, index) {
              final delivery = _deliveries[index];
              final isSkipped = delivery["skipped"];

              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            delivery["customer"],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getPriorityColor(
                                delivery["priority"],
                              ).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              delivery["priority"],
                              style: TextStyle(
                                color: _getPriorityColor(delivery["priority"]),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        delivery["address"],
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "PLANNED",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[500],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${delivery["bottlesPlanned"]} bottles",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "DELIVERED",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[500],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "${delivery["bottlesDelivered"]} bottles",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: isSkipped
                                        ? Colors.red
                                        : Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: Icon(
                            isSkipped ? Icons.check : Icons.close,
                            size: 18,
                          ),
                          label: Text(
                            isSkipped ? "Mark Delivered" : "Mark Skipped",
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: isSkipped
                                ? Colors.green
                                : Colors.red,
                            side: BorderSide(
                              color: isSkipped ? Colors.green : Colors.red,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () => _toggleDelivery(index),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
