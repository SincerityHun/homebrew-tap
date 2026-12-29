# SincerityHun Homebrew Tap

비공개 [KVPN Bar](https://github.com/SincerityHun/kvpn-bar) 설치용 저장소입니다. 이 저장소와 앱 저장소 두 곳의 읽기 권한이 필요합니다.

## 설치하기

macOS 13 이상에서 Homebrew와 Swift 5.9 이상을 제공하는 개발 도구가 필요합니다. 비공개 GitHub 저장소에 HTTPS로 접근할 수 있는 환경에서 실행하세요.

비공개 소스를 내려받으려면 [Homebrew의 Git 인증 안내](https://docs.brew.sh/FAQ#how-do-i-authenticate-private-git-source-downloads)에 따라 GitHub CLI로 인증하세요. GitHub CLI가 없으면 `brew install gh`로 설치하세요. 이미 로그인되어 있으면 로그인 단계는 건너뜁니다. `setup-git`은 GitHub.com에 대한 Git 인증 도우미를 설정합니다.

```sh
gh auth status --hostname github.com
gh auth login --hostname github.com --git-protocol https
gh auth setup-git --hostname github.com
```

설치 시 이 패키지만 신뢰하도록 지정합니다. 구버전 Homebrew에서 `brew trust`를 지원하지 않으면 해당 줄을 생략하세요.

```sh
brew tap sincerityhun/tap
brew trust --formula sincerityhun/tap/kvpn-bar
brew install sincerityhun/tap/kvpn-bar
kvpn-bar menu
```

Homebrew가 Mac에서 앱을 빌드합니다. OpenConnect, tmux, Python 3.13 및 [kaist-openconnect](https://github.com/predict-woo/kaist-openconnect) 클라이언트가 설치됩니다. 원본 클라이언트의 MIT 라이선스는 앱 리소스에 포함됩니다. 기존 `kvpn` 명령은 바꾸지 않습니다.

## 확인 및 관리

```sh
kvpn-bar --version
kvpn-bar status
brew test sincerityhun/tap/kvpn-bar
```

업데이트는 앱을 종료하고 `brew update` 후 `brew upgrade sincerityhun/tap/kvpn-bar`를 실행하세요. 삭제는 연결과 앱을 종료한 뒤 `brew uninstall kvpn-bar`를 실행하세요.
