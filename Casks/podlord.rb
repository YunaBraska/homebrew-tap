cask "podlord" do
  # yuna-release: YunaBraska/podlord
  # yuna-release-asset: podlord-native-macos-arm64.zip
  # yuna-release-asset: podlord-native-macos-x64.zip
  arch arm: "arm64", intel: "x64"

  version "2026.12.8"
  sha256 arm:   "dbc584eb2a17d9c5833013ae0e64f872fdf02d4b976a19b189f3ade64fbe2a59",
         intel: "53022f8ca3130101fce48071a094edb612b76dfc6e6f4ea92078c436f3168358"

  url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-macos-#{arch}.zip"
  name "Podlord"
  desc "Desktop Kubernetes control center"
  homepage "https://github.com/YunaBraska/podlord"

  depends_on macos: :monterey

  app "podlord-native.app", target: "Podlord.app"
end
