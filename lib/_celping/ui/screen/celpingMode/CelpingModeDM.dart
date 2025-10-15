import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lms_app/_celping/data/activity-field/sub.dart';
import 'package:agora_rtc_engine/agora_rtc_engine.dart';
import 'package:lms_app/_celping/data/agora/agora.dart';
import 'package:lms_app/_celping/data/alarm/alarm.dart';
import 'package:lms_app/_celping/data/celping/requestForm.dart';
import 'package:lms_app/_celping/data/directMessage/directMessage.dart';
import 'package:lms_app/_celping/data/point/point.dart';
import 'package:lms_app/_celping/data/review/review.dart';
import 'package:lms_app/_celping/ui/config/timeStamp.dart';
import 'package:lms_app/_celping/ui/screen/celping/CelpingSetting.dart';
import 'package:lms_app/_celping/ui/widget/alarm/AlarmType.dart';
import 'package:lms_app/_celping/ui/widget/celping/ChatInput.dart';
import 'package:lms_app/_celping/ui/widget/celping/ChatRow.dart';
import 'package:lms_app/components/getCelpingTime.dart';
import 'package:logger/logger.dart';
import 'package:stomp_dart_client/stomp_dart_client.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
// import 'package:moment_dart/moment_dart.dart';
// import 'package:celping_app/services/celping_service.dart';
// import 'package:celping_app/widgets/chat_input.dart';
// import 'package:celping_app/widgets/chat_row.dart';
// import 'package:celping_app/widgets/celping_mode_bg.dart';
// import 'package:celping_app/widgets/celping_video_call.dart';
// import 'package:celping_app/widgets/celping_complete_btm_sheet.dart';
// import 'package:celping_app/widgets/celping_do_review.dart';
// import 'package:celping_app/widgets/bottom_sheet_cam_mic_setting.dart';
// import 'package:celping_app/widgets/celping_end_pop.dart';

class CelpingModeDM extends StatefulWidget {
  final Map<String, dynamic> routeArgs;

  const CelpingModeDM({Key? key, required this.routeArgs}) : super(key: key);

  @override
  State<CelpingModeDM> createState() => _CelpingModeDMState();
}

class _CelpingModeDMState extends State<CelpingModeDM> {
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // bool voiceState = false;
  // bool videoState = false;
  // bool endModalVisible = false;
  // String celpingTime = "00:00";

  // List<dynamic> messageList = [];
  // int messagePage = 0;
  // bool messageLast = false;

  // 아고라 관련 변수
  final String appId = 'f1f52b45e17a4cbd9ea59e83779cc001'; // 아고라 앱 ID
  List<int> peerIds = []; // 연결된 피어 ID
  int? messageId; // 메시지 ID

  // WebSocket 관련 변수
  late dynamic socket; // 소켓 연결
  dynamic client; // WebSocket 클라이언트

  // 화면 상태 변수
  bool moreActionView = false; // 추가 작업 보기 상태

  // 요청 폼 및 사용자 정보
  late Map<String, dynamic> requestForm; // 요청 폼 정보
  late Map<String, dynamic> userInfo; // 사용자 정보
  late Map<String, dynamic> selectCelperInfo; // 선택된 셀퍼 정보
  int? roomIdx; // DM 방 ID

  // 요청자 및 셀퍼 정보
  late Map<String, dynamic> requestFormOwner; // 요청자 정보
  late Map<String, dynamic> requestFormCelper; // 셀퍼 정보

  // 메시지 관련 변수
  List<dynamic> messageList = []; // 메시지 목록
  bool messageLast = false; // 마지막 메시지 여부
  int messagePage = 0; // 메시지 페이지 번호

  // 바텀시트 상태 관리
  bool sheetState = false; // 바텀시트 상태
  bool first = true; // 초기 상태 확인
  bool voiceState = false; // 음성 통화 상태
  bool videoState = false; // 영상 통화 상태
  bool camMicSetting = false; // 카메라/마이크 설정 상태
  String clickModeState = 'voice'; // 음성/영상 모드 상태

  // 셀핑 모드 변수
  Map<String, dynamic>? celpingModeSet; // 셀핑 모드 설정
  String videoChannelName = ''; // 영상 채널 이름

  // 셀퍼 포인트 및 시간 관리
  int celperPointBalance = 0; // 보유 셀피
  String dmTime = '00:00'; // 채팅 시간
  String celpingTime = '00:00'; // 셀핑 시간
  String remainTime = '10:00'; // 남은 시간
  bool dmCelpyGive = false; // 셀피 부여 여부
  bool celpingStart = false; // 셀핑 시작 여부
  bool celpingRestart = false; // 셀핑 재시작 여부

  // 상태 관리 변수
  bool dmStart = false; // 채팅 시작 여부
  bool isCelpingModeStart = false; // 셀핑 모드 1초 이상 실행 여부
  String? celpingStartTime; // 셀핑 시작 시간
  bool endModalVisible = false; // 종료 팝업 상태
  bool alreadyEnd = false; // 상대방 종료 여부
  bool isDmReceive = false; // DM 수신 상태
  bool soonEnd = false; // 종료 1분 전 상태
  bool oppoVideoViewVisible = true; // 상대방 비디오 보기 상태

  // 완료 및 리뷰 상태
  bool completeState = false; // 셀핑 완료 상태
  bool reviewSheetState = false; // 리뷰 바텀시트 상태
  String? celpingEndTime; // 셀핑 종료 시간

  // 퀵 셀핑 관련 변수
  String quickCelpy = ''; // 퀵 셀피 값
  String quickTime = ''; // 퀵 셀핑 시간
  bool isQuickCelping = false; // 퀵 셀핑 여부

  // 셀핑 결과 데이터
  int? resultBasicCelpy; // 기본 셀피 차감 값
  String? endClickCelpingTime; // 종료 버튼 클릭 시 셀핑 시간

  // 기타 상태 변수
  String chatTime = '00:00'; // 채팅 시간
  bool storageCheckFirst = false; // 스토리지 초기 상태 확인
  bool otherEndClick = false; // 상대방 종료 클릭 여부
  int uuid = 0;

  late RtcEngine _engine;

  int userIdx = 0;

  late StompClient _stompClient;

  late String userProfileName_;

  // 초기화 함수
  @override
  void initState() {
    super.initState();
    _initializeData();

    initStompClient('YOUR_SERVER', {});
  }

