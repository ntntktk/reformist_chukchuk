import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_celping/data/celper/celper.dart';
import 'package:lms_app/_celping/data/region/region.dart';
import 'package:lms_app/_celping/data/template/template.dart';
import 'package:lms_app/_celping/data/_base/api.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:image/image.dart' as img;
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:lms_app/_celping/data/activity-field/large.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:photo_manager/photo_manager.dart';

class CelpingRequestForm extends StatefulWidget {
  const CelpingRequestForm({super.key});

  @override
  _CelpingRequestFormState createState() => _CelpingRequestFormState();
}

class _CelpingRequestFormState extends State<CelpingRequestForm> {
  // 처리 중 상태
  bool processing = false;

  // 사용자 정보
  Map<String, dynamic> celper = {'address': []};

  // 요청서 템플릿
  List<Map<String, dynamic>> reqTemplateData = [];
  Map<String, dynamic>? reqTemplate;

  // 요청서 내용
  String title = '';
  String content = '';
  int celpy = 5;

  // 카테고리
  List<String> categoryList = ['전체카테고리'];
  List<String> subCategoryList = [];
  String category1 = '전체카테고리';
  String category2 = '전체카테고리';

  // 주소
  String address = '전체';
  String? sido = '전체';
  List<String> sidoList = ['전체'];
  String? gunGu = '';
  List<String> gunGuList = [];
  bool localeView = false;
  bool localeLoading = true;
  double latitude = 0.0;
  double longitude = 0.0;

  // Celping 지원 방식
  bool video = true;
  bool voice = true;
  bool chat = true;

  // 예상 시간
  String? estimatedTime = '3분';

  // 어디서 왔는지 여부
  String? from;
  Map<String, dynamic> requestForm = {};

  // 템플릿 선택 상태
  Map<String, bool> isSelectTemplate = {
    'category1': false,
    'sido': false,
    'gunGu': false
  };
  bool sidoTemplate = false;

  // 앨범 관련 상태
  bool albumShow = false;
  String mediaPermissionGrant = '';
  List<XFile> albumSelectData = [];
  // List<Map<String, dynamic>> albumSelectData = [];

  // 이미지 처리
  String gifDir = ''; // Flutter에서 캐시 디렉토리 설정 필요
  List<String> originalImages = [];
  List<String> thumbnailImages = [];

  // Bottom Sheet
  bool first = true;
  List<String> snapPoints = ['32%'];
  bool sheetState = false;

  Map<String, String> sort = {'key': 'camera', 'value': '사진촬영'};

  // 수정 상태
  bool pageSetting = true;
  bool pageCategorySetting = true;

  bool mediaPermissionGranted = false; // Variable to track media permission

  @override
  void initState() {
    super.initState();
    init();
  }

// Initialize necessary data
  Future<void> init() async {
    await initCategory();
    await initSiDo();
    await initTemplate();

    // Access arguments from GoRouterState
    final GoRouterState state = GoRouterState.of(context);
    //  GoRouter.of(context).state;

    if (state.extra != null && state.extra is Map<String, dynamic>) {
      final arguments = state.extra as Map<String, dynamic>;
      if (arguments.containsKey('from')) {
        setFrom(arguments['from']);
        setRequestForm(arguments['requestForm']);

        await modifyInit(arguments['requestForm']);
      }
    }
  }
  // Future<void> init() async {
  //   await initCategory(
  //       // setCategoryList: setCategoryList,
  //       // getLargeActivityFieldAll: getLargeActivityFieldAll,
  //       );
  //   await initSiDo();
  //   await initTemplate();

  //   if (widget.route?.arguments != null &&
  //       widget.route!.arguments.containsKey('from')) {
  //     setFrom(widget.route!.arguments['from']);
  //     setRequestForm(widget.route!.arguments['requestForm']);

  //     await modifyInit(widget.route!.arguments['requestForm']);
  //   }
  // }
  // Check and request media permissions
  Future<void> checkMediaPermissions() async {
    final status = await Permission.photos.status;

    if (status.isGranted) {
      setState(() {
        mediaPermissionGranted = true;
      });
    } else if (status.isDenied || status.isPermanentlyDenied) {
      final result = await Permission.photos.request();
      if (result.isGranted) {
        setState(() {
          mediaPermissionGranted = true;
        });
      } else {
        setState(() {
          mediaPermissionGranted = false;
        });
        if (result.isPermanentlyDenied) {
          openAppSettings();
        }
      }
    }
  }
  // Future<void> checkMediaPermissions() async {
  //   // Check existing media permissions
  //   final mediaPermissions = await MediaLibrary.getPermissionsAsync();
  //   if (mediaPermissions.status != 'granted') {
  //     // Request permissions if not already granted
  //     final mediaPermissionReq = await MediaLibrary.requestPermissionsAsync();
  //     setState(() {
  //       mediaPermissionGrant = mediaPermissionReq.status;
  //     });
  //     // Print the permission result for debugging (optional)
  //     print('mediaPermissionsReq====> ${mediaPermissionReq.status}');
  //   }

