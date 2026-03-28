import 'package:flutter/material.dart';
import '../widgets/category_chip.dart';
import '../widgets/app_section_header.dart';
import '../theme/design_tokens.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _selectedCategory = 'Összes';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppSectionHeader(
              title: 'Keresés',
              subtitle: 'Böngéssz a szegedi járatok között',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingM),
              child: Semantics(
                label: 'Járat keresése',
                textField: true,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Járat szám vagy név...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppTokens.radiusL),
                    ),
                    filled: true,
                    fillColor: Theme.of(context).cardColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.spacingM),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppTokens.spacingM),
              child: Row(
                children: [
                  CategoryChip(
                    label: 'Összes',
                    isSelected: _selectedCategory == 'Összes',
                    onSelected: () => setState(() => _selectedCategory = 'Összes'),
                  ),
                  CategoryChip(
                    label: 'Villamos',
                    isSelected: _selectedCategory == 'Villamos',
                    onSelected: () => setState(() => _selectedCategory = 'Villamos'),
                    icon: Icons.tram,
                  ),
                  CategoryChip(
                    label: 'Trolibusz',
                    isSelected: _selectedCategory == 'Trolibusz',
                    onSelected: () => setState(() => _selectedCategory = 'Trolibusz'),
                    icon: Icons.directions_bus,
                  ),
                  CategoryChip(
                    label: 'Autóbusz',
                    isSelected: _selectedCategory == 'Autóbusz',
                    onSelected: () => setState(() => _selectedCategory = 'Autóbusz'),
                    icon: Icons.bus_alert,
                  ),
                ],
              ),
            ),
            const Spacer(),
            Center(
              child: Text(
                'Kezdj el gépelni a kereséshez',
                style: TextStyle(color: Colors.grey.shade500),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