  // STOMP 클라이언트 초기화
  void initStompClient(String serverUrl, Map<String, String> connectHeaders) {
    _stompClient = StompClient(
      config: StompConfig(
        url: serverUrl,
        stompConnectHeaders: connectHeaders, // 연결 시 사용할 헤더
        webSocketConnectHeaders: connectHeaders,
        onConnect: _onConnect,
        onWebSocketError: (error) => print('WebSocket Error: $error'),
        onStompError: (frame) => print('STOMP Error: ${frame.body}'),
        onDisconnect: (frame) => print('Disconnected: ${frame.body}'),
        reconnectDelay: const Duration(seconds: 5), // 자동 재연결
        heartbeatOutgoing: const Duration(seconds: 10),
        heartbeatIncoming: const Duration(seconds: 10),
      ),
    );

    _stompClient.activate();
  }

  // 연결 성공 시 콜백
  void _onConnect(StompFrame frame) {
    print('STOMP Connected: ${frame.headers}');
  }

  // 메시지 구독
  void subscribe(String destination, Function(StompFrame) callback) {
    if (_stompClient.connected) {
      _stompClient.subscribe(
        destination: destination,
        callback: callback,
      );
    } else {
      print('STOMP Client is not connected.');
    }
  }

  // 메시지 전송
  void sendMessage(String destination, String message) {
    if (_stompClient.connected) {
      _stompClient.send(
        destination: destination,
        body: message,
      );
    } else {
      print('STOMP Client is not connected.');
    }
  }

  // 연결 해제
  void disconnect() {
    _stompClient.deactivate();
    print('STOMP Client disconnected.');
  }

  // 퀵 셀피 타임 설정 함수
  Future<void> settingQuickCelpyTime() async {
    final response = await apiClient.get(
      '/billing/1',
      // Uri.parse('YOUR_API_ENDPOINT/billing/1'),
    ); // API 엔드포인트 수정 필요
    if (response.statusCode == 200) {
      final data = json.decode(response.data);
      quickCelpy = data['content'][0]['quickCelpy'].toString();
      quickTime = data['content'][0]['quickTime'].toString();
    } else {
      throw Exception('Failed to load billing data');
    }
  }

  // Celper 정보 가져오기
  Future<void> getCelper() async {
    if (userInfo['idx'] == null) return;

    final response = await apiClient.get(
      '/celper/${userInfo['idx']}',
      // Uri.parse(
      //   'YOUR_API_ENDPOINT/celper/${userInfo['idx']}',
    ); // API 엔드포인트 수정 필요

    if (response.statusCode == 200) {
      final data = json.decode(response.data);
      celperPointBalance = data['pointBalance'];
    } else {
      throw Exception('Failed to load Celper data');
    }
  }

  // Agora 및 Direct Message 초기화 함수
  Future<void> initAgoraAndDm() async {
    _engine = createAgoraRtcEngine();
    await _engine.initialize(RtcEngineContext(appId: appId));

    // await RtcEngine.createWithContext(RtcEngineContext(appId: appId));
    messageId = await _engine.createDataStream(
        DataStreamConfig(syncWithAudio: false, ordered: false));

    final Map<String, dynamic> ownerAndCelper =
        getOwnerAndCelper(requestForm, selectCelperInfo); // 요청자 및 셀퍼 정보 가져오기
    // _getOwnerAndCelper();
    final dmRoomData =
        await getDMRoom(ownerAndCelper['owner'], ownerAndCelper['celper'], 0);
    // _getDMRoom(ownerAndCelper['owner'], ownerAndCelper['celper']);

    await initDMList(
      dmRoomData['tmpRoomIdx'],
      // CelpingService(apiClient: apiClient),
    );
    // _initDMList(dmRoomData['tmpRoomIdx']);

    String tmpChannelName = dmRoomData['tmpChannelName'] ?? '';
    // generateChannelName();
    // _generateChannelName();
    if (dmRoomData['tmpAgoraToken'] != null) {
      await initAgora(
        appId: appId,
        roomIdx: dmRoomData['tmpRoomIdx'],
        token: dmRoomData['tmpAgoraToken'],
        channelName:
            // _initAgora(dmRoomData['tmpRoomIdx'], dmRoomData['tmpAgoraToken'],
            tmpChannelName,
        userIdx: userIdx,
        onUserJoined: (int uid) {
          peerIds.add(uid);
        },
        onUserOffline: (int uid) {
          peerIds.remove(uid);
        },
        onJoinChannelSuccess: (int uid) {
          peerIds.add(uid);
        },
      );
    } else {
      final agoraToken = await getToken(
        // userInfo['idx'],
        tmpChannelName,
      );
      // _getToken(userInfo['idx'], tmpChannelName);
      await updateDMRoom(
          roomIdx: dmRoomData['tmpRoomIdx'],
          token: agoraToken ?? '',
          channelName: tmpChannelName);
      // _updateDMRoom(dmRoomData['tmpRoomIdx'], agoraToken, tmpChannelName);
      await initAgora(
        appId: appId,
        roomIdx: dmRoomData['tmpRoomIdx'],
        token: agoraToken ?? '',
        channelName: tmpChannelName,
        userIdx: userIdx,
        onUserJoined: (int uid) {
          peerIds.add(uid);
        },
        onUserOffline: (int uid) {
          peerIds.remove(uid);
        },
        onJoinChannelSuccess: (int uid) {
          peerIds.add(uid);
        },
      );
      // _initAgora(dmRoomData['tmpRoomIdx'], agoraToken, tmpChannelName);
    }
  }

  Future<void> _initializeData() async {
    try {
      // 초기 데이터 가져오기
      final roomData = await DMService(apiClient: apiClient)
          .getDirectMessageRooms(widget.routeArgs);
      if (roomData?.data.isNotEmpty) {
        setState(() {
          messageList = roomData?.data['messages'];
        });
      }
    } catch (e) {
      print('Error initializing data: $e');
    }
  }

  // 메시지 목록 가져오기
  Future<void> _fetchMessages() async {
    try {
      if (messageLast) return;
      final messages = await DMService(apiClient: apiClient)
          .getDirectMessages(messagePage, 10, 0);
      setState(() {
        messageList.addAll(messages?.data['content']);
        messageLast = messages?.data['last'];
        messagePage += 1;
      });
    } catch (e) {
      print('Error fetching messages: $e');
    }
  }

  // 채팅 메시지 전송
  Future<void> _sendMessage(String message) async {
    try {
      await DMService(apiClient: apiClient).postDirectMessageRooms({
        'message': message,
        'type': 'TEXT',
      });
      setState(() {
        messageList.insert(0, {'type': 'TEXT', 'message': message});
        _chatController.clear();
      });
    } catch (e) {
      print('Error sending message: $e');
    }
  }

