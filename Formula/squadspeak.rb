class Squadspeak < Formula
  desc "Voice and chat for local networks and private servers"
  homepage "https://yunabraska.github.io/SquadSpeak/"
  version "2026.12.24"
  license "GPL-3.0-only"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/SquadSpeak
    # yuna-release-asset: squadspeak-linux-x86_64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-x86_64.tar.gz"
    sha256 "78bed8746442b3c8fc2a8dd8e29e0fe35a8eedfe0946066d6d11749ab9a17c73"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: squadspeak-linux-aarch64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-aarch64.tar.gz"
    sha256 "d2949f7d003d7d286be025e9a5ae891af0a4537e582d1e64ded3167b246c15f4"
  end

  depends_on :linux

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/squadspeak"
  end

  def caveats
    <<~EOS
      For Linux desktop libraries and first-time setup, see #{homepage}install.html#homebrew
    EOS
  end

  test do
    # Homebrew's test sandbox does not connect to a display server.
    ENV["QT_QPA_PLATFORM"] = "offscreen"
    assert_match version.to_s, shell_output("#{bin}/squadspeak --version")
  end
end
