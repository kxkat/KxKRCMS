import 'dart:js_interop';
import 'package:web/web.dart' as web;

class WebExitWarning {
  static JSFunction? _handler;

  static void enable() {
    _handler ??= ((web.Event event) {
      event.preventDefault();
      event.returnValue = false;
    }).toJS;

    web.window.addEventListener(
      'beforeunload',
      _handler!,
    );
  }

  static void disable() {
    if (_handler != null) {
      web.window.removeEventListener(
        'beforeunload',
        _handler!,
      );
    }
  }
}