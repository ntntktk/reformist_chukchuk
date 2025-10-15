// 현재 서버 주소를 설정하는 파일입니다.
const config = {
  'devServer': 'http://localhost:8080',
  // server: 'http://172.30.1.10:8080', //local
  'server': 'http://13.209.213.220:8080', //real
  'agoraServer': 'http://13.209.213.220:10000',
  'dmServer': 'http://13.209.213.220:9000', //dm server
  'sttServer': 'http://13.209.213.220:8090', //stt server
  // sttServer: 'http://172.30.1.11:8090', //stt local server
  // dmServer: 'http://125.138.4.146:9000', //local dm server
  'build': "release",
};