  /// 요청자와 셀퍼를 구분하는 함수
  Map<String, dynamic> getOwnerAndCelper(
      Map<String, dynamic> requestForm, Map<String, dynamic> selectCelperInfo) {
    late Map<String, dynamic> owner;
    late Map<String, dynamic> celper;

    if (requestForm['celper']['idx'] == userIdx) {
      owner = requestForm['celper'];
      celper = selectCelperInfo;
    } else {
      owner = requestForm['celper'];
      celper = {'idx': userIdx};
    }

    return {'owner': owner, 'celper': celper};
  }

  /// DM 방 가져오기 또는 생성
  Future<Map<String, dynamic>> getDMRoom(Map<String, dynamic> owner,
      Map<String, dynamic> celper, int requestFormIdx) async {
    try {
      final data = {
        'celperUserIdx': owner['idx'],
        'celperIdx': celper['idx'],
        'requestFormIdx': requestFormIdx,
      };

      final response =
          await DMService(apiClient: apiClient).getDirectMessageRooms(data);

      if (response != null && response.data['content'].isNotEmpty) {
        final roomInfo = response.data['content'][0];
        return {
          'roomIdx': roomInfo['idx'],
          'agoraToken':
              roomInfo['agoraToken'] != 'x' ? roomInfo['agoraToken'] : null,
          'channelName':
              roomInfo['channelName'] != 'x' ? roomInfo['channelName'] : null,
        };
      }

      // 방 생성
      final createResponse =
          await DMService(apiClient: apiClient).postDirectMessageRooms(data);
      return {
        'roomIdx': createResponse?.data['idx'],
        'agoraToken': null,
        'channelName': null,
      };
    } catch (e) {
      Logger().e("getDMRoom 에러: $e");
      return {'roomIdx': null, 'agoraToken': null, 'channelName': null};
    }
  }

  /// DM 구독
  void subscribeDMRoom(
      int roomIdx, Function(Map<String, dynamic>) onMessageReceived) {
    _stompClient.subscribe(
      destination: '/subscribe/chat/room/$roomIdx',
      callback: (StompFrame frame) {
        if (frame.body != null) {
          final content = json.decode(frame.body!);
          onMessageReceived(content);
        }
      },
    );
  }

  /// DM 조인 메시지 전송
  Future<void> sendJoinDM(int roomIdx) async {
    final joinData = json.encode({
      'roomIdx': roomIdx,
      'type': 'TEXT',
      'writeCelperIdx': userIdx,
      'messageType': 'JOIN',
      'message': '$profileName 님이 입장하셨습니다.',
    });

    _stompClient.send(
      destination: '/publish/chat/join',
      body: joinData,
    );

    final chatData = json.encode({
      'roomIdx': roomIdx,
      'type': 'TEXT',
      'writeCelperIdx': userIdx,
      'messageType': 'CHAT',
      'message': '$profileName 님이 입장하셨습니다.',
    });

    _stompClient.send(
      destination: '/publish/chat/message',
      body: chatData,
    );
  }

  /// DM 메시지 전송
  Future<void> sendDM(int roomIdx, Map<String, dynamic> data) async {
    final messageData = json.encode({
      'roomIdx': roomIdx,
      'type': data['type'] ?? 'TEXT',
      'writeCelperIdx': userIdx,
      'messageType': 'CHAT',
      'message': data['message'],
    });

    _stompClient.send(
      destination: '/publish/chat/message',
      body: messageData,
    );
  }

  Future<void> initDMList(int dmRoomIdx) async {
    // Future<void> initDMList(int dmRoomIdx, CelpingService celpingService) async {
    try {
      final response = await DMService(apiClient: apiClient).getDirectMessages(
        0,
        10,
        dmRoomIdx,
      );

      if (response?.statusCode == 200) {
        final data = response?.data['content'] ?? [];
        final filteredData = data.where((item) => item != null).toList();

        setState(() {
          messageList = filteredData;
          messageLast = response?.data['last'] ?? true;
          messagePage = 1; // 다음 페이지로 업데이트
        });
      } else {
        print("initDMList 실패: ${response?.statusCode}");
      }
    } catch (e) {
      print("initDMList 에러: $e");
    }
  }

  Future<void> moreDMList(int dmRoomIdx) async {
    // Future<void> moreDMList(int dmRoomIdx, CelpingService celpingService) async {
    if (messageLast) {
      print("더 이상 불러올 메시지가 없습니다.");
      return;
    }

    try {
      final response = await DMService(apiClient: apiClient).getDirectMessages(
        messagePage,
        10,
        dmRoomIdx,
      );

      if (response?.statusCode == 200) {
        final data = response?.data['content'] ?? [];

        setState(() {
          messageList.addAll(data);
          messageLast = response?.data['last'] ?? true;
          messagePage += 1; // 페이지 증가
        });
      } else {
        print("moreDMList 실패: ${response?.statusCode}");
      }
    } catch (e) {
      print("moreDMList 에러: $e");
    }
  }

