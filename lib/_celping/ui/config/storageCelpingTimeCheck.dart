import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final _storage = FlutterSecureStorage();

/// 키에 해당하는 리스트에 아이템을 추가하는 함수
/// [key]: 로컬 저장소에 저장할 리스트의 키
/// [item]: 리스트에 추가할 아이템
Future<void> saveItemToList(String key, String item) async {
  try {
    // 저장된 리스트 가져오기
    String? storedList = await _storage.read(key: key);

    if (storedList != null) {
      // 리스트가 이미 존재하면 파싱 후 추가
      List<dynamic> parsedList = jsonDecode(storedList);
      parsedList.add(item);

      // 변경된 리스트를 다시 저장
      await _storage.write(key: key, value: jsonEncode(parsedList));
    } else {
      // 리스트가 없으면 새로운 리스트 생성 후 저장
      List<String> newList = [item];
      await _storage.write(key: key, value: jsonEncode(newList));
    }
  } catch (error) {
    print('Error saving item to list: $error');
  }
}

/// 객체 데이터를 저장하는 함수
/// [key]: 로컬 저장소의 키 (예: roomIdx)
/// [itemKey]: 저장할 객체의 키 (예: 'chatTime' 또는 'celpingTime')
/// [itemValue]: 저장할 값
Future<void> saveItemToObj(String key, String itemKey, String itemValue) async {
  try {
    // 저장된 객체 가져오기
    String? storedObj = await _storage.read(key: key);
    Map<String, String> data;

    if (storedObj != null) {
      // 기존 데이터가 있으면 파싱 후 업데이트
      data = Map<String, String>.from(jsonDecode(storedObj));
      data[itemKey] = itemValue;
    } else {
      // 데이터가 없으면 새 객체 생성
      data = {
        'chatTime': itemKey == 'chatTime' ? itemValue : '00:00',
        'celpingTime': itemKey == 'celpingTime' ? itemValue : '00:00',
      };
    }

    // 변경된 객체 저장
    await _storage.write(key: key, value: jsonEncode(data));
  } catch (error) {
    print('Error saving item to object: $error');
  }
}

/// 저장된 객체 데이터를 가져오는 함수
/// [key]: 로컬 저장소의 키 (예: roomIdx)
/// 반환: [chatTime]과 [celpingTime] 값을 포함하는 Map
Future<Map<String, String>> getItemToObj(String key) async {
  try {
    print('Fetching object for key: $key');
    String? storedObj = await _storage.read(key: key);

    if (storedObj != null) {
      // 저장된 데이터를 파싱하여 반환
      Map<String, String> data =
          Map<String, String>.from(jsonDecode(storedObj));
      return {
        'saveChatTime': data['chatTime'] ?? '00:00',
        'saveCelpingTime': data['celpingTime'] ?? '00:00',
      };
    }
  } catch (error) {
    print('Error fetching object: $error');
  }

  // 데이터가 없으면 기본값 반환
  return {
    'saveChatTime': '00:00',
    'saveCelpingTime': '00:00',
  };
}
