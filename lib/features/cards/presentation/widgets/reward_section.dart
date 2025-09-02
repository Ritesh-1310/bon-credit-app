import 'package:flutter/material.dart';

class RewardsSection extends StatefulWidget {
  final List<String> benefits;

  const RewardsSection({super.key, required this.benefits});

  @override
  State<RewardsSection> createState() => _RewardsSectionState();
}

class _RewardsSectionState extends State<RewardsSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    if (widget.benefits.isEmpty) return const SizedBox(); /// hide if no rewards

    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Rewards & Benefits",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      _expanded ? Icons.expand_less : Icons.expand_more,
                      color: Colors.deepPurple,
                    ),
                    onPressed: () {
                      setState(() => _expanded = !_expanded);
                    },
                  ),
                ],
              ),
              if (_expanded)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.benefits
                      .map(
                        (b) => Chip(
                          label: Text(b, style: const TextStyle(fontSize: 12)),
                          backgroundColor: Colors.deepPurple.shade50,
                          avatar: const Icon(Icons.star, color: Colors.deepPurple, size: 16),
                        ),
                      )
                      .toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}