  Future<void> moteAction(
    int roomIdx,
    // CelpingService celpingService,
  ) async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile == null) {
        print("이미지 선택 취소됨.");
        return;
      }

      final filePath = pickedFile.path;
      final fileName = filePath.split('/').last;

      final response = await sendGalleryFile(
        // celpingService.sendGalleryFile(
        roomIdx: roomIdx,
        userProfileName: userProfileName_,
        stompDestination: '/publish/chat/message',
        sendStompMessage: sendDM,
        context: context,
        // filePath: filePath,
        // fileName: fileName,
      );

      if (response?.statusCode == 201) {
        print("파일 전송 성공: ${response?.data}");
      } else {
        print("파일 전송 실패: ${response?.statusCode}");
      }
    } catch (e) {
      print("moteAction 에러: $e");
    }
  }

  Future<Response?> sendGalleryFile({
    // Future<void> sendGalleryFile({
    required int roomIdx,
    required String userProfileName,
    required String stompDestination,
    required Function sendStompMessage,
    required BuildContext context,
  }) async {
    final ImagePicker picker = ImagePicker();

    try {
      // 갤러리에서 이미지 선택
      final XFile? pickedFile =
          await picker.pickImage(source: ImageSource.gallery);

      if (pickedFile == null) {
        // 이미지 선택 취소됨
        return null;
      }

      final String filePath = pickedFile.path;
      final String fileName =
          '$userProfileName_${DateTime.now().toIso8601String()}.jpeg';

      // 이미지 파일 준비
      final FormData formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath, filename: fileName),
      });

      // S3 업로드
      final Dio dio = Dio();
      const String uploadUrl = 'https://your-s3-upload-url.com'; // S3 업로드 URL
      const Map<String, String> headers = {
        'x-amz-acl': 'public-read',
        'Content-Type': 'multipart/form-data',
      };

      final response = await dio.post(
        uploadUrl,
        data: formData,
        options: Options(headers: headers),
      );

      if (response.statusCode == 201) {
        // 업로드 성공
        final String uploadedFileUrl = response.data['url'];

        // STOMP 메시지 전송
        final Map<String, dynamic> messageData = {
          'roomIdx': roomIdx,
          'type': 'FILE',
          'messageType': 'CHAT',
          'message': uploadedFileUrl,
        };

        sendStompMessage(
          stompDestination,
          messageData,
        );
      } else {
        // 업로드 실패
        throw Exception('S3 업로드 실패: ${response.statusMessage}');
      }
    } catch (e) {
      print('sendGalleryFile 에러: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('파일 전송 중 오류가 발생했습니다. 다시 시도해주세요.')),
      );
    }
    return null;
  }

  Future<String> transOriginalUri(File imageFile) async {
    try {
      // 이미지 파일 읽기
      final img.Image? originalImage =
          img.decodeImage(imageFile.readAsBytesSync());
      if (originalImage == null) {
        throw Exception("이미지를 디코딩할 수 없습니다.");
      }

      // 이미지 크기 조정 (높이 720, 비율 유지)
      final int newHeight = 720;
      final int newWidth =
          (originalImage.width * (720 / originalImage.height)).round();
      final img.Image resizedImage = img.copyResize(
        originalImage,
        height: newHeight,
        width: newWidth,
      );

      // 임시 디렉토리에 파일 저장
      final Directory tempDir = await getTemporaryDirectory();
      final String fileName =
          path.basenameWithoutExtension(imageFile.path) + '_resized.jpg';
      final File resizedFile = File(path.join(tempDir.path, fileName));

      resizedFile.writeAsBytesSync(img.encodeJpg(resizedImage, quality: 100));

      // 새 이미지 파일의 경로 반환
      return resizedFile.path;
    } catch (e) {
      print("transOriginalUri 에러: $e");
      rethrow;
    }
  }

  Future<void> updateDMRoom({
    required int roomIdx,
    required String token,
    required String channelName,
  }) async {
    try {
      // CelpingService를 사용하여 DM 방 정보 업데이트 요청
      final response =
          await DMService(apiClient: apiClient).putDirectMessageRooms({
        'roomIdx': roomIdx,
        'channelName': channelName,
        'agoraToken': token,
      });

      // 응답 처리
      if (response?.statusCode == 200) {
        Logger().i('DM 방 정보가 성공적으로 업데이트되었습니다.');
      } else {
        Logger().w(
          'DM 방 정보 업데이트 실패. 상태 코드: ${response?.statusCode}',
        );
      }
    } catch (e) {
      Logger().e('updateDMRoom 에러: $e');
      rethrow;
    }
  }

  // 음성 연결 활성화 (Voice On)
  Future<void> voiceOn({
    required Function setVoiceState,
    required Function setSheetState,
    required Function sendDM,
    required Function snapToIndex,
    required Function setSnapPoints,
    required ValueNotifier<bool> first,
  }) async {
    if (first.value) {
      first.value = false;
    }

    await _engine?.enableAudio(); // 음성 연결 활성화
    Logger().i("음성 연결 활성화");

    // 음성통화 요청 메시지 전송
    await sendDM({
      'type': 'VOICECALLON',
      'message': '음성통화를 요청합니다.',
    });

    setSheetState(true);
    setVoiceState(true);
    await setSnapPoints(['95%']);
    snapToIndex(0);
  }

  // 음성 수락 (Voice Receive)
  Future<void> voiceReceive({
    required Function setVoiceState,
    required Function setSheetState,
    required Function sendDM,
    required Function snapToIndex,
    required Function setSnapPoints,
    required ValueNotifier<bool> first,
  }) async {
    if (first.value) {
      first.value = false;
    }

    await _engine?.enableAudio(); // 음성 연결 활성화
    Logger().i("음성 연결 수락");

    // 음성통화 수락 메시지 전송
    await sendDM({
      'type': 'VOICECALLRECEIVE',
      'message': '음성통화를 수락합니다.',
    });

    setSheetState(true);
    setVoiceState(true);
    await setSnapPoints(['95%']);
    snapToIndex(0);
  }

  // 음성 연결 비활성화 (Voice Off)
  Future<void> voiceOff({
    required Function setVoiceState,
    required Function setSheetState,
    required Function sendDM,
    required Function closeBottomSheet,
  }) async {
    setSheetState(false);
    setVoiceState(false);
    closeBottomSheet();

    await _engine?.disableAudio(); // 음성 연결 비활성화
    await _engine?.disableVideo(); // 비디오 비활성화 (필요 시)

    Logger().i("음성 연결 종료");

    // 음성통화 종료 메시지 전송
    await sendDM({
      'type': 'VOICECALLOFF',
      'message': '음성통화를 종료합니다.',
    });
  }

  // 음성 연결 종료 수신 처리 (Voice Off Receive)
  Future<void> voiceOffReceive({
    required Function setVoiceState,
    required Function setSheetState,
    required Function closeBottomSheet,
  }) async {
    setSheetState(false);
    setVoiceState(false);
    closeBottomSheet();

    await _engine?.disableAudio(); // 음성 연결 비활성화
    await _engine?.disableVideo(); // 비디오 비활성화 (필요 시)

    Logger().i("음성 연결 종료 수신 처리 완료");
  }

  // 영상 연결 활성화 (Video On)
  Future<void> videoOn({
    required Function setVideoState,
    required Function setSheetState,
    required Function sendDM,
    required Function snapToIndex,
    required Function setSnapPoints,
    required ValueNotifier<bool> first,
  }) async {
    if (first.value) {
      first.value = false;
    }

    // 영상 연결 설정
    await _engine?.enableVideo();
    await _engine?.enableAudio();
    await _engine?.switchCamera();
    await _engine?.setEnableSpeakerphone(true);
    Logger().i("영상 연결 활성화 완료");

    // 영상 통화 요청 메시지 전송
    await sendDM({
      'type': 'VIDEOCALLON',
      'message': '영상통화를 요청합니다.',
    });

    setSheetState(true);
    setVideoState(true);
    await setSnapPoints(['95%']);
    snapToIndex(0);
  }

  // 영상 수락 (Video Receive)
  Future<void> videoReceive({
    required Function setVideoState,
    required Function setSheetState,
    required Function sendDM,
    required Function snapToIndex,
    required Function setSnapPoints,
    required ValueNotifier<bool> first,
  }) async {
    if (first.value) {
      first.value = false;
    }

    // 영상 연결 설정
    await _engine?.enableVideo();
    await _engine?.enableAudio();
    await _engine?.switchCamera();
    await _engine?.setEnableSpeakerphone(true);
    Logger().i("영상 연결 수락 완료");

    // 영상 통화 수락 메시지 전송
    await sendDM({
      'type': 'VIDEOCALLRECEIVE',
      'message': '영상통화를 수락합니다.',
    });

    setSheetState(true);
    setVideoState(true);
    await setSnapPoints(['95%']);
    snapToIndex(0);
  }

  // 영상 연결 비활성화 (Video Off)
  Future<void> videoOff({
    required Function setVideoState,
    required Function setSheetState,
    required Function sendDM,
    required Function closeBottomSheet,
  }) async {
    setSheetState(false);
    setVideoState(false);
    closeBottomSheet();

    // 영상 및 음성 연결 비활성화
    await _engine?.disableAudio();
    await _engine?.disableVideo();
    Logger().i("영상 연결 종료");

    // 영상 통화 종료 메시지 전송
    await sendDM({
      'type': 'VIDEOCALLOFF',
      'message': '영상통화를 종료합니다.',
    });
  }

  // 영상 종료 수신 처리 (Video Off Receive)
  Future<void> videoOffReceive({
    required Function setVideoState,
    required Function setSheetState,
    required Function closeBottomSheet,
  }) async {
    setSheetState(false);
    setVideoState(false);
    closeBottomSheet();

    // 영상 및 음성 연결 비활성화
    await _engine?.disableAudio();
    await _engine?.disableVideo();
    Logger().i("영상 연결 종료 수신 처리 완료");
  }

  // Agora 초기화 및 채널 연결
  Future<void> initAgora({
    required String appId,
    required int roomIdx,
    required String token,
    required String channelName,
    required int userIdx,
    required Function(int) onUserJoined,
    required Function(int) onUserOffline,
    required Function(int) onJoinChannelSuccess,
  }) async {
    try {
      // Agora 엔진 생성 및 초기화
      _engine = createAgoraRtcEngine();
      await _engine.initialize(RtcEngineContext(appId: appId));
      Logger().i("Agora 엔진 초기화 완료");

      // 채널 참가
      await _engine.joinChannel(
        token: token,
        channelId: channelName,
        uid: userIdx,
        options: const ChannelMediaOptions(),
      );
      Logger().i("채널 참가: $channelName");

      // 채널 참가 성공 이벤트 리스너
      _engine.registerEventHandler(RtcEngineEventHandler(
        onJoinChannelSuccess: (connection, elapsed) {
          Logger().i(
              "채널 참가 성공: ${connection.channelId}, UID: ${connection.localUid}");
          onJoinChannelSuccess(connection.localUid!);
        },
        onUserJoined: (connection, remoteUid, elapsed) {
          Logger().i("사용자 입장: UID: $remoteUid");
          onUserJoined(remoteUid);
        },
        onUserOffline: (connection, remoteUid, reason) {
          Logger().i("사용자 퇴장: UID: $remoteUid, 이유: $reason");
          onUserOffline(remoteUid);
        },
      ));

      // 기본적으로 오디오 및 비디오 비활성화
      await _engine.disableAudio();
      await _engine.disableVideo();
      Logger().i("오디오 및 비디오 비활성화 완료");
    } catch (e) {
      Logger().e("Agora 초기화 에러: $e");
    }
  }

  // Agora 채널 종료
  Future<void> endAgora({required RtcEngineEventHandler eventHandler}) async {
    try {
      // Agora 채널 나가기
      await _engine.leaveChannel();
      Logger().i("Agora 채널 종료");

      // 모든 리스너 제거
      _engine.unregisterEventHandler(
        eventHandler,
      );
      Logger().i("Agora 리스너 제거 완료");

      // Agora 엔진 파괴
      await _engine.release();
      Logger().i("Agora 엔진 파괴 완료");
    } catch (e) {
      Logger().e("Agora 채널 종료 중 에러 발생: $e");
    }
  }

  // Agora 비디오 종료 클릭
  Future<void> videoEndClick() async {
    try {
      // 비디오 종료 로직 호출
      await disableVideo();
      Logger().i("비디오 종료 완료");
    } catch (e) {
      Logger().e("비디오 종료 중 에러 발생: $e");
    }
  }

  // 비디오 비활성화
  Future<void> disableVideo() async {
    try {
      await _engine.disableVideo();
      Logger().i("비디오 비활성화 완료");
    } catch (e) {
      Logger().e("비디오 비활성화 중 에러 발생: $e");
    }
  }

  // Agora 보이스/비디오 종료 후 UI 업데이트
  void closeBottomSheet(Function() setIsDmReceive, BuildContext context) {
    try {
      // DM 수신 상태를 false로 변경
      setIsDmReceive();

      // Bottom Sheet 닫기
      Navigator.of(context).pop();
      Logger().i("Bottom Sheet 닫기 완료");
    } catch (e) {
      Logger().e("Bottom Sheet 닫기 중 에러 발생: $e");
    }
  }

  void moveSetting({
    required BuildContext context,
    required bool isQuickCelping,
    required int quickCelpy,
    required int? celpy,
    required DateTime celpingStartTime,
    required String celpingTime,
    required bool dmCelpyGive,
    required bool isCelpingModeStart,
    required dynamic requestFormOwner,
    required dynamic requestFormCelper,
    required dynamic requestForm,
  }) {
    // 현재 시간 가져오기
    DateTime nowTime = DateTime.now();

    // 선택된 Celpy 계산
    int choiceCelpy = isQuickCelping
        ? quickCelpy // 퀵 셀핑이면 퀵 셀피로 계산
        : (celpy ?? 5); // 지정된 셀피가 없으면 기본값 5 사용

    // 화면 이동
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CelpingSettingScreen(
          requestFormOwner: requestFormOwner, // 요청자 정보 전달
          requestFormCelper: requestFormCelper, // 셀퍼 정보 전달
          requestForm: requestForm, // 요청 폼 정보 전달
          celpingStartTime: celpingStartTime, // 셀핑 시작 시간 전달
          celpingTime: celpingTime, // 셀핑 시간 전달
          dmCelpyGive: dmCelpyGive, // DM 셀피 여부 전달
          choiceCelpy: choiceCelpy, // 선택된 셀피 전달
          isCelpingModeStart: isCelpingModeStart, // 셀핑 모드 시작 여부 전달
        ),
      ),
    );
  }

  Future<void> modeChange(String flag) async {
    // `flag` 값에 따라 모드 전환: 'voice'는 음성 모드로 전환, 그렇지 않으면 영상 모드로 전환
    if (flag == 'voice') {
      // 영상 모드를 종료하고 음성 모드로 전환
      await videoOff(
          setVideoState: () {},
          // setVideoState,
          setSheetState: () {},
          // setSheetState,
          sendDM: sendDM,
          closeBottomSheet: closeBottomSheet); // 영상 모드 종료 함수 호출
      Future.delayed(const Duration(seconds: 1), () async {
        await voiceOn(
          setVoiceState: () {},
          // setVoiceState,
          setSheetState: () {},
          // setSheetState,
          sendDM: sendDM,
          snapToIndex: () {},
          // snapToIndex,
          setSnapPoints: () {},
          // setSnapPoints,
          first: ValueNotifier<bool>(true),
          // first, // 1초 대기 후 음성 모드 시작 함수 호출
        ); // 1초 대기 후 음성 모드 시작 함수 호출
      });
    } else {
      // 음성 모드를 종료하고 영상 모드로 전환
      await voiceOff(
        setVoiceState: () {},
        // setVoiceState,
        setSheetState: () {},
        // setSheetState,
        sendDM: sendDM,
        closeBottomSheet: closeBottomSheet,
      ); // 음성 모드 종료 함수 호출
      Future.delayed(const Duration(seconds: 1), () async {
        await videoOn(
          setVideoState: () {},
          // setVideoState,
          setSheetState: () {},
          // setSheetState,
          sendDM: sendDM,
          snapToIndex: () {},
          // snapToIndex,
          setSnapPoints: () {},
          // setSnapPoints,
          first: ValueNotifier<bool>(true),
          // first, // 1초 대기 후 영상 모드 시작 함수 호출
        ); // 1초 대기 후 영상 모드 시작 함수 호출
      });
    }
  }

  Future<void> celCompleteSheet({
    required BuildContext context,
    required bool dmCelpyGive,
    required String celpingTime,
    required bool isCelpingModeStart,
    required bool alreadyEnd,
    required int requestFormIdx,
    required int requestFormCelpy,
    required String celpingStartTime,
    required Function sendDM,
    required Function completeSheetOpen,
    required Function goBack,
  }) async {
    // 종료 모달 닫기
    Navigator.pop(context);

    int totalCelpy = 0;

    // 기본 셀피 계산
    if (dmCelpyGive) {
      totalCelpy += 3; // 기본 채팅 요금
    }

    // 셀핑 시간 계산
    final tempM = int.parse(celpingTime.split(":")[0]);
    final tempS = int.parse(celpingTime.split(":")[1]);
    final tempCelpy = requestFormCelpy == 0 ? 5 : requestFormCelpy;

    if (tempS > 0) {
      totalCelpy += tempCelpy;
    }
    if (tempM > 0) {
      totalCelpy += (tempM ~/ 10) * tempCelpy; // 10분 단위로 셀피 계산
    }

    // 셀핑 종료 메시지 전송
    await sendDM({
      'type': 'CELPINGEND',
      'message': '셀핑을 종료했습니다.',
    });

    // 상대방이 들어오지 않았거나, 들어와도 1분 안 지난 경우
    if (!dmCelpyGive && !isCelpingModeStart) {
      goBack();
      return;
    }

    // 이미 종료된 경우, 완료 시트를 열고 종료
    if (alreadyEnd) {
      await completeSheetOpen();
      return;
    }

    // 종료 시간 계산
    final DateTime now = DateTime.now();
    final String celpingEndTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);

    final requestData = {
      'isComplete': true,
      'startTime': celpingStartTime,
      'endTime': celpingEndTime,
      'celpingTime': celpingTime,
      'deductionCelpy': totalCelpy,
    };

    // 요청서 업데이트
    final putResponse = await RequestFormService(apiClient: apiClient)
        .putRequestForm(requestFormIdx, requestData);
    if (putResponse?.statusCode == 200) {
      print('Request form updated successfully.');
    }

    // 포인트 차감 처리
    final pointData = {
      'type': 'SUPPORTUSE',
      'content': '셀핑요청지원',
      'fromCelperIdx': requestFormIdx, // 요청자 ID
      'balance': totalCelpy,
    };

    final pointResponse = await PointService(apiClient: apiClient)
        .putPoint(requestFormIdx, pointData);
    if (pointResponse?.statusCode == 201) {
      print('Points deducted successfully.');
    }

    // 완료 시트 열기
    await completeSheetOpen();
  }

  Future<void> completeSheetOpen({
    required DateTime celpingStartTime,
    required Function setEndClickCelpingTime,
    required Function setCelpingEndTime,
    required Function setSnapPoints,
    required Function setSheetState,
    required Function setCompleteState,
    required Function setReviewSheetState,
    required Function setCamMicSetting,
    required GlobalKey<ScaffoldState> voiceBottomSheetKey,
    // required GlobalKey<BottomSheetState> voiceBottomSheetKey,
  }) async {
    final DateTime nowTime = DateTime.now();

    // 셀핑 소요 시간 계산
    final tempCelpingTime = getCalDateTimeCelpingMode(
      celpingStartTime.toIso8601String(),
      nowTime,
    );
    await setEndClickCelpingTime(tempCelpingTime);

    // 종료 시간 설정
    final endTime = getEndTime(celpingStartTime, tempCelpingTime);
    await setCelpingEndTime(endTime);

    // UI 업데이트
    await setSnapPoints(['75%']);
    await setSheetState(true);
    await setCompleteState(true);
    await setReviewSheetState(false);
    await setCamMicSetting(false);
    // TODO: CP snapToIndex 추가
    // voiceBottomSheetKey.currentState?.snapToIndex(0);
  }

