import 'package:flutter/material.dart';

/// ✅ 더미 추천 사용자 데이터
final List<Map<String, dynamic>> recommendedUsers = [
  {
    "name": "AmyAhn",
    "company": "Credit Karma UK",
    "position": "프로덕트 디자인 시니어(9~12)",
    "profileImage": "https://via.placeholder.com/150",
    "coffeeChatCount": 29,
    "responseRate": 92,
    "mentorships": 21,
    "tags": ["능숙한", "친절한"],
  },
  {
    "name": "가나다라마밥",
    "company": "우아한형제들",
    "position": "프로덕트 디자인 미들(5~8)",
    "profileImage": "https://via.placeholder.com/150",
    "coffeeChatCount": 72,
    "responseRate": 96,
    "mentorships": 47,
    "tags": ["방향제시", "현실적인"],
  },
];

/// ✅ 더미 파트너 데이터
final List<Map<String, dynamic>> partners = [
  {
    "name": "맛좋은브로콜리",
    "company": "롯데정보통신",
    "position": "UI 디자인 | 주니어(1 ~ 4)",
    "profileImage":
        "https://cdn-icons-png.flaticon.com/512/616/616554.png", // 예제 이미지
    "gradient": [Color(0xFF8360c3), Color(0xFF2ebf91)],
    "coffeeChatCount": 8,
    "tags": ["준비된", "방향제시", "능숙한"]
  },
  {
    "name": "도준",
    "company": "쿠팡",
    "position": "프로덕트 디자인 | 주니어",
    "profileImage":
        "https://cdn-icons-png.flaticon.com/512/2922/2922506.png", // 예제 이미지
    "gradient": [Color(0xFFFFA500), Color(0xFFFF4500)],
    "coffeeChatCount": 8,
    "tags": ["친절한", "능숙한"]
  },
];

final List<Map<String, dynamic>> proPartners = [
  {
    "name": "다오",
    "company": "넥슨코리아",
    "position": "데이터 분석 미들(5~8)",
    "profileImage": "https://via.placeholder.com/150",
    "coffeeChatCount": 89,
    "responseRate": 98,
    "reviews": 64,
    "tags": ["친절한", "방향제시"],
  },
  {
    "name": "봄날",
    "company": "London Business School",
    "position": "해외 MBA MBA",
    "profileImage": "https://via.placeholder.com/150",
    "coffeeChatCount": 20,
    "responseRate": 100,
    "reviews": 15,
    "tags": ["친절한", "방향제시"],
  },
];

final List<Map<String, dynamic>> searchedPartners = [
  {
    "name": "UX마스터",
    "company": "쿠팡",
    "position": "프로덕트 디자인 시니어(9~12)",
    "profileImage": "https://via.placeholder.com/150",
    "coffeeChatCount": 32,
    "responseRate": 95,
    "reviews": 12,
    "tags": ["친절한", "꿀팁가득"],
    "isVerified": false,
  },
  {
    "name": "그로잉린",
    "company": "Microsoft US",
    "position": "데이터 사이언스 미들(5~8)",
    "profileImage": "https://via.placeholder.com/150",
    "coffeeChatCount": 91,
    "responseRate": 98,
    "reviews": 72,
    "tags": ["친절한", "꿀팁가득"],
    "isVerified": true,
  },
];

/// ✅ 더미 데이터 (JSON)
final List<Map<String, dynamic>> coffeeChatNotes = [
  {
    "title": "서류 합격하는 자소서의 특징? 🤔",
    "partnerType": "starter 파트너",
    "partnerCompany": "CJ ENM | 콘텐츠 마케팅",
  },
  {
    "title": "적정한 커리어 성장의 중요성",
    "partnerType": "아이워너굿잡씨 파트너",
    "partnerCompany": "롯데글로벌로지스 | Logistics",
  },
  {
    "title": "커피챗 FAQ - 포트폴리오 체크리스트",
    "partnerType": "레드산타파트너",
    "partnerCompany": "SK D&D | 프로덕트 디자인",
  },
];

/// ✅ 더미 데이터 (JSON)
final List<Map<String, dynamic>> coffeeChatReviews = [
  {
    "reviewer": "K",
    "chatDuration": "40분",
    "timeAgo": "3분",
    "content": "너무 깊은 조언과 방향성 제시해주셔서 감사합니다. 막막했었는데 큰 도움이 된 것 같습니다!!",
    "profileImage":
        "https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D",
    // "https://via.placeholder.com/150",
    "partnerName": "감자바우",
    "company": "카카오",
    "position": "백엔드 개발 | 시니어(9~12)",
  },
];

/// ✅ 더미 질문 데이터
List<Map<String, dynamic>> dummyQuestions = [
  {
    "id": "q1",
    "title": "퇴근 후 자기계발 방법 추천해주세요!",
    "createdAt": "2025-02-01T12:00:00Z",
    "likes": 25
  },
  {
    "id": "q2",
    "title": "부업으로 수익을 올리는 방법이 궁금합니다.",
    "createdAt": "2025-02-02T15:30:00Z",
    "likes": 46
  },
  {
    "id": "q3",
    "title": "투자 공부를 시작하려면 어떤 책부터 읽어야 할까요?",
    "createdAt": "2025-02-03T18:45:00Z",
    "likes": 13
  },
];

/// ✅ 더미 전문가 데이터
List<Map<String, dynamic>> dummyExperts = [
  {
    "id": "e1",
    "name": "수미영어",
    "reviews": 467,
  },
  {
    "id": "e2",
    "name": "길’s 잉글리쉬",
    "reviews": 250,
  },
  {
    "id": "e3",
    "name": "바른투자연구소",
    "reviews": 125,
  },
];

/// ✅ 더미 전문가 프로필 데이터
List<Map<String, dynamic>> dummyExpertProfiles = [
  {
    "id": "ep1",
    "name": "김민수",
    "description": "20년 경력의 금융 컨설턴트",
    "tags": ["투자", "부동산", "주식"],
    "profileImageUrl": "https://via.placeholder.com/150"
  },
  {
    "id": "ep2",
    "name": "이수진",
    "description": "영어 스피킹 & 라이팅 전문가",
    "tags": ["영어 회화", "비즈니스 영어", "프레젠테이션"],
    "profileImageUrl": "https://via.placeholder.com/150"
  },
  {
    "id": "ep3",
    "name": "박재형",
    "description": "마케팅 및 브랜딩 컨설턴트",
    "tags": ["브랜딩", "디지털 마케팅", "SNS 전략"],
    "profileImageUrl": "https://via.placeholder.com/150"
  },
];

/// ✅ 더미 리뷰 데이터
List<Map<String, dynamic>> dummyReviews = [
  {
    "id": "r1",
    "reviewer": "김철수",
    "rating": 5,
    "content": "출퇴근 10분 중국어! 반신반의로 시작했지만 너무 좋았어요.",
    "createdAt": "2025-02-01T08:30:00Z"
  },
  {
    "id": "r2",
    "reviewer": "박영희",
    "rating": 4,
    "content": "영어 회화가 많이 늘었어요! 적극 추천합니다.",
    "createdAt": "2025-02-02T12:15:00Z"
  },
  {
    "id": "r3",
    "reviewer": "이정환",
    "rating": 5,
    "content": "투자 전문가님 덕분에 큰 도움을 받았습니다.",
    "createdAt": "2025-02-03T19:45:00Z"
  },
];
