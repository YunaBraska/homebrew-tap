class Squadspeak < Formula
  desc "Voice and chat for local networks and private servers"
  homepage "https://yunabraska.github.io/SquadSpeak/"
  version "2026.12.28"
  license "GPL-3.0-only"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/SquadSpeak
    # yuna-release-asset: squadspeak-linux-x86_64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-x86_64.tar.gz"
    sha256 "caebec8888dc7f4de39398c9bc74bff13cee482c1cb0f678097098cfd8208d47"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: squadspeak-linux-aarch64.tar.gz
    url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-linux-aarch64.tar.gz"
    sha256 "69960a744a426b73e3877c9672bb3791eb8671c3e1a549721bc73d82fdf95243"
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
