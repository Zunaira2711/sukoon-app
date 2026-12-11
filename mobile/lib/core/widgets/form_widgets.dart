import 'package:material_ui/material_ui.dart';

import '../../app/shells/theme.dart';

/// The main button of a form. While [busy] is true it shows a small spinner
/// and ignores taps, so the user can't submit the same thing twice.
class BusyButton extends StatelessWidget {
  const BusyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed; // null = button is greyed out
  final bool busy;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
            )
          : Text(label),
    );
  }
}

/// A calm, plain-language error message (lavender, never alarming red).
/// Shows nothing when [message] is null.
class ErrorText extends StatelessWidget {
  const ErrorText(this.message, {super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    if (message == null) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true, // screen readers read it out when it appears
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: SukoonColors.lavenderTint,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message!,
          style: const TextStyle(fontSize: 15, color: SukoonColors.slate),
        ),
      ),
    );
  }
}

/// The small bold label above a text field, as in the wireframes.
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
    );
  }
}

/// A soft rounded box for notes and explanations.
class InfoBox extends StatelessWidget {
  const InfoBox({super.key, required this.child, this.color = SukoonColors.mistBlue});

  final Widget child;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
      child: child,
    );
  }
}