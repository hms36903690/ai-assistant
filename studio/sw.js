// 온결 스튜디오 전용 서비스워커 (범위: studio/)
// 영업비서 앱(상위 폴더의 sw.js)이 스튜디오 화면을 가로채지 않도록 범위만 분리합니다.
// 캐시를 만들지 않으므로 다른 앱의 캐시 정리와도 충돌하지 않습니다.
self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));
