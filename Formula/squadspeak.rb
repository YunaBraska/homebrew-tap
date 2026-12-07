class Squadspeak < Formula
  desc "Voice and chat for local networks and private servers"
  homepage "https://yunabraska.github.io/SquadSpeak/"
  version "2026.11.16"
  license "GPL-3.0-only"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/SquadSpeak
    # yuna-release-asset: squadspeak-linux-x86_64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-x86_64.tar.gz"
    sha256 "bbc6d512802bf8602d9e6edb0252847653247735c71170671191dcf029e168df"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: squadspeak-linux-aarch64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-aarch64.tar.gz"
    sha256 "d104d0b1d1033ad718545267834ffe0c997297875511d510f3aae6ed10a75c1c"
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
