class Podlord < Formula
  desc "Desktop Kubernetes control center"
  homepage "https://github.com/YunaBraska/podlord"
  version "2026.12.8"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/podlord
    # yuna-release-asset: podlord-native-linux-x64.tar.gz
    url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-linux-x64.tar.gz"
    sha256 "cbdf0c8aa1dab70e38b5f6bf31759b8d810e1c24dd0e1c759a5dd24b29b68120"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: podlord-native-linux-arm64.tar.gz
    url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-linux-arm64.tar.gz"
    sha256 "2e7ea80ee5f979ae9054fd41586d126b072ba884c6c2b68d62be2c451b4a458d"
  end

  license "MIT"

  depends_on :linux

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"podlord"
  end

  def caveats
    <<~EOS
      PodLord uses system OpenGL and PulseAudio libraries.
      On Ubuntu or Debian, install libopengl0 and libpulse0 if needed.
    EOS
  end

  test do
    # The published Qt bundle has no offscreen plugin. Start Xvfb inside the test sandbox.
    assert_match version.to_s, shell_output("xvfb-run -a #{bin}/podlord --version")
  end
end