  //   // Update album show state
  //   setState(() {
  //     albumShow = true;
  //   });

  //   // Immediately reset album show state
  //   setState(() {
  //     albumShow = false;
  //   });
  // }

  void clickCategory1(String value) {
    setState(() {
      pageCategorySetting = false;
      category1 = value;
    });
  }

  Future<void> modifyInit(Map<String, dynamic> requestForm) async {
    setState(() {
      category1 = requestForm['activityField']['content'];
      category2 = requestForm['activityField2'] != null
          ? requestForm['activityField2']['content']
          : '';
      sido =
          requestForm['locationSi'] != null ? requestForm['locationSi'] : null;
      gunGu = requestForm['locationDong'] != null
          ? requestForm['locationDong']
          : null;
      title = requestForm['title'] != null ? requestForm['title'] : '';
      content = requestForm['content'] != null ? requestForm['content'] : '';
      estimatedTime = requestForm['estimatedTime'] != null
          ? requestForm['estimatedTime']
          : '';
      video = false;
      voice = false;
      chat = false;
      celpy = requestForm['celpy'] != null ? requestForm['celpy'] : 5;
    });

    for (var it in requestForm['requestFormTypes']) {
      switch (it['requestFormType']) {
        case 'VIDEO':
          setState(() {
            video = true;
          });
          break;
        case 'VOICE':
          setState(() {
            voice = true;
          });
          break;
        case 'CHAT':
          setState(() {
            chat = true;
          });
          break;
      }
    }
  }

  Future<void> initTemplate(
      // int celperIdx,
      ) async {
    try {
      // Fetch templates using your API client
      final response =
          await TemplateService(apiClient: ApiClient()).getTemplateByCelperIdx(
        0,
        celperIdx: 0,
        // celperIdx,
      );

      if (response?.data != null) {
        final field = response?.data['content']; // Access the 'content' field

        if (field is List) {
          List<Map<String, dynamic>> temp = field.map((item) {
            return {
              'label':
                  item['title'], // Assuming 'title' is a key in the response
              'value': item, // Store the entire object as 'value'
            };
          }).toList();

          // Update the state or data structure with the template list
          setState(() {
            reqTemplateData = temp; // Replace with your state management logic
          });
        } else {
          throw Exception(
              "Invalid response structure: 'content' is not a list.");
        }
      } else {
        throw Exception("Invalid response: No data returned.");
      }
    } catch (e) {
      debugPrint("Error in initTemplate: $e");
    }
  }

  Future<void> selectTemplate(
    Map<String, dynamic>? data, {
    required Function(bool) setIsSelectTemplate,
    required Function(bool) setSidoTemplate,
    required Function(String?) setTitle,
    required Function(String?) setContent,
    required Function(String?) setCategory1,
    required Function(String?) setCategory2,
    required Function(String?) setSido,
    required Function(String?) setGunGu,
    required Function(String) setAddress,
    required Function(int?) setCelpy,
    required Function(bool) setChat,
    required Function(bool) setVideo,
    required Function(bool) setVoice,
    required String sido,
    required String gunGu,
  }) async {
    if (data == null) {
      return;
    }

    // Update selection flags
    await setIsSelectTemplate(true);
    await setSidoTemplate(true);

    // Update basic fields
    await setTitle(data['title']);
    await setContent(data['content']);

    // Update categories and address
    await setCategory1(data['activityField']?['content']);
    await setCategory2(data['activityField2']?['content']);
    await setSido(data['locationSi'] ?? null);
    await setGunGu(data['locationDong'] ?? null);
    await setAddress('${sido} ${gunGu}');
    await setCelpy(data['celpy']);

    // Check template types
    if (data['templateTypes'] == null ||
        (data['templateTypes'] as List).isEmpty) {
      return;
    }

    // Reset communication flags
    setChat(false);
    setVideo(false);
    setVoice(false);

    // Update communication types
    for (var item in data['templateTypes']) {
      switch (item['templateType']) {
        case 'CHAT':
          setChat(true);
          break;
        case 'VOICE':
          setVoice(true);
          break;
        case 'VIDEO':
          setVideo(true);
          break;
      }
    }
  }

