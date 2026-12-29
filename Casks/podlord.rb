cask "podlord" do
  # yuna-release: YunaBraska/podlord
  # yuna-release-asset: podlord-native-macos-arm64.zip
  # yuna-release-asset: podlord-native-macos-x64.zip
  arch arm: "arm64", intel: "x64"

  version "2026.12.28"
  sha256 arm:   "b61f148bd4215b878459a58f81a6400975ad424474472cfdf702c2cb7ec50ea2",
         intel: "3a196a6762900c030ee7a08e1e9feabefda286b4314851555d8b2a8eff45eec2"

  url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-macos-#{arch}.zip"
  name "Podlord"
  desc "Desktop Kubernetes control center"
  homepage "https://github.com/YunaBraska/podlord"

  depends_on macos: :ventura

  app "podlord-native.app", target: "Podlord.app"
end
