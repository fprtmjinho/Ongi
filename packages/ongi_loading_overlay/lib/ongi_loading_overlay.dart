library hobbying_loading_overlay;

import 'package:flutter/material.dart';

class LoadingOverlay {
  static final LoadingOverlay _singleton = LoadingOverlay._internal();

  factory LoadingOverlay() {
    return _singleton;
  }

  LoadingOverlay._internal();

  OverlayEntry? _overlayEntry;

  void _createOverlayEntry(BuildContext context) {
    _overlayEntry = OverlayEntry(
      builder: (context) => getWidget(Colors.black.withOpacity(0.3))
    );
  }

  static Widget getWidget(Color color) {
    return Stack(
      children: [
        ModalBarrier(
          color: color,
          dismissible: false,
        ),
        const Center(
          child: CircularProgressIndicator(),
        ),
      ],
    );
  }

  void show(BuildContext context) {
    if (_overlayEntry == null) {
      _createOverlayEntry(context);
      Overlay.of(context).insert(_overlayEntry!);
    }
  }

  void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}