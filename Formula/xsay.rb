class Xsay < Formula
  desc "Project-aware macOS TTS CLI with voice profiles and inline sound effects"
  homepage "https://github.com/serglav/xsay"
  url "https://github.com/serglav/xsay/archive/refs/tags/v3.6.0.tar.gz"
  sha256 "a852e9b3d27698e7b0a7ca095bb39a8b286d043a322ca5be44754b4fbf8acb9a"
  license "MIT"
  head "https://github.com/serglav/xsay.git", branch: "main"

  depends_on :macos

  def install
    bin.install "bin/xsay"
    (share/"xsay").install "share/xsay/xsay.conf"
    (share/"xsay/soundfx").install Dir["share/xsay/soundfx/*.aiff"]
  end

  def post_install
    config_dir = Pathname("#{Dir.home}/.config/xsay")
    config_dir.mkpath
    unless (config_dir/"xsay.conf").exist?
      cp share/"xsay/xsay.conf", config_dir/"xsay.conf"
    end
  end

  def caveats
    <<~EOS
      For everyday speech, omit the voice prefix.
      Preview optional voices in System Settings > Accessibility > Read & Speak.

      Quick start:
        xsay "Hello world"
        xsay "The tests passed. The build is ready."
        xsay --help

      AI Integration: see #{homepage}#ai-agent-integration
    EOS
  end

  test do
    assert_match "xsay v", shell_output("#{bin}/xsay --help")
    assert_match "3.6.0", shell_output("#{bin}/xsay --version")
  end
end