// 상대방 비디오 보기 상태를 설정하고 메시지를 전송
  Future<void> myLocalViewClick(bool flag, Function sendDM) async {
    // flag 상태에 따라 상대방 비디오 보기를 활성화하거나 비활성화
    await sendDM({
      'type': 'OPPOVIEWVISIBLE', // 메시지 유형
      'message': flag, // 상대방 비디오 보기 상태 (true/false)
    });
  }

// 리뷰 완료 화면 표시
  void doCompleteReview(ValueNotifier<bool> reviewSheetState) {
    // 리뷰 시트를 활성화
    reviewSheetState.value = true;
  }

  Future<void> btmSheetClose({
    required String reviewMessage,
    required int starValue,
    required ValueNotifier<bool> sheetState,
    required ValueNotifier<bool> isFirst,
    required GlobalKey voiceBottomSheetKey,
    required Map<String, dynamic> userInfo,
    required Map<String, dynamic> requestFormOwner,
    required Map<String, dynamic> requestFormCelper,
    required Map<String, dynamic> requestForm,
    required NavigatorState navigator,
  }) async {
    // 리뷰 남기기 모달 내림
    sheetState.value = false; // 모달 상태 비활성화
    isFirst.value = true; // 첫 번째 상태로 초기화
    // TODO: CP snapToIndex 추가
    // voiceBottomSheetKey.currentState?.snapToIndex(0); // 보텀 시트 초기화

    // 상대방 정보 설정
    final oppoInfo = userInfo['idx'] == requestFormOwner['idx']
        ? requestFormCelper
        : requestFormOwner;

    // 리뷰 데이터 생성
    final postReviewDto = {
      'targetCelperIdx': oppoInfo['idx'], // 상대방
      'celperIdx': userInfo['idx'], // 사용자
      'content': reviewMessage, // 리뷰 내용
      'score': starValue, // 리뷰 점수
      'requestFormIdx': requestForm['idx'], // 요청서 ID
    };

    // 리뷰 등록 요청
    final res =
        await ReviewService(apiClient: apiClient).postReview(postReviewDto);

    if (res?.statusCode == 201) {
      // 리뷰 성공 시 알람 전송
      await AlarmService(apiClient: apiClient).sendAlarm({
        'alarmType': AlarmType.REVIEW, // 알람 타입
        'title': '${userInfo['profileName']}님이', // 알람 제목
        'content': AlarmContent.REVIEW, // 알람 내용
        'celperIdx': userInfo['idx'], // 사용자 ID
        'requestFormIdx': requestForm['idx'], // 요청서 ID
        'targetCelperIdx': oppoInfo['idx'], // 상대방 ID
      });

      // 홈 화면으로 이동
      navigator.pushNamedAndRemoveUntil('Home', (route) => false);
    } else {
      // 리뷰 등록 실패 시 처리
      navigator.pushNamedAndRemoveUntil('Home', (route) => false);
    }
  }

  // 셀핑 모드 시작 함수
  Future<void> celpingModeStart(Map<String, dynamic> data) async {
    // 데이터 예시: {"camOn": false, "micOn": true, "reverseCamOn": true, "shareOn": false, "clickModeState": 'voice'}

    // 셀핑 모드 설정 (UI 업데이트를 위해 상태 저장)
    setCelpingModeSet(data);

    // clickModeState에 따라 작업 실행
    if (data['clickModeState'] == 'voiceOn') {
      await voiceOn(
        setVoiceState: () {},
        // setVoiceState,
        setSheetState: () {},
        // setSheetState,
        sendDM: sendDM,
        snapToIndex: () {},
        // snapToIndex,
        setSnapPoints: () {},
        // setSnapPoints,
        first: ValueNotifier<bool>(true),
        // first, // 음성 모드 활성화 함수 호출
      ); // 음성 모드 활성화
    }
    if (data['clickModeState'] == 'videoOn') {
      await videoOn(
        setVideoState: () {},
        // setVideoState,
        setSheetState: () {},
        // setSheetState,
        sendDM: sendDM,
        snapToIndex: () {},
        // snapToIndex,
        setSnapPoints: () {},
        // setSnapPoints,
        first: ValueNotifier<bool>(true),
        // first, // 비디오 모드 활성화 함수 호출
      ); // 비디오 모드 활성화
    }
    if (data['clickModeState'] == 'voiceReceive') {
      await voiceReceive(
        setVoiceState: () {},
        // setVoiceState,
        setSheetState: () {},
        // setSheetState,
        sendDM: sendDM,
        snapToIndex: () {},
        // snapToIndex,
        setSnapPoints: () {},
        // setSnapPoints,
        first: ValueNotifier<bool>(true),
        // first, // 음성 모드 수신 함수 호출
      ); // 음성 모드 수신
    }
    if (data['clickModeState'] == 'videoReceive') {
      await videoReceive(
        setVideoState: () {},
        // setVideoState,
        setSheetState: () {},
        // setSheetState,
        sendDM: sendDM,
        snapToIndex: () {},
        // snapToIndex,
        setSnapPoints: () {},
        // setSnapPoints,
        first: ValueNotifier<bool>(true),
        // first, // 비디오 모드 수신 함수 호출
      ); // 비디오 모드 수신
    }
  }

