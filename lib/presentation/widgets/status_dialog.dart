import 'package:my_course/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart'; // add `confetti:` to pubspec.yaml

enum DialogStatus { success, failure }

class StatusDialog extends StatefulWidget {
  final DialogStatus status;
  final String title;
  final String message;
  final bool barrierDismissible;
  final void Function()? onTap;

  const StatusDialog({
    super.key,
    required this.status,
    required this.title,
    required this.message,
    this.barrierDismissible = false,
    this.onTap,
  });

  @override
  State<StatusDialog> createState() => _StatusDialogState();
}

class _StatusDialogState extends State<StatusDialog>
    with TickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  late final AnimationController _shakeController;
  late final Animation<double> _shakeAnimation; // translation in x

  ConfettiController? _confettiController;

  @override
  void initState() {
    super.initState();

    // Scale animation for the whole dialog (both success & failure)
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    // Shake animation for failure only (small horizontal translations)
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _shakeAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -1.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -1.0, end: 2.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 2.0, end: -2.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -2.0, end: 1.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _shakeController, curve: Curves.linear));

    // Confetti controller only for success
    if (widget.status == DialogStatus.success) {
      _confettiController = ConfettiController(
        duration: const Duration(seconds: 2),
      );
      // start confetti slightly after scale anim so it feels natural
      _confettiController!.play();
    }

    // Start the scale animation
    _scaleController.forward();

    // If failure, trigger the shake slightly after scale
    if (widget.status == DialogStatus.failure) {
      Future.delayed(const Duration(milliseconds: 420), () {
        if (mounted) _shakeController.forward(from: 0.0);
      });
    }
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _shakeController.dispose();
    _confettiController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isSuccess = widget.status == DialogStatus.success;
    final Color accent = isSuccess ? Colors.green : Colors.red;

    // The dialog content wrapped with scale and (optionally) shake transform
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        widget.barrierDismissible;
        if (didPop) {
          return;
        }
      },
      //onWillPop: () async => widget.barrierDismissible,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 8,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [
                AppColors.color,
                AppColors.color1,
                AppColors.whiteColor,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              // Animated area (shake -> translate, scale -> scale)
              AnimatedBuilder(
                animation: Listenable.merge([
                  _scaleController,
                  _shakeController,
                ]),
                builder: (context, child) {
                  final double shakeX = _shakeAnimation.value * 8; // px offset
                  return Transform.translate(
                    offset: Offset(shakeX, 0),
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: child,
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 28, 20, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: accent.withValues(alpha: 0.12),
                        child: Icon(
                          isSuccess ? Icons.check_circle : Icons.close,
                          size: 60,
                          color: accent,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Status headline
                      Text(
                        isSuccess
                            ? widget.title.isEmpty
                                  ? 'Success'
                                  : widget.title
                            : widget.title.isEmpty
                            ? 'Failed'
                            : widget.title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: accent,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Message
                      Text(
                        widget.message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // OK button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: accent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed:
                              widget.onTap ??
                              () {
                                Navigator.of(context).pop();
                              },
                          child: const Text(
                            'OK',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Confetti only for success, and only shown when isSuccess is true
              if (isSuccess && _confettiController != null)
                // place confetti widget above the dialog header
                Positioned(
                  top: -10,
                  child: ConfettiWidget(
                    confettiController: _confettiController!,
                    blastDirectionality: BlastDirectionality.explosive,
                    // OK for success only
                    shouldLoop: false,
                    emissionFrequency: 0.02,
                    numberOfParticles: 30,
                    maxBlastForce: 30,
                    minBlastForce: 10,
                    gravity: 0.3,
                    colors: const [Colors.green, Colors.blue, Colors.orange],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Helper to show the dialog
void showStatusDialog(
  BuildContext context, {
  required DialogStatus status,
  required String title,
  required String message,
  bool barrierDismissible = false,
  void Function()? onTap,
}) {
  showDialog(
    context: context,
    barrierDismissible: barrierDismissible,
    builder: (ctx) => StatusDialog(
      status: status,
      title: title,
      message: message,
      barrierDismissible: barrierDismissible,
      onTap: onTap,
    ),
  );
}
