# HairBe Salon

미용실 태블릿에서 동작하는 AI 퍼스널 헤어 컨설팅 앱

<p align="center">
  <a href="https://youtu.be/MCwfFPzr-kM">
    <img src="https://img.youtube.com/vi/MCwfFPzr-kM/maxresdefault.jpg" width="720" alt="HairBe Salon 시연 영상">
  </a>
  <br>
  <sub>▶ 이미지를 클릭하면 YouTube에서 시연 영상을 볼 수 있습니다 (2024.08.08)</sub>
</p>

## 서비스 개요

"오늘 어떤 스타일 하러 오셨어요?"<br>
"음... 인스타에서 이 사진 보고 왔는데, 저한테도 어울릴까요?"

미용실 상담은 대부분 이렇게 시작합니다.<br>
고객은 그 스타일이 나에게 어울릴지 확신이 없고, 디자이너는 사진 한 장과 말 몇 마디로 고객이 원하는 스타일을 짐작해야 하죠.

헤어비 살롱은 미용실에 놓인 태블릿으로 사진 한 장만 찍으면, AI가 얼굴형에 어울리는 스타일을 골라 주고 그 스타일을 한 내 모습을 보여주는 서비스입니다.<br>
고객은 나만을 위해 만든 헤어 매거진을 넘겨 보듯 스타일을 고르고, 디자이너는 그 이미지를 함께 보며 상담합니다.

B2C 앱 '헤어비'(누적 이용자 10만 명)로 검증한 얼굴형 분석과 AI 헤어 합성 기술을 미용실 상담 현장으로 가져왔습니다.

### 기획 배경

- 얼굴형 분석으로 어울리는 헤어스타일을 추천하는 콘텐츠가 SNS에서 큰 인기를 얻고, 이런 상담을 하는 디자이너는 예약이 조기 마감될 만큼 수요가 많음
- 하지만 개인 맞춤 컨설팅에 전문성을 가진 디자이너는 많지 않아, AI로 디자이너가 전문가 수준의 상담을 할 수 있도록 돕고자 함

### 제공하는 가치

**디자이너는 전문가 수준의 상담을 할 수 있음**
- 컨설팅 전문 지식 없이도 AI 추천으로 어울리는 스타일을 제안하고, 다른 스타일도 상담 중에 바로 생성할 수 있음
- 고객이 이미지로 어울림을 직접 판단하니 소통이 명확해지고, 디자이너는 시술에 집중할 수 있음

**고객은 스타일을 고르는 부담이 줄어듦**
- 다양한 스타일을 한 내 모습을 한 화면에서 보며, "이거 괜찮은데?" 또는 "별로 안 어울리네" 중 하나만 고르면 됨
- 1분 안에 원하는 스타일을 정할 수 있고, 새로운 스타일도 쉽게 시도해 볼 수 있음

<br>

## 성과

- 강남 인근 미용실 2곳의 헤어스타일 상담 과정에 적용해, 2024년 7월 한 달간 시범 운영(PoC) 진행
- 프라이머 25기 예비 멘토링팀 선정

<br>

## 기술 스택

**언어, 프레임워크**\
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white) ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)

**상태 관리, 라우팅**\
![Riverpod](https://img.shields.io/badge/Riverpod-2D3748?style=for-the-badge&logo=flutter&logoColor=white) ![go_router](https://img.shields.io/badge/go__router-02569B?style=for-the-badge&logo=flutter&logoColor=white)

**네트워크, 데이터**\
![Dio](https://img.shields.io/badge/Dio-0175C2?style=for-the-badge&logo=dart&logoColor=white) ![Retrofit](https://img.shields.io/badge/Retrofit-0175C2?style=for-the-badge&logo=dart&logoColor=white) ![freezed](https://img.shields.io/badge/freezed-0175C2?style=for-the-badge&logo=dart&logoColor=white) ![json_serializable](https://img.shields.io/badge/json__serializable-0175C2?style=for-the-badge&logo=dart&logoColor=white)

**Firebase**\
![Analytics](https://img.shields.io/badge/Analytics-DD2C00?style=for-the-badge&logo=firebase&logoColor=white) ![Cloud Messaging](https://img.shields.io/badge/Cloud%20Messaging-DD2C00?style=for-the-badge&logo=firebase&logoColor=white)

<br>

## 아키텍처

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/architecture-dark.png">
  <img src="docs/architecture.png" width="700" alt="사용자의 터치가 View, Notifier를 거쳐 domain의 Repository 인터페이스를 호출하고(고객 등록은 UseCase를 거침), data의 RepositoryImpl이 그 인터페이스를 구현해 DataSource로 HairBe Salon API와 Amazon S3를 호출하는 구조. Firebase의 FCM 푸시는 core의 notification으로 들어와 Notifier 상태를 갱신하고, router를 거쳐 화면을 이동시킨다.">
</picture>

### 폴더구조

```
lib/
├── main.dart              초기화 후 ProviderScope와 MaterialApp.router 실행
├── {dev,qa,prod}.dart     환경별 진입점
├── env/                   서버 주소, 키 설정 (envied)
├── core/
│   ├── buildconfig/       환경별 API 주소와 Firebase 옵션 선택
│   ├── firebase/          환경별 Firebase 옵션
│   ├── router/            go_router 라우트와 기기 등록 여부에 따른 redirect
│   ├── dio/               Dio 설정
│   ├── http_client/       이미지 다운로드용 HttpClient
│   ├── storages/          SharedPreferences, 앱 폴더
│   ├── notification/      FCM 수신 시 화면 상태 갱신과 화면 이동
│   └── screen_recorder/   화면 녹화 (iOS 네이티브 연동)
├── initialize/            Firebase, FCM 권한 초기화와 기기 등록 상태 확인
├── domain/
│   ├── entity/            HairStyle, HairStyleCategory, Salon
│   ├── repository/        Repository 인터페이스
│   └── usecase/           고객 등록 (사진 보정, S3 업로드, 등록 요청)
├── data/
│   ├── datasource/        API, S3, 로컬 저장소 호출
│   ├── dto/               API 요청, 응답 모델 (freezed, json_serializable)
│   └── repository/        domain Repository 구현체
├── presentation/          기능별 폴더 (view, component, provider)
│   ├── onboarding/        기기 등록, 랜딩, 촬영 가이드, 선호 스타일 선택, 생성 대기, 디자이너 변경
│   ├── consultation/      홈(상담, 매거진), AI 추천 스타일, 스타일 상세
│   ├── common/            카메라
│   └── ui/                디자인 시스템 (색상, 글꼴, 크기, 공통 컴포넌트)
├── analytics/             Amplitude 연동 유틸
├── utils/                 사진 회전, 좌우 반전 보정
└── l10n/, generated/      다국어 문자열 (intl)
```
