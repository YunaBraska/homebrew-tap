class Squadspeak < Formula
  desc "Voice and chat for local networks and private servers"
  homepage "https://yunabraska.github.io/SquadSpeak/"
  version "2026.12.20"
  license "GPL-3.0-only"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/SquadSpeak
    # yuna-release-asset: squadspeak-linux-x86_64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-x86_64.tar.gz"
    sha256 "df150585674ecca005def4af386e43e044e8c683f45760a909cd5482accdc331"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: squadspeak-linux-aarch64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-aarch64.tar.gz"
    sha256 "7c14f3035981f66b2fd4501ecf36dc00f0a0719a0f158452716e0cf0e1047113"
  end

  depends_on :linux

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/squadspeak"
  end

  def caveats
    <<~EOS
      The Linux package targets Ubuntu 26.04 and uses its Qt, audio and codec libraries.
      See #{homepage}install.html for the system prerequisites.
    EOS
  end

  test do
    # Homebrew's test sandbox does not connect to a display server.
    ENV["QT_QPA_PLATFORM"] = "offscreen"
    assert_match version.to_s, shell_output("#{bin}/squadspeak --version")
  end
end
