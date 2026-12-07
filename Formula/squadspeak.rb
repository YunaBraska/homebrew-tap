class Squadspeak < Formula
  desc "Voice and chat for local networks and private servers"
  homepage "https://yunabraska.github.io/SquadSpeak/"
  version "2026.12.7"
  license "GPL-3.0-only"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/SquadSpeak
    # yuna-release-asset: squadspeak-linux-x86_64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-x86_64.tar.gz"
    sha256 "3e8a3547e6b069cf75de3217bc60cf1ea86e6116ba3e8d2369281ef3d5a6ad21"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: squadspeak-linux-aarch64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-aarch64.tar.gz"
    sha256 "9f842a38833986fc7ee0afd68f8ac703d24e1cc41003e0253cef06e7ee2ac38f"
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