// 셀핑 모드 설정 상태 관리 함수
  void setCelpingModeSet(Map<String, dynamic> data) {
    // 셀핑 모드 데이터 설정 (상태 저장 로직 구현 필요)
    print("셀핑 모드 설정: $data");
  }

// 음성 모드 설정 함수
  Future<void> voiceOnModeSetting() async {
    await dismissKeyboard(); // 키보드 닫기
    await setClickModeState('voiceOn'); // 음성 모드 상태 설정
    await camMicSettingClick(); // 카메라 및 마이크 설정 호출
  }

// 비디오 모드 설정 함수
  Future<void> videoOnModeSetting() async {
    await dismissKeyboard(); // 키보드 닫기
    await setClickModeState('videoOn'); // 비디오 모드 상태 설정
    await camMicSettingClick(); // 카메라 및 마이크 설정 호출
  }

// 카메라 및 마이크 설정 함수
  Future<void> camMicSettingClick() async {
    if (isFirstRun) {
      // 첫 실행 여부 확인
      isFirstRun = false;
    }

    setSheetState(true); // 바텀 시트 상태 설정
    setCamMicSetting(true); // 카메라 및 마이크 설정 활성화
    setSnapPoints(['70%']); // 바텀 시트 높이 설정
    // TODO: CP snapToIndex 추가
    // voiceBottomSheetKey.currentState?.snapToIndex(0); // 바텀 시트 스냅 포인트 설정
  }

