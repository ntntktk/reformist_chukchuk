import 'package:lms_app/_chukchuk/model/coffeechat_review_model.dart';
import 'package:lms_app/_chukchuk/supabase/api/api_client.dart';
import 'package:logger/logger.dart';

class ReviewRepository {
  final ApiClient apiClient = ApiClient();

  /// ✅ 특정 멘토의 리뷰 목록 조회
  Future<List<CoffeeChatReview>> getMentorReviews(int mentorIdx) async {
    try {
      final response = await apiClient.get('/reviews/mentor/$mentorIdx');

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((review) => CoffeeChatReview.fromJson(review)).toList();
      } else {
        throw Exception("리뷰 가져오기 실패");
      }
    } catch (e) {
      Logger().e("❌ 리뷰 가져오기 실패: $e");
      return [];
    }
  }

  /// ✅ 리뷰 등록
  Future<bool> addReview({
    required int mentorIdx,
    required int menteeIdx,
    required String content,
    required double rating,
    required int sessionIdx,
  }) async {
    try {
      final response = await apiClient.post('/reviews/create', data: {
        'mentor_idx': mentorIdx,
        'mentee_idx': menteeIdx,
        'content': content,
        'rating': rating,
        'coffee_chat_request_form_idx': sessionIdx,
      });

      if ([200, 201].contains(response.statusCode)) {
        Logger().i("✅ 리뷰 등록 성공");
        return true;
      }
      return false;
    } catch (e) {
      Logger().e("❌ 리뷰 등록 실패: $e");
      return false;
    }
  }

  /// ✅ 단일 리뷰 조회
  Future<CoffeeChatReview?> getReview(String reviewId) async {
    try {
      final response = await apiClient.get('/reviews/$reviewId');
      if (response.statusCode == 200) {
        return CoffeeChatReview.fromJson(response.data);
      }
    } catch (e) {
      Logger().e("❌ 리뷰 상세 조회 실패: $e");
    }
    return null;
  }

  /// ✅ 특정 세션의 리뷰 목록 조회
  Future<List<CoffeeChatReview>> getReviewsBySession(int sessionIdx) async {
    try {
      final response = await apiClient.get('/reviews/session/$sessionIdx');

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((e) => CoffeeChatReview.fromJson(e)).toList();
      }
    } catch (e) {
      Logger().e("❌ 세션 리뷰 목록 조회 실패: $e");
    }
    return [];
  }

  /// ✅ 리뷰 존재 여부 (멘티 + 세션 기준)
  Future<bool> hasReview({
    required int sessionIdx,
    required int menteeIdx,
  }) async {
    try {
      final response = await apiClient.get('/reviews/exists', queryParams: {
        'requestFormIdx': sessionIdx,
        'menteeIdx': menteeIdx,
      });

      if (response.statusCode == 200) {
        return response.data['exists'] ?? false;
      }
    } catch (e) {
      Logger().e("❌ 리뷰 존재 여부 확인 실패: $e");
    }
    return false;
  }

  /// ✅ 멘토의 리뷰 통계 (리뷰 수, 평균 평점 등)
  Future<Map<String, dynamic>> getMentorReviewSummary(int mentorIdx) async {
    try {
      final response =
          await apiClient.get('/reviews/summary/mentor/$mentorIdx');

      if (response.statusCode == 200) {
        return response.data;
      }
    } catch (e) {
      Logger().e("❌ 리뷰 요약 정보 조회 실패: $e");
    }
    return {};
  }

  /// ✅ 리뷰 수정
  Future<bool> updateReview({
    required String reviewId,
    String? content,
    double? rating,
  }) async {
    try {
      final response = await apiClient.patch('/reviews/$reviewId', data: {
        if (content != null) 'content': content,
        if (rating != null) 'rating': rating,
      });

      return response.statusCode == 200;
    } catch (e) {
      Logger().e("❌ 리뷰 수정 실패: $e");
      return false;
    }
  }

  /// ✅ 리뷰 삭제
  Future<bool> deleteReview(String reviewId) async {
    try {
      final response = await apiClient.delete('/reviews/$reviewId');
      return response.statusCode == 200;
    } catch (e) {
      Logger().e("❌ 리뷰 삭제 실패: $e");
      return false;
    }
  }

  Future<List<CoffeeChatReview>> getReviewsWithMeta({
    int? mentorIdx,
    int? menteeIdx,
    int? requestFormIdx,
    int? limit,
    int? offset,
  }) async {
    try {
      final response = await apiClient.get('/reviews/meta', queryParams: {
        if (mentorIdx != null) 'mentorIdx': mentorIdx,
        if (menteeIdx != null) 'menteeIdx': menteeIdx,
        if (requestFormIdx != null) 'requestFormIdx': requestFormIdx,
        if (limit != null) 'limit': limit,
        if (offset != null) 'offset': offset,
      });

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((e) => CoffeeChatReview.fromJson(e)).toList();
      }
    } catch (e) {
      Logger().e("❌ 리뷰 메타 조회 실패: $e");
    }
    return [];
  }

  Future<List<CoffeeChatReview>> getReviewsByMentee(int menteeIdx) async {
    return await getReviewsWithMeta(menteeIdx: menteeIdx);
  }

  Future<List<CoffeeChatReview>> paginateReviews({
    required int mentorIdx,
    required int page,
    int pageSize = 10,
  }) async {
    final offset = (page - 1) * pageSize;
    return await getReviewsWithMeta(
      mentorIdx: mentorIdx,
      limit: pageSize,
      offset: offset,
    );
  }

  Future<List<CoffeeChatReview>> sortReviews({
    required int mentorIdx,
    required String sortBy, // 'rating' or 'date'
  }) async {
    return await getReviewsWithMeta(
      mentorIdx: mentorIdx,
      // sortBy: sortBy,
    );
  }
}

// class ReviewRepository {
//   final ApiClient apiClient = ApiClient();

//   /// **📌 특정 멘토의 리뷰 가져오기**
//   Future<List<CoffeeChatReview>> getMentorReviews(int mentorIdx) async {
//     try {
//       final response = await apiClient
//           .get('/reviews', queryParams: {'mentor_id': mentorIdx});

//       if (response.statusCode == 200) {
//         List<dynamic> data = response.data;
//         return data.map((review) => CoffeeChatReview.fromJson(review)).toList();
//       } else {
//         throw Exception("리뷰 가져오기 실패");
//       }
//     } catch (e) {
//       Logger().e("❌ 리뷰 가져오기 실패: $e");
//       return [];
//     }
//   }

//   /// **📌 리뷰 등록**
//   Future<bool> addReview({
//     required int mentorIdx,
//     required int menteeIdx,
//     required String content,
//     required double rating,
//     required String sessionId,
//   }) async {
//     try {
//       final response = await apiClient.post('/reviews/create', data: {
//         // final response = await apiClient.post('/reviews/add', data: {
//         'mentor_id': mentorIdx,
//         'mentee_id': menteeIdx,
//         'content': content,
//         'rating': rating,
//         'session_id': sessionId,
//       });

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         Logger().i("✅ 리뷰 등록 성공");
//         return true;
//       }
//       return false;
//     } catch (e) {
//       Logger().e("❌ 리뷰 등록 실패: $e");
//       return false;
//     }
//   }
// }
