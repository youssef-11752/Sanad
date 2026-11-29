import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/shared_settings/core/app_colors.dart';
import 'package:sanad/features/shared_settings/core/models/profile_data.dart';
import 'package:sanad/features/shared_settings/shared/l10n/app_localizations.dart';
import 'package:sanad/features/shared_settings/shared/widgets/profile_data_field.dart';

/// Shows a profile to either account type. Each customer detail has its own
/// edit action; provider details are always read-only.
class PersonalProfileScreen extends StatefulWidget {
  final ProfileData profile;
  final bool canEdit;
  final ValueChanged<ProfileData>? onSave;

  const PersonalProfileScreen({
    super.key,
    required this.profile,
    this.canEdit = false,
    this.onSave,
  }) : assert(!canEdit || onSave != null);

  @override
  State<PersonalProfileScreen> createState() => _PersonalProfileScreenState();
}

class _PersonalProfileScreenState extends State<PersonalProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _cityController;
  late final TextEditingController _districtController;
  late ProfileData _profile;
  String? _editingField;

  @override
  void initState() {
    super.initState();
    _profile = widget.profile;
    _nameController = TextEditingController(text: _profile.fullName);
    _phoneController = TextEditingController(text: _profile.phoneNumber);
    _cityController = TextEditingController(text: _profile.city);
    _districtController = TextEditingController(text: _profile.district);
  }

  @override
  void didUpdateWidget(covariant PersonalProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_editingField == null) {
      _profile = widget.profile;
      _copyProfileToFields();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final isRtl = l10n.localeName.startsWith('ar');
    final textDirection = isRtl ? TextDirection.rtl : TextDirection.ltr;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Directionality(
          textDirection: textDirection,
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 24, 20, 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context, l10n, isRtl),
                  const SizedBox(height: 25),
                  ProfileDataField(
                    label: l10n.fullNameLabel,
                    value: _profile.fullName,
                    isRtl: isRtl,
                    canEdit: widget.canEdit,
                    isEditing: _editingField == 'name',
                    controller: _nameController,
                    validator: (value) => _requiredValidator(value, l10n),
                    editTooltip: l10n.editProfile,
                    saveTooltip: l10n.saveProfile,
                    cancelTooltip: l10n.cancel,
                    onEdit: _editAction('name'),
                    onSave: () => _saveField('name', l10n),
                    onCancel: _cancelEditing,
                  ),
                  const SizedBox(height: 16),
                  ProfileDataField(
                    label: l10n.phoneNumberLabel,
                    value: _profile.phoneNumber,
                    icon: Icons.phone_outlined,
                    isRtl: isRtl,
                    canEdit: widget.canEdit,
                    isEditing: _editingField == 'phone',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) => _phoneValidator(value, l10n),
                    editTooltip: l10n.editProfile,
                    saveTooltip: l10n.saveProfile,
                    cancelTooltip: l10n.cancel,
                    onEdit: _editAction('phone'),
                    onSave: () => _saveField('phone', l10n),
                    onCancel: _cancelEditing,
                  ),
                  const SizedBox(height: 16),
                  ProfileDataField(
                    label: l10n.cityLabel,
                    value: _profile.city,
                    icon: Icons.location_on_outlined,
                    isRtl: isRtl,
                    canEdit: widget.canEdit,
                    isEditing: _editingField == 'city',
                    controller: _cityController,
                    validator: (value) => _requiredValidator(value, l10n),
                    editTooltip: l10n.editProfile,
                    saveTooltip: l10n.saveProfile,
                    cancelTooltip: l10n.cancel,
                    onEdit: _editAction('city'),
                    onSave: () => _saveField('city', l10n),
                    onCancel: _cancelEditing,
                  ),
                  const SizedBox(height: 16),
                  ProfileDataField(
                    label: l10n.districtLabel,
                    value: _profile.district.isEmpty ? '—' : _profile.district,
                    icon: Icons.place_outlined,
                    isRtl: isRtl,
                    canEdit: widget.canEdit,
                    isEditing: _editingField == 'district',
                    controller: _districtController,
                    editTooltip: l10n.editProfile,
                    saveTooltip: l10n.saveProfile,
                    cancelTooltip: l10n.cancel,
                    onEdit: _editAction('district'),
                    onSave: () => _saveField('district', l10n),
                    onCancel: _cancelEditing,
                  ),
                  const SizedBox(height: 16),
                  ProfileDataField(
                    label: l10n.passwordLabel,
                    value: '••••••••',
                    icon: Icons.visibility_off_outlined,
                    isRtl: isRtl,
                    canEdit: widget.canEdit,
                    editTooltip: l10n.editProfile,
                    onEdit: () => _showPasswordMessage(l10n),
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      top: 1,
                      bottom: 21,
                    ),
                    child: Text(
                      l10n.profilePasswordHint,
                      textAlign: isRtl ? TextAlign.right : TextAlign.left,
                      textDirection: textDirection,
                      style: TextStyle(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.62,
                        ),
                        fontSize: 10,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.red,
                        foregroundColor: Colors.white,
                        elevation: 3,
                        shadowColor: const Color(0x55000000),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                      ),
                      child: Text(
                        l10n.profileOkay,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n, bool isRtl) {
    final primary = Theme.of(context).colorScheme.primary;
    final muted = Theme.of(context).colorScheme.onSurface
        .withValues(alpha: 0.65);
    final title = Column(
      crossAxisAlignment: isRtl
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          l10n.personalProfile,
          style: TextStyle(
            color: primary,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 3),
        Text(l10n.profileWelcome, style: TextStyle(color: muted, fontSize: 10)),
      ],
    );
    final backButton = IconButton(
      tooltip: l10n.backButtonTooltip,
      onPressed: () => Navigator.of(context).maybePop(),
      icon: Icon(isRtl ? Icons.arrow_forward : Icons.arrow_back, size: 19),
      color: primary,
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 34, minHeight: 40),
    );

    return Row(
      textDirection: TextDirection.ltr,
      mainAxisAlignment: isRtl
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      children: isRtl
          ? [Flexible(child: title), backButton]
          : [backButton, Flexible(child: title)],
    );
  }

  VoidCallback? _editAction(String field) {
    if (_editingField != null || !widget.canEdit) return null;
    return () => _startEditing(field);
  }

  String? _requiredValidator(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.requiredField;
    return null;
  }

  String? _phoneValidator(String? value, AppLocalizations l10n) {
    final digits = RegExp(r'[0-9٠-٩۰-۹]').allMatches(value ?? '').length;
    if (digits < 7) return l10n.invalidPhoneNumber;
    return null;
  }

  void _startEditing(String field) {
    _copyProfileToFields();
    setState(() => _editingField = field);
  }

  void _cancelEditing() {
    _copyProfileToFields();
    setState(() => _editingField = null);
  }

  void _copyProfileToFields() {
    _nameController.text = _profile.fullName;
    _phoneController.text = _profile.phoneNumber;
    _cityController.text = _profile.city;
    _districtController.text = _profile.district;
  }

  void _saveField(String field, AppLocalizations l10n) {
    if (!_formKey.currentState!.validate()) return;

    final updatedProfile = switch (field) {
      'name' => _profile.copyWith(fullName: _nameController.text.trim()),
      'phone' => _profile.copyWith(phoneNumber: _phoneController.text.trim()),
      'city' => _profile.copyWith(city: _cityController.text.trim()),
      'district' => _profile.copyWith(
        district: _districtController.text.trim(),
      ),
      _ => _profile,
    };
    widget.onSave?.call(updatedProfile);
    setState(() {
      _profile = updatedProfile;
      _editingField = null;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.profileSaved)));
  }

  void _showPasswordMessage(AppLocalizations l10n) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.passwordChangeUnavailable)));
  }
}