  Future<void> initCategory(
      // {
      // required Function(List<Map<String, String>>) setCategoryList,
      // required Future<Map<String, dynamic>> Function() getLargeActivityFieldAll,
      // }
      ) async {
    try {
      // Fetch large activity field data
      final rawResponse =
          await LargeActivityFieldService(apiClient: ApiClient())
              .getLargeActivityFieldAll();

      final response = jsonDecode(
          rawResponse?.data ?? ''); // Parse JSON from the response body

      // Initialize the category list with the default option
      List<Map<String, String>> temp = [
        {'label': '전체카테고리', 'value': '전체카테고리'}
      ];

      // Extract content from the response
      final field = response['data']['content'];

      // Populate the category list, skipping '봉사지원'
      for (var item in field) {
        if (item['content'] == '봉사지원') {
          continue;
        }
        temp.add({'label': item['content'], 'value': item['content']});
      }

      // Update the state with the category list

      // setCategoryList(temp);
    } catch (e) {
      print('Error in initCategory: $e');
    }
  }

  Future<void> initSiDo(
      //   {
      //   required Function(List<Map<String, String>>) setSidoList,
      //   required Future<Map<String, dynamic>> Function(int) getRegionSido,
      // }
      ) async {
    try {
      // Initialize the region list with a default option
      List<Map<String, String>> regionTemp = [
        {'label': '전체', 'value': '전체'}
      ];

      // Fetch region data

      final rawResponse =
          await RegionService(apiClient: ApiClient()).getRegionSido(0);
      final regionRes = jsonDecode(rawResponse?.data);
      final regionList = regionRes['data']['content'];

      // Populate the region list with data
      for (var region in regionList) {
        regionTemp.add({'label': region['sido'], 'value': region['sido']});
      }

      // Update the state with the region list
      setSidoList(regionTemp);
    } catch (e) {
      print('Error in initSiDo: $e');
    }
  }

  Future<void> initGunGu({
    required Function(List<Map<String, String>>) setGunGuList,
    required Function(String?) setGunGu,
    required Future<Map<String, dynamic>> Function(int, String) getRegionGunGu,
    required String? sido,
    required bool pageSetting,
    required bool sidoTemplate,
    required Map<String, dynamic> requestForm,
    required Function(bool) setPageSetting,
  }) async {
    try {
      // Initialize the GunGu list with a default option
      List<Map<String, String>> regionTemp = [
        {'label': '전체', 'value': '전체'}
      ];

      // Fetch GunGu data
      final regionRes = await getRegionGunGu(0, sido ?? '');
      final regionList = regionRes['data']['content'];

      // Populate the GunGu list with data
      for (var region in regionList) {
        regionTemp
            .add({'label': region['sigungu'], 'value': region['sigungu']});
      }

      // Update the state with the GunGu list
      setGunGuList(regionTemp);

      // Additional logic based on page settings
      if (pageSetting) {
        if (sidoTemplate) return;

        final locationDong = requestForm['locationDong'] != null
            ? requestForm['locationDong']
            : null;
        setGunGu(locationDong);
        setPageSetting(false);
      }
    } catch (e) {
      print('Error in initGunGu: $e');
    }
  }

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<void> initLocale({
    required bool localeView,
    required Function(bool) setLocaleView,
    required bool localeLoading,
    required Function(bool) setLocaleLoading,
    required double latitude,
    required double longitude,
    required Function(double) setLatitude,
    required Function(double) setLongitude,
  }) async {
    try {
      // If localeView is already active, close it and return
      if (localeView) {
        setLocaleView(false);
        return;
      }

      // Activate locale view
      setLocaleView(true);

      // If not loading, return early
      if (!localeLoading) {
        return;
      }

      // Request location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          showDialog(
            context: navigatorKey.currentContext!,
            builder: (context) => AlertDialog(
              title: Text('위치 정보 권한 필요'),
              content: Text('위치 정보를 사용하려면 권한이 필요합니다.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('확인'),
                ),
              ],
            ),
          );
          return;
        }
      }

      // Check if the latitude and longitude are not set
      if (latitude == 0 && longitude == 0) {
        showDialog(
          context: navigatorKey.currentContext!,
          builder: (context) => AlertDialog(
            title: Text('위치 정보'),
            content: Text('위치 정보를 불러오는 중입니다.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('확인'),
              ),
            ],
          ),
        );
        setLocaleLoading(true);

        // Get the current location
        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);
        setLatitude(position.latitude);
        setLongitude(position.longitude);
      }

      // Stop loading after obtaining the location
      setLocaleLoading(false);
    } catch (e) {
      print('Error in initLocale: $e');
    }
  }

  void changeMarker(LatLng region) {
    setState(() {
      latitude = region.latitude;
      longitude = region.longitude;
    });
  }

  Future<void> endChangeMarker() async {
    try {
      // Call reverse geocoding API
      final response = await CelperService(apiClient: ApiClient())
          .reverseGeo(latitude, longitude);

      // Extract data from the response
      final responseData = response?.data;

      // Parse the response data
      final region1DepthName =
          responseData['documents'][0]['region_1depth_name'];
      final region2DepthName =
          responseData['documents'][0]['region_2depth_name'];

      print(region1DepthName); // 대전광역시
      print(region2DepthName); // 서구

      setState(() {
        sido = region1DepthName;
        if (region1DepthName == '강원특별자치도') {
          sido = '강원도';
        }

        // Update gunGu after a short delay
        Future.delayed(Duration(milliseconds: 300), () {
          setState(() {
            gunGu = region2DepthName;
          });
        });

        localeView = false;
      });
    } catch (error) {
      print("Error in endChangeMarker: $error");
    }
  }

  Future<void> registerCelpingRequest(
    BuildContext context, {
    required bool processing,
    required Function(bool) setProcessing,
    required bool video,
    required bool voice,
    required bool chat,
    required String? title,
    required String? content,
    required String category1,
    required String? category2,
    required String? sido,
    required String? gunGu,
    required int celpy,
    required int celperIdx,
    required List<Map<String, dynamic>>? albumSelectData,
    required Future<FormData> Function(FormData formData) uploadFiles,
    required Future<Response> Function(Map<String, dynamic> data)
        postRequestForm,
    required Future<Response> Function(FormData formData) postRequestFormAll,
    required Function(Map<String, dynamic>) navigateToCompleteRequestForm,
  }) async {
    if (processing) {
      return;
    }

    setProcessing(true);

    // Input validations
    if (!(video || voice || chat)) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('지원 방식을 선택해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      setProcessing(false);
      return;
    }

    if (title == null || title.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('제목을 입력해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      setProcessing(false);
      return;
    }

    if (content == null || content.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('내용을 입력해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      setProcessing(false);
      return;
    }

    if (category1 == '전체카테고리') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('카테고리를 선택해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      setProcessing(false);
      return;
    }

    if (category2 == null || category2.isEmpty || category2 == '전체카테고리') {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('상세 카테고리를 선택해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      setProcessing(false);
      return;
    }

    // Prepare data
    List<String> types = [];
    if (video) types.add("VIDEO");
    if (voice) types.add("VOICE");
    if (chat) types.add("CHAT");

    final data = {
      'celperIdx': celperIdx,
      'activityField': category1 == '전체카테고리' ? null : category1,
      'activityField2': category2 == '전체카테고리' ? null : category2,
      'locationSi': sido == '전체' ? null : sido,
      'locationDong': gunGu?.isEmpty ?? true ? null : gunGu,
      'requestFormType': types,
      'title': title,
      'content': content,
      'estimatedTime': null, // Adjust if you have a specific value
      'celpy': celpy,
    };

    try {
      Response res;

      if (albumSelectData != null && albumSelectData.isNotEmpty) {
        FormData formData = FormData();
        formData = await uploadFiles(formData);
        formData.fields.add(MapEntry('insertDto', jsonEncode(data)));

        res = await postRequestFormAll(formData);
      } else {
        res = await postRequestForm(data);
      }

      if (res.statusCode == 201) {
        navigateToCompleteRequestForm(res.data);
      }
    } catch (e) {
      print("Error in registerCelpingRequest: $e");
    } finally {
      setProcessing(false);
    }
  }

  Future<void> modifyCelpingRequest() async {
    if (!(video || voice || chat)) {
      showDialog(
        context: navigatorKey.currentContext!,
        builder: (context) => AlertDialog(
          title: Text('지원 방식을 선택해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      return;
    }

    if (title.isEmpty) {
      showDialog(
        context: navigatorKey.currentContext!,
        builder: (context) => AlertDialog(
          title: Text('제목을 입력해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      return;
    }

    if (content.isEmpty) {
      showDialog(
        context: navigatorKey.currentContext!,
        builder: (context) => AlertDialog(
          title: Text('내용을 입력해주세요'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('확인'),
            ),
          ],
        ),
      );
      return;
    }

    List<String> types = [];
    if (video) types.add("VIDEO");
    if (voice) types.add("VOICE");
    if (chat) types.add("CHAT");

    final Map<String, dynamic> data = {
      // TODO: CP API 모델 수정 필요
      "celperIdx": 0,
      // celperIdx,
      "templateIdx": 0,
      // reqTemplate?.idx,
      "activityField": category1 == "전체카테고리" ? null : category1,
      "activityField2": category2 == "전체카테고리" ? null : category2,
      "locationSi": sido == "전체" ? null : sido,
      "locationDong": gunGu?.isEmpty == true ? null : gunGu,
      "requestFormType": types,
      "title": title,
      "content": content,
      "estimatedTime": estimatedTime?.isEmpty == true ? null : estimatedTime,
      "celpy": celpy,
    };

    try {
      final response =
          await CelperService(apiClient: ApiClient()).putRequestForm(
        0,
        // requestFormIdx,
        data,
      );

      if (response?.statusCode == 200) {
        // Trigger state refresh
        setState(() {
          // TODO: CP API 모델 수정 필요
          bool reqFormByIdxRefresh = true;
          reqFormByIdxRefresh = true;
        });

        // Navigate back
        Navigator.of(navigatorKey.currentContext!).pop();
      } else {
        print(
            "Failed to modify the request form. Status Code: ${response?.statusCode}");
      }
    } catch (error) {
      print("Error in modifyCelpingRequest: $error");
    }
  }

  void showAlertDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('알림'),
          content: Text(message),
          actions: [
            TextButton(
              child: Text('확인'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  // Check and toggle album view
  void transAlbumShow(bool albumState) {
    if (!mediaPermissionGranted) {
      Fluttertoast.showToast(msg: '앨범 권한이 필요합니다.');
      return;
    }
    albumShow = albumState;
  }

  // Convert to original image format
  Future<void> transOriginal(XFile file) async {
    try {
      File? transResult;
      String ext = path.extension(file.name).toLowerCase();

      if (ext == '.gif') {
        // Handle GIF files
        String tempDir = (await getTemporaryDirectory()).path;
        String gifFilePath = path.join(tempDir, file.name);

        await File(file.path).copy(gifFilePath);
        transResult = File(gifFilePath);
      } else {
        // Handle other image formats
        img.Image image = img.decodeImage(await File(file.path).readAsBytes())!;
        // TODO: CP _saveImage 함수 수정 필요
        File tempFile = await _saveImage(image, quality: 100);
        transResult = tempFile;
      }

      if (transResult != null) {
        originalImages.add(transResult.path);
      }
    } catch (e) {
      print('Error in transOriginal: $e');
    }
  }
  // Future<void> transOriginal(
  //   XFile img,
  // ) async {
  //   try {
  //     File? transResult;
  //     String ext = path.extension(img.name).toLowerCase();

  //     if (ext == '.gif') {
  //       // Handle GIF files
  //       String tempDir = (await getTemporaryDirectory()).path;
  //       String gifFilePath = path.join(tempDir, img.name);

  //       await File(img.path).copy(gifFilePath);
  //       transResult = File(gifFilePath);
  //     } else {
  //       // Handle other image formats
  //       img.Image image = img.decodeImage(await File(img.path).readAsBytes())!;
  //       File tempFile = await _saveImage(image, quality: 100);
  //       transResult = tempFile;
  //     }

  //     if (transResult != null) {
  //       originalImages.add(transResult);
  //     }
  //   } catch (e) {
  //     print('Error in transOriginal: $e');
  //   }
  // }

  // Convert to thumbnail image format

  Future<void> transThumbnail(XFile file) async {
    try {
      // Decode the image from the file
      final bytes = await File(file.path).readAsBytes();
      final image = img.decodeImage(bytes);
      if (image == null) {
        throw Exception('Failed to decode image.');
      }

      // Resize the image to create a thumbnail
      final thumbnail = img.copyResize(image, width: 360);

      // Save the thumbnail image to a temporary file
      final tempFile = await _saveImage(thumbnail, quality: 90);

      // Add the path of the thumbnail file to the list
      setState(() {
        thumbnailImages.add(tempFile.path);
      });
    } catch (e) {
      print('Error in transThumbnail: $e');
    }
  }
  // Future<void> transThumbnail(XFile img) async {
  //   try {
  //     img.Image image = img.decodeImage(await File(img.path).readAsBytes())!;
  //     img.Image thumbnail = img.copyResize(image, width: 360);

  //     File tempFile = await _saveImage(thumbnail, quality: 90);
  //     thumbnailImages.add(tempFile);
  //   } catch (e) {
  //     print('Error in transThumbnail: $e');
  //   }
  // }

  void toggleAlbumShow(bool state) {
    setState(() {
      albumShow = state;
    });
  }

  Future<void> successData(List<XFile> data) async {
    print('successData====> $data');

    // Save album data
    setState(() {
      albumSelectData = data;
    });

    // Process selected photos
    for (final img in data) {
      if (img.mimeType?.startsWith('image/') ?? false) {
        await transOriginal(img);
        // Uncomment to process thumbnails as well
        // await transThumbnail(img);
      }
    }
  }

  Future<FormData> uploadFiles(FormData formData, List<File> albumSelectData,
      List<File> originalImages) async {
    try {
      for (final e in albumSelectData) {
        if (originalImages.isNotEmpty) {
          for (final originalImage in originalImages) {
            if (originalImage.path == e.path) {
              String originFileName = originalImage.path.split('/').last;

              // Replace extensions for file types
              if (originFileName.toLowerCase().contains('gif')) {
                originFileName =
                    originFileName.replaceAll(RegExp(r'(?i)gif'), 'gif');
              }
              if (originFileName.toLowerCase().contains('jpg')) {
                originFileName =
                    originFileName.replaceAll(RegExp(r'(?i)jpg'), 'jpeg');
              }

              // Append the file to the FormData
              formData.files.add(
                MapEntry(
                  'file',
                  await MultipartFile.fromFile(
                    originalImage.path,
                    filename: originFileName,
                    contentType: originFileName.contains('gif')
                        ? DioMediaType('image', 'gif')
                        : DioMediaType('image', 'jpeg'),
                  ),
                ),
              );
              break;
            }
          }
        }
      }
      return formData;
    } catch (e) {
      print("Error in uploadFiles: $e");
      rethrow;
    }
  }

// Change Sort Function
  void changeSort(int type, BuildContext context, Function transAlbumShow) {
    switch (type) {
      case 0:
        Navigator.pushNamed(context, '/CertificationCamera');
        setSort({'key': 'camera', 'value': '사진촬영'});
        break;
      case 1:
        transAlbumShow(true);
        setSort({'key': 'album', 'value': '앨범에서 선택'});
        break;
    }
    setSheetState(false);
    closeSheet();
  }

  void closeSheet() {
    // Implement sheet closing logic here
  }

  void setSort(Map<String, String> sort) {
    // Update sort state here
  }

  void setSheetState(bool state) {
    // Update sheet state here
  }

  // Choice Camera Album Function
  Future<void> choiceCameraAlbum(bool first, Function setFirst) async {
    if (first) {
      setFirst(false);
    }
    setSheetState(true);
    snapToIndex(0);
  }

  void snapToIndex(int index) {
    // Implement snapping to the specific index of the sheet
  }

  // Setting Celpy Function
  void settingCelpy(int data, int celpy, Function setCelpy) {
    if (celpy == 0 && data < 0) {
      return;
    }

    final tempCelpy = celpy + data;
    setCelpy(tempCelpy);
  }

  void deleteImg(
      int index,
      List<dynamic> albumSelectData,
      List<dynamic> originalImages,
      Function(List<dynamic>) setAlbumSelectData,
      Function(List<dynamic>) setOriginalImages) {
    setAlbumSelectData(
      List<dynamic>.from(albumSelectData)..removeAt(index),
    );
    setOriginalImages(
      List<dynamic>.from(originalImages)..removeAt(index),
    );
  }

  // // Delete Image Function
  // void deleteImg(
  //     int index,
  //     List<dynamic> albumSelectData,
  //     List<dynamic> originalImages,
  //     Function setAlbumSelectData,
  //     Function setOriginalImages) {
  //   setAlbumSelectData(albumSelectData.where((_, i) => i != index).toList());
  //   setOriginalImages(originalImages.where((_, i) => i != index).toList());
  // }

  // Recent Request Form RePost Function
  Future<void> recentRequestFormRePost(bool processing, Function setProcessing,
      Function postRecentRequestForm, BuildContext context) async {
    if (processing) {
      return;
    }

    setProcessing(true);
    final res = await postRecentRequestForm();

    print(res.data);
    if (res.statusCode == 201) {
      Navigator.pushNamed(context, '/CompleteRequestForm',
          arguments: {'requestForm': res.data});
      Future.delayed(const Duration(seconds: 1), () => setProcessing(false));
    }
  }

  // Future<void> endChangeMarker() async {
  //   try {
  //     // Call reverse geocoding API
  //     final res = await CelperService(apiClient: ApiClient())
  //         .reverseGeo(latitude, longitude);

  //     // Parse the response data
  //     final region1DepthName =
  //         res['data']['documents'][0]['region_1depth_name'];
  //     final region2DepthName =
  //         res['data']['documents'][0]['region_2depth_name'];

  //     print(region1DepthName); // 대전광역시
  //     print(region2DepthName); // 서구

  //     setState(() {
  //       sido = region1DepthName;
  //       if (region1DepthName == '강원특별자치도') {
  //         sido = '강원도';
  //       }

  //       // Update gunGu after a short delay
  //       Future.delayed(Duration(milliseconds: 300), () {
  //         setState(() {
  //           gunGu = region2DepthName;
  //         });
  //       });

  //       localeView = false;
  //     });
  //   } catch (error) {
  //     print("Error in endChangeMarker: $error");
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          // KeyboardAvoiding(
          child: Column(
            children: [
              BackTitleHome(
                // BackTitleHeader(
                title: from == 'MyReqDetail' ? '요청서 수정' : '요청서 작성',
                // widget.from == 'MyReqDetail' ? '요청서 수정' : '요청서 작성',
                resetName: '요청서 작성',
                onReset: () {
                  setState(() {
                    category1 = '';
                    category2 = '';
                    sido = null;
                    gunGu = null;
                    title = '';
                    content = '';
                    estimatedTime = '';
                    video = false;
                    voice = false;
                    chat = false;
                    celpy = 5;
                    albumSelectData = [];
                    originalImages = [];
                    thumbnailImages = [];
                  });
                },
                onBack: () {
                  Navigator.pop(context);
                },
                onMoreClick: () {
                  // Implement more options
                },
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      buildTemplateSelection(),
                      buildCategorySelection(),
                      buildLocationSelection(),
                      buildImageSelection(),
                      buildRequestDetails(),
                      buildCelpySettings(),
                      buildExpectedTime(),
                      buildSupportOptions(),
                    ],
                  ),
                ),
              ),
              buildSubmitButton(),
              if (sheetState) buildSheetOverlay(),
              buildBottomSheet(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTemplateSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("요청서 템플릿 선택"),
        Row(
          children: [
            DropdownButton(
              items: reqTemplateData
                  .map((template) => DropdownMenuItem(
                        child: Text(template['label']),
                        value: template['value'],
                      ))
                  .toList(),
              onChanged: (value) => setState(() {
                // Handle template selection
              }),
              hint: Text("요청서 선택"),
            ),
            IconButton(
              onPressed: () {
                if (processing) return;
                setState(() {
                  processing = true;
                });
                Navigator.pushNamed(context, 'ModifyTemplate');
                Future.delayed(Duration(seconds: 1), () {
                  setState(() {
                    processing = false;
                  });
                });
              },
              icon: Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildCategorySelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("카테고리 선택"),
        Row(
          children: [
            Expanded(
              child: DropdownButton(
                items: [
                  DropdownMenuItem(
                    child: Text("카테고리 1"),
                    value: "Category 1",
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    category1 = value!;
                  });
                },
                hint: Text("카테고리 1"),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: DropdownButton(
                items: [
                  DropdownMenuItem(
                    child: Text("카테고리 2"),
                    value: "Category 2",
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    category2 = value!;
                  });
                },
                hint: Text("카테고리 2"),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildLocationSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("지역 선택"),
        Row(
          children: [
            Expanded(
              child: DropdownButton(
                items: sidoList
                    .map((sido) => DropdownMenuItem(
                          child: Text(sido),
                          value: sido,
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    sido = value as String?;
                  });
                },
                hint: Text("시,도 선택"),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: DropdownButton(
                items: gunGuList
                    .map((gunGu) => DropdownMenuItem(
                          child: Text(gunGu),
                          value: gunGu,
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    gunGu = value as String?;
                  });
                },
                hint: Text("구 선택"),
              ),
            ),
          ],
        ),
        if (localeView) buildMapView(),
      ],
    );
  }

  Widget buildMapView() {
    return SizedBox(
      height: 300,
      child: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(latitude, longitude),
              zoom: 15,
            ),
            onCameraMove: (position) {
              setState(() {
                latitude = position.target.latitude;
                longitude = position.target.longitude;
              });
            },
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  localeView = false;
                });
              },
              child: Text("이 위치로 설정"),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildImageSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("사진 등록"),
        ElevatedButton(
          onPressed: () {
            // Open image picker
          },
          child: Text("사진 선택"),
        ),
        // Display selected images
      ],
    );
  }

  Widget buildRequestDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("요청서 상세내용 작성"),
        TextField(
          decoration: InputDecoration(hintText: "제목을 입력하세요"),
          onChanged: (value) {
            setState(() {
              title = value;
            });
          },
        ),
        TextField(
          decoration: InputDecoration(hintText: "내용을 입력하세요"),
          maxLines: 5,
          onChanged: (value) {
            setState(() {
              content = value;
            });
          },
        ),
      ],
    );
  }

  Widget buildCelpySettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("셀핑 금액"),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("$celpy CP / 10분"),
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      celpy += 5;
                    });
                  },
                  icon: Icon(Icons.add),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (celpy > 0) celpy -= 5;
                    });
                  },
                  icon: Icon(Icons.remove),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget buildExpectedTime() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("예상 셀핑 시간"),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: ["3분", "5분", "10분", "30분"].map((time) {
            return ChoiceChip(
              label: Text(time),
              selected: estimatedTime == time,
              onSelected: (selected) {
                setState(() {
                  estimatedTime = selected ? time : null;
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget buildSupportOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("셀핑 지원 방식"),
        Row(
          children: [
            Checkbox(
              value: video,
              onChanged: (value) {
                setState(() {
                  video = value!;
                });
              },
            ),
            Text("비디오"),
            Checkbox(
              value: voice,
              onChanged: (value) {
                setState(() {
                  voice = value!;
                });
              },
            ),
            Text("음성"),
            Checkbox(
              value: chat,
              onChanged: (value) {
                setState(() {
                  chat = value!;
                });
              },
            ),
            Text("채팅"),
          ],
        ),
      ],
    );
  }

  Widget buildSubmitButton() {
    return ElevatedButton(
      onPressed: () {
        // Submit logic here
      },
      child: Text(
        from == 'MyReqDetail' ? '수정 완료' : '등록 완료',
        // widget.from == 'MyReqDetail' ? '수정 완료' : '등록 완료',
      ),
    );
  }

  Widget buildSheetOverlay() {
    return GestureDetector(
      onTap: () {
        setState(() {
          sheetState = false;
        });
      },
      child: Container(
        color: Colors.black54,
      ),
    );
  }

  Widget buildBottomSheet() {
    return BottomSheet(
      onClosing: () {},
      builder: (context) {
        return Column(
          children: [
            ListTile(
              title: Text("사진촬영"),
              onTap: () {
                // Handle camera option
              },
            ),
            ListTile(
              title: Text("앨범에서 선택"),
              onTap: () {
                // Handle album option
              },
            ),
          ],
        );
      },
    );
  }

  void setSidoList(List<Map<String, String>> regionTemp) {
    // Update the state with the region list
  }

  void setFrom(argument) {
    // Update the state with the region list
  }

  void setRequestForm(argument) {
    // Update the state with the region list
  }

  Future<File> _saveImage(img.Image image, {required int quality}) async {
    // Save the image to the temporary directory
    return File(
        '${(await getTemporaryDirectory()).path}/${DateTime.now().millisecondsSinceEpoch}.jpeg')
      ..writeAsBytesSync(img.encodeJpg(image, quality: quality));
  }
}

class BackTitleHome extends StatelessWidget {
  final String title;
  final String resetName;
  final String? from;
  final VoidCallback? onMoreClick;
  final VoidCallback onBack;
  final VoidCallback onReset;

  const BackTitleHome({
    Key? key,
    required this.title,
    required this.resetName,
    this.from,
    this.onMoreClick,
    required this.onBack,
    required this.onReset,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          GestureDetector(
            onTap: onBack,
            child: Image.asset(
              'assets/common/arrow-left-dark.png',
              width: 24.0,
              height: 24.0,
              fit: BoxFit.contain,
            ),
          ),

          // Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),

          // Conditional button (More or Reset)
          if (from == 'MyReqDetail')
            GestureDetector(
              onTap: onMoreClick,
              child: Image.asset(
                'assets/Mypage/icon_more_gray.png',
                width: 24.0,
                height: 24.0,
                fit: BoxFit.contain,
              ),
            )
          else
            GestureDetector(
              onTap: onReset,
              child: Image.asset(
                'assets/Mypage/home.png',
                width: 24.0,
                height: 24.0,
                fit: BoxFit.contain,
              ),
            ),
        ],
      ),
    );
  }
}
