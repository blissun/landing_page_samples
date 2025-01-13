# 랜딩 페이지를 플러터 웹으로 만들어 배포하기

* 플러터로 작성된 UI를 웹으로 빌드하여 Firebase Hosting으로 배포하는 방법
* Flutter Firebase 배포 가이드

## Flutter Firebase 배포 가이드

### 사전 준비
- Node.js 설치
- Flutter SDK 설치
- Firebase 계정 생성

### Firebase CLI 설치 및 로그인
```bash
npm install -g firebase-tools
firebase login
```

### FlutterFire CLI 설치
```bash
dart pub global activate flutterfire_cli
```

Mac에서 PATH 환경변수 설정: (생략 가능)
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### Firebase 프로젝트 설정
1. Firebase 콘솔에서 새 프로젝트 생성
2. FlutterFire로 프로젝트 구성:
```bash
flutterfire configure
```

### Firebase Core 설정
패키지 추가:
```bash
flutter pub add firebase_core
```

`main.dart` 파일:
```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

### Firebase Hosting 초기화
```bash
firebase init hosting
```

#### 아래 내용 잘 확인해서 프로젝트에 firebase hosting 적용하기
* 중간에 **control + c** 를 입력하여 취소하고 다시 firebase init hosting 을 실행하여 재 진행 가능합니다.

```
? What do you want to use as your public directory? build/web
? Configure as a single-page app (rewrite all urls to /index.html)? Yes
? Set up automatic builds and deploys with GitHub? No
? File build/web/index.html already exists. Overwrite? No
```

## 웹 빌드 및 배포
웹 빌드:
```bash
flutter build web
```

Firebase 배포:
```bash
firebase deploy
```

### 주의사항
- 배포 후 웹사이트 적용까지 시간 소요 가능
- `firebase.json`의 배포 디렉토리가 `build/web`인지 확인
- 배포 완료 후 안내받은 `.web.app` 또는 `.firebaseapp.com` 도메인으로 접속
  - firebase hosting 에서 확인 가능


# Flutter에서 GA(Google Analytics) 설정 가이드
사용자의 행동을 데이터화 하는 도구입니다. GA는 웹/앱 상관없이 사용하실 수 있습니다.

## Firebase Analytics 초기설정
* 필요한 패키지 추가:
```yaml
dependencies:
  firebase_core: ^2.3.0
  firebase_analytics: ^10.2.0
```

## Firebase 초기화
flutter main 코드에서 Firebase를 초기화 합니다.
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}
```

## Go Router와 Analytics 연동
1. router의 observer 속성에 FirebaseAnalyticsObserver 추가 
```dart
final GoRouter router = GoRouter(
  observers: [
    FirebaseAnalyticsObserver(analytics: FirebaseAnalytics.instance)
  ],
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => HomeScreen(),
    ),
    // 추가 라우트...
  ],
);
```

### 커스텀 이벤트 추가
page_view는 자동으로 로깅이 되지만, 직접 이벤트를 정의하고싶은경우 아래처럼 사용할 수 있습니다.

1. **기본 이벤트 로깅**:
   * 함수명 : FirebaseAnalytics.instance.logEvent
   * 파라미터
     * name : 이벤트명
       * GA에 기록되는 이벤트명 입니다.
     * parameters : 이벤트에 포함할 추가 정보
        * 필요시 이벤트의 속성을 parameters로 기록할 수 있습니다.
  
ex.1 버튼 클릭 이벤트 - 로그인 버튼
```dart
await FirebaseAnalytics.instance.logEvent(
  name: 'button_click',
  parameters: {
    'button_name': 'login_button',
    'user_type': 'new_user',
  },
);
```

ex2. 위젯에서 이벤트 추적
```dart
ElevatedButton(
  onPressed: () async {
    await FirebaseAnalytics.instance.logEvent(
      name: 'custom_button_click',
      parameters: {
        'timestamp': DateTime.now().toString(),
      },
    );
  },
  child: Text('Click me'),
);
```
