import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:syau_sewa_mobile/core/data/models/location_model.dart';
import 'package:syau_sewa_mobile/core/data/repository/nepal_location_repository.dart';
import 'package:syau_sewa_mobile/core/localization/generated/app_localizations.dart';

import '../widgets/auth_ui_widgets.dart';

@RoutePage()
class OrchardProfileScreen extends StatefulWidget {
  const OrchardProfileScreen({super.key});

  @override
  State<OrchardProfileScreen> createState() => _OrchardProfileScreenState();
}

class _OrchardProfileScreenState extends State<OrchardProfileScreen> {
  String? _selectedDistrict;
  String? _selectedMunicipality;

  late final NepalLocationRepository _nepalLocationRepository;

  @override
  void initState() {
    super.initState();
    _nepalLocationRepository = NepalLocationRepository();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    await _nepalLocationRepository.loadData();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    final languageCode = Localizations.localeOf(context).languageCode;

    final districts = _nepalLocationRepository.districts;

    final municipalities = _nepalLocationRepository.municipalitiesFor(
      _selectedDistrict,
    );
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

            // District dropdown
            _LocationDropdown(
              label: localization.districtLabel,
              hint: localization.selectDistrict,
              value: _selectedDistrict,
              items: districts,
              onChanged: (district) {
                setState(() {
                  _selectedDistrict = district;

                  // Reset municipality whenever district changes.
                  _selectedMunicipality = null;
                });
              },
              languageCode: languageCode,
            ),
            const SizedBox(height: 12),

            // Dependent municipality dropdown
            _LocationDropdown(
              label: localization.municipalityLabel,
              hint: _selectedDistrict == null
                  ? localization.selectDistrictFirst
                  : municipalities.isEmpty
                  ? localization.noGaunpalikaAvailable
                  : localization.selectMunicipality,
              value: _selectedMunicipality,
              items: municipalities,
              enabled: _selectedDistrict != null && municipalities.isNotEmpty,
              onChanged: (municipality) {
                setState(() {
                  _selectedMunicipality = municipality;
                });
              },
              languageCode: languageCode,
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

class _LocationDropdown extends StatelessWidget {
  final String label;
  final String hint;
  final String? value;
  final List<LocationModel> items;
  final String languageCode;
  final bool enabled;
  final ValueChanged<String?> onChanged;

  const _LocationDropdown({
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.languageCode,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 8),

        DropdownButtonFormField<String>(
          value: items.any((item) => item.id == value) ? value : null,
          isExpanded: true,
          hint: Text(hint),

          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item.id,
              child: Text(item.localizedName(languageCode)),
            );
          }).toList(),

          onChanged: enabled ? onChanged : null,
        ),
      ],
    );
  }
}
