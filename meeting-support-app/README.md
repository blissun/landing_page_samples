# 회의 서포트 (Meeting Support)

효율적인 회의 진행을 위한 웹 기반 도구입니다.

## 주요 기능

### ⏱️ 타임 박싱
- 각 아젠다별 시간 설정 및 관리
- 실시간 타이머로 회의 시간 추적
- 시각적 진행도 표시

### 📝 파킹 롯 (Parking Lot)
- 회의 중 떠오른 추가 주제 기록
- 나중에 논의할 항목 관리
- 시간 기록과 함께 저장

### ✋ 손들기
- 발언 순서 정리
- 참가자 이름과 시간 기록
- 간편한 대기열 관리

## 기술 스택

- **Framework**: Next.js 16 (App Router)
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **State Management**: React Hooks (useState, useEffect)

## 시작하기

### 필수 요구사항
- Node.js 18.17 이상
- npm 또는 yarn

### 설치 및 실행

```bash
# 의존성 설치
npm install

# 개발 서버 실행
npm run dev

# 빌드
npm run build

# 프로덕션 서버 실행
npm start
```

개발 서버는 [http://localhost:3000](http://localhost:3000)에서 실행됩니다.

## 프로젝트 구조

```
meeting-support-app/
├── app/
│   ├── meeting/
│   │   ├── create/
│   │   │   └── page.tsx        # 회의 만들기 페이지
│   │   └── [id]/
│   │       └── page.tsx        # 회의 진행 페이지
│   ├── globals.css             # 전역 스타일
│   ├── layout.tsx              # 루트 레이아웃
│   └── page.tsx                # 랜딩 페이지
├── components/
│   └── meeting/                # 회의 관련 컴포넌트
├── lib/
│   └── types/
│       └── meeting.ts          # TypeScript 타입 정의
└── public/                     # 정적 파일
```

## 사용 방법

1. **회의 만들기**
   - 홈페이지에서 "새 회의 만들기" 버튼 클릭
   - 회의 제목, 설명 입력
   - 아젠다 추가 (제목, 설명, 예상 시간)
   - 참고 자료 링크 추가
   - "회의 시작하기" 버튼으로 회의 시작

2. **회의 진행**
   - 타이머 시작/일시정지/리셋 기능 사용
   - 아젠다 간 이동
   - 파킹 롯에 추가 주제 기록
   - 손들기 기능으로 발언 순서 관리
   - 참고 자료 링크 확인

## 향후 개발 계획

- [ ] Supabase 연동으로 데이터 영구 저장
- [ ] 실시간 다중 사용자 지원
- [ ] 회의록 자동 생성 기능
- [ ] 화상 회의 통합
- [ ] 모바일 앱 개발

## 라이선스

ISC

## 기여하기

이슈 및 풀 리퀘스트를 환영합니다!
