# SincerityHun Homebrew Tap

## KVPN Bar

macOS 메뉴바에서 KAIST VPN 연결 상태, 송수신량, 예상 만료 시각을 확인하는 비공식 앱입니다.

```sh
brew install sincerityhun/tap/kvpn-bar
```

처음 설치할 때 Homebrew가 신뢰 여부를 물으면 패키지 이름이 `sincerityhun/tap/kvpn-bar`인지 확인하고 진행하세요.

macOS 13 이상, [Homebrew](https://brew.sh/), Swift 5.9 이상을 지원하는 Xcode 또는 Command Line Tools가 필요합니다. Homebrew가 OpenConnect, tmux, Python 3.13과 [kaist-openconnect](https://github.com/predict-woo/kaist-openconnect)를 설치하고 앱을 빌드합니다. 기존 `kvpn` 명령과 설정은 유지됩니다.

설치 후 터미널에서 `kvpn-bar menu`를 실행하세요. 상태 창에서 **KAIST VPN 연결**을 누르고 터미널 안내에 따라 인증하면 됩니다.

[![KVPN Bar의 연결 상태와 만료 알림 설정 화면 예시](https://raw.githubusercontent.com/SincerityHun/kvpn-bar/main/docs/kvpn-bar.png)](https://github.com/SincerityHun/kvpn-bar)

[앱 사용법과 터미널 명령 보기](https://github.com/SincerityHun/kvpn-bar#readme)

## 업데이트 및 삭제

- 업데이트하려면 앱을 종료하고 `brew update` 후 `brew upgrade sincerityhun/tap/kvpn-bar`를 실행하세요.
- 삭제하려면 관리 중인 연결을 종료하고 로그인 시 자동 실행을 끈 뒤 앱을 종료하고 `brew uninstall kvpn-bar`를 실행하세요.
