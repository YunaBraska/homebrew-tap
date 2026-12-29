class Podlord < Formula
  desc "Desktop Kubernetes control center"
  homepage "https://yunabraska.github.io/podlord/"
  version "2026.12.28"

  if OS.linux? && Hardware::CPU.intel?
    # yuna-release: YunaBraska/podlord
    # yuna-release-asset: podlord-native-linux-x64.tar.gz
    url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-linux-x64.tar.gz"
    sha256 "bad3eb3b0494f51cdb0fc2d25bf1ca055df6cf22bd8516eb53ca54d3a63cddde"
  end

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    # yuna-release-asset: podlord-native-linux-arm64.tar.gz
    url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-linux-arm64.tar.gz"
    sha256 "f10d94da04971a40354f17f72c89139f2cee12d33231f30b2cfd9bfb2baef68c"
  end

  license "MIT"

  depends_on :linux

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"podlord"
  end

  def caveats
    <<~EOS
      For Linux desktop libraries and first-time setup, see #{homepage}install.html#homebrew
    EOS
  end

  test do
    # The published Qt bundle has no offscreen plugin. Start Xvfb inside the test sandbox.
    assert_match version.to_s, shell_output("xvfb-run -a #{bin}/podlord --version")
  end
end
