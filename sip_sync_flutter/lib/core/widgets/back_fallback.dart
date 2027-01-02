import 'package:material_ui/material_ui.dart';

/// Gives the system back button somewhere to go on a page opened by a link,
/// a web refresh, or `go`. Without it, back closes the whole app.
class BackFallback extends StatelessWidget {
  const BackFallback({super.key, required this.onBack, required this.child});

  /// Opens the parent page. Runs only when there is no page underneath.
  final VoidCallback onBack;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !(ModalRoute.of(context)?.isFirst ?? false),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          onBack();
        }
      },
      child: child,
    );
  }
}