// 음성 수신 모드 설정 함수
  Future<void> voiceReceiveModeSetting() async {
    await setClickModeState('voiceReceive'); // 음성 수신 모드 상태 설정
    await camMicSettingClick(); // 카메라 및 마이크 설정 호출
  }

// 비디오 수신 모드 설정 함수
  Future<void> videoReceiveModeSetting() async {
    await setClickModeState('videoReceive'); // 비디오 수신 모드 상태 설정
    await camMicSettingClick(); // 카메라 및 마이크 설정 호출
  }

// 키보드 닫기 함수
  Future<void> dismissKeyboard() async {
    FocusManager.instance.primaryFocus?.unfocus(); // 현재 포커스를 제거하여 키보드 닫기
  }

// 상태 관리 변수들
  bool isFirstRun = true; // 첫 실행 여부
// bool sheetState = false;
// bool camMicSetting = false;
  List<String> snapPoints = [];

  final String profileName = '홍길동'; // 프로필 이름
// GlobalKey<BottomSheetState> voiceBottomSheetKey = GlobalKey<BottomSheetState>();

// 상태 설정 함수들
  void setSheetState(bool state) {
    sheetState = state;
    print("Sheet State: $state");
  }

  void setCamMicSetting(bool state) {
    camMicSetting = state;
    print("Cam/Mic Setting: $state");
  }

  void setSnapPoints(List<String> points) {
    snapPoints = points;
    print("Snap Points: $points");
  }

  Future<void> setClickModeState(String mode) async {
    print("Click Mode State: $mode");
  }

  // Body 위젯 빌드
  // UI 빌드 함수
  Widget buildBody() {
    return Column(
      children: [
        buildHeader(),
        Expanded(
          child: buildChatList(),
        ),
        buildChatInput(),
      ],
    );
  }

  Widget buildHeader() {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 40),
      decoration: const BoxDecoration(color: Colors.blue),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 포인트 표시
          Row(
            children: [
              Text(
                '$celperPointBalance',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const Text(
                ' CELPY',
                style: TextStyle(fontSize: 14, color: Colors.white),
              ),
            ],
          ),
          // 모드 변경 버튼
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.mic),
                onPressed: () async => await setClickModeState('voiceOn'),
              ),
              IconButton(
                icon: const Icon(Icons.videocam),
                onPressed: () async => await setClickModeState('videoOn'),
              ),
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: () {
                  // 설정 화면 이동
                  Navigator.pushNamed(context, '/celping_setting');
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildChatList() {
    return ListView.builder(
      controller: ScrollController(),
      // scrollController,
      reverse: true,
      itemCount: messageList.length,
      itemBuilder: (context, index) {
        final message = messageList[index];
        return ChatRow(
          goCelperPrevP: () {
            Navigator.pushNamed(context, '/celper_prev_p');
          },
          chatItem: message,
          voiceReceive: () => setClickModeState('voiceReceive'),
          videoReceive: () => setClickModeState('videoReceive'),
        );
      },
    );
  }

  Widget buildChatInput() {
    return ChatInput(
      clickAddP: () {
        Navigator.pushNamed(context, '/add_p');
      },
      addChatFnc: (message) async {
        // TODO: CP 메시지 전송 'Map<String, String>' can't be assigned to the parameter type 'int' of method 'sendDM'.
        // await sendDM(message);
        setState(() {
          messageList.insert(0, message); // 메시지 리스트 업데이트
        });
      },
    );
  }
  // Widget buildBody() {
  //   return Column(
  //     children: [
  //       // 상단 상태바
  //       _buildHeader(),
  //       // 채팅 목록
  //       Expanded(
  //         child: ListView.builder(
  //           reverse: true,
  //           controller: _scrollController,
  //           itemCount: messageList.length,
  //           itemBuilder: (context, index) {
  //             return ChatRow(
  //               message: messageList[index],
  //               onVoiceReceive: _voiceReceive,
  //               onVideoReceive: _videoReceive,
  //             );
  //           },
  //         ),
  //       ),
  //       // 채팅 입력창
  //       ChatInput(
  //         controller: _chatController,
  //         onSendMessage: _sendMessage,
  //       ),
  //     ],
  //   );
  // }

  // 상단 헤더
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(10.0),
      color: Colors.blue,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '셀핑모드 DM',
            style: const TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              if (voiceState || videoState)
                IconButton(
                  icon: const Icon(Icons.call_end, color: Colors.red),
                  onPressed: _endCall,
                ),
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: _openSettings,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 음성 수신
  void _voiceReceive() {
    setState(() {
      voiceState = true;
    });
  }

  // 영상 수신
  void _videoReceive() {
    setState(() {
      videoState = true;
    });
  }

  // 통화 종료
  void _endCall() {
    setState(() {
      voiceState = false;
      videoState = false;
    });
  }

  // 설정 열기
  void _openSettings() {
    // 설정 화면으로 이동
  }

  // 바텀 시트 상태 관리 함수
  void toggleSheetState(bool state) {
    setState(() {
      sheetState = state;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // KeyboardAvoidingView(
        // behavior: Platform.isIOS
        //     ? KeyboardAvoidingViewBehavior.padding
        //     : KeyboardAvoidingViewBehavior.height,
        child: Stack(
          children: [
            buildBody(),
            if (sheetState)
              BottomSheetWidget(
                snapPoints: snapPoints,
                onClose: () => toggleSheetState(false),
              ),
            if (endModalVisible)
              EndModal(
                onClose: () => setState(() => endModalVisible = false),
              ),
          ],
        ),
      ),
    );
  }
  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     body: SafeArea(
  //       child: buildBody(),
  //     ),
  //   );
  // }
}

class EndModal extends StatelessWidget {
  final Function onClose;

  const EndModal({Key? key, required this.onClose}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.5),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '셀핑을 종료하시겠습니까?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      onClose();
                    },
                    child: const Text('확인'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      onClose();
                    },
                    child: const Text('취소'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomSheetWidget extends StatefulWidget {
  final List<String> snapPoints;
  final Function onClose;

  const BottomSheetWidget({
    Key? key,
    required this.snapPoints,
    required this.onClose,
  }) : super(key: key);

  @override
  _BottomSheetWidgetState createState() => _BottomSheetWidgetState();
}

class _BottomSheetWidgetState extends State<BottomSheetWidget> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.1,
      maxChildSize: 0.95,
      expand: true,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ListView.builder(
            controller: scrollController,
            itemCount: 20,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text('Item $index'),
              );
            },
          ),
        );
      },
    );
  }
}
