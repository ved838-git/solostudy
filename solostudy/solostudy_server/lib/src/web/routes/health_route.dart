import 'package:serverpod/serverpod.dart';

/// Serves `GET /api/health` -> `{"status": "ok"}`.
class HealthRoute extends WidgetRoute {
  @override
  Future<WebWidget> build(Session session, Request request) async {
    return JsonWidget(
      object: {
        'status': 'ok',
        'service': 'CalmStudy AI',
      },
    );
  }
}
