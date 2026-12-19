class Podlord < Formula
  desc "Desktop Kubernetes control center"
  homepage "https://github.com/YunaBraska/podlord"
  version "2026.12.15"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/podlord
    # yuna-release-asset: podlord-native-linux-x64.tar.gz
    url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-linux-x64.tar.gz"
    sha256 "75d0b6f80e456a8903ec4d7db3c40c90b8956f97d455b83f7cf265a2593a8868"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: podlord-native-linux-arm64.tar.gz
    url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-linux-arm64.tar.gz"
    sha256 "2af5bd7844f72c0738f555f3959fb0d4d7b903f3d41ce3f43ac1243c9c430808"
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
