import 'package:firebase_analytics/firebase_analytics.dart';

class FbAnalytics {
  /// Firebase Analytics에 로그를 남기는 함수입니다.
  ///
  /// [name]으로는 이벤트의 이름을,
  /// [parameters]으로는 이벤트에 포함할 추가 정보를 넘길 수 있습니다.
  ///
  /// 예를 들어, 'button_click'라는 이름으로 이벤트를 남길 때
  /// 추가 정보로 'button_name'을 'Download'로 넘길 수 있습니다.
  static Future<void> logEvent(
          {required String name, Map<String, Object>? parameters}) async =>
      await FirebaseAnalytics.instance.logEvent(
        name: name,
        parameters: parameters,
      );

  /// Firebase Analytics에 로그를 남기는 함수입니다.
  ///
  /// [parameters]으로는 이벤트에 포함할 추가 정보를 넘길 수 있습니다.
  /// 
  /// 예를 들어 'custom_event'라는 이름으로 이벤트를 남길 때
  /// 아래처럼 고정적인 데이터를 넘길 수 있습니다.
  static Future<void> customEvent({
    required Map<String, Object> parameters,
  }) async =>
      await FirebaseAnalytics.instance.logEvent(
        name: 'custom_event',
        parameters: parameters,
      );
}
