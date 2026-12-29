class KvpnBar < Formula
  desc "macOS menu bar companion for KAIST VPN"
  homepage "https://github.com/SincerityHun/kvpn-bar"
  url "https://github.com/SincerityHun/kvpn-bar.git",
      revision: "36e035e70f32b07fe6b33fe91ff6076f23bc81b1"
  version "0.3.0"

  depends_on macos: :ventura
  depends_on "openconnect"
  depends_on "python@3.13"
  depends_on "tmux"

  resource "kaist-openconnect" do
    url "https://github.com/predict-woo/kaist-openconnect/archive/a793433d92cc021478faf72010adbd7285e27744.tar.gz"
    version "a793433d92cc021478faf72010adbd7285e27744"
    sha256 "31cf8c21377751b626b00a4f3fc02e7595f0248b2822f2199652691a3bf7cd1b"
  end

  def install
    backend = buildpath/"upstream"
    resource("kaist-openconnect").stage do
      backend.install "kvpn", "kvpn_macos.py", "LICENSE"
    end

    # Keep the upstream files unchanged. -B prevents changes inside the signed bundle.
    (backend/"run").write <<~SH
      #!/bin/sh
      export PATH="#{Formula["openconnect"].opt_bin}:/usr/bin:/bin:/usr/sbin:/sbin"
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" -B "$(dirname "$0")/kvpn" "$@"
    SH
    ENV["KVPN_BACKEND_DIR"] = backend.to_s
    system "./scripts/build.sh", "--disable-sandbox", "--jobs", ENV.make_jobs.to_s
    libexec.install "dist/KVPN Bar.app"
    bin.install_symlink libexec/"KVPN Bar.app/Contents/MacOS/kvpnctl" => "kvpn-bar"
  end

  def caveats
    <<~EOS
      Run kvpn-bar menu to open KVPN Bar. Quit any earlier copy before launching.
      The original kvpn command and its saved settings are left in place.
    EOS
  end

  test do
    assert_equal "KVPN Bar #{version}", shell_output("#{bin}/kvpn-bar --version").strip
    assert_match "kvpn-bar status", shell_output("#{bin}/kvpn-bar --help")
    app = libexec/"KVPN Bar.app"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    backend = app/"Contents/Resources/kaist-openconnect"
    assert_path_exists backend/"LICENSE"
    assert_match "usage: kvpn", shell_output("\"#{backend}/run\" --help")
  end
end
