import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:syau_sewa_mobile/core/localization/generated/app_localizations.dart';

import '../widgets/auth_ui_widgets.dart';

@RoutePage()
class OrchardProfileScreen extends StatelessWidget {
  const OrchardProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return AuthScreenShell(
      bottomButton: AuthPrimaryButton(text: localization.orchardStart),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localization.orchardStep,
              style: const TextStyle(
                color: AuthColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 3),

            Text(
              localization.orchardTitle,
              style: const TextStyle(
                color: AuthColors.primary,
                fontSize: 23,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 7),

            Text(
              localization.orchardSubtitle,
              style: const TextStyle(
                color: AuthColors.muted,
                fontSize: 12,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 15),

            // Name
            AuthInputField(
              label: localization.orchardNameLabel,
              hint: localization.orchardNameHint,
            ),

            const SizedBox(height: 12),

            // District
            _StaticDropdownField(
              label: localization.districtLabel,
              value: localization.districtDefault,
            ),

            const SizedBox(height: 12),

            // Municipality
            _StaticDropdownField(
              label: localization.municipalityLabel,
              value: localization.municipalityDefault,
            ),

            const SizedBox(height: 12),

            // Number of trees
            AuthInputField(
              label: localization.treeCountLabel,
              hint: localization.treeCountHint,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 13),

            // Orchard type
            Text(
              localization.orchardTypeLabel,
              style: const TextStyle(
                color: AuthColors.primary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 9),

            Row(
              children: [
                _OrchardTypeChip(
                  text: localization.orchardTraditional,
                  selected: true,
                ),
                const SizedBox(width: 8),
                _OrchardTypeChip(text: localization.orchardHighDensity),
                const SizedBox(width: 8),
                _OrchardTypeChip(text: localization.orchardOther),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StaticDropdownField extends StatelessWidget {
  final String label;
  final String value;

  const _StaticDropdownField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AuthColors.primary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        Container(
          height: 45,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            border: Border.all(color: AuthColors.primary, width: 1.2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF55554F),
                    fontSize: 13,
                  ),
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: AuthColors.muted),
            ],
          ),
        ),
      ],
    );
  }
}

class _OrchardTypeChip extends StatelessWidget {
  final String text;
  final bool selected;

  const _OrchardTypeChip({required this.text, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? AuthColors.primary : Colors.white,
        border: Border.all(
          color: selected ? AuthColors.primary : AuthColors.border,
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: selected ? Colors.white : AuthColors.primary,
        ),
      ),
    );
  }
}
