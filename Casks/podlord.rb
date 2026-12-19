cask "podlord" do
  # yuna-release: YunaBraska/podlord
  # yuna-release-asset: podlord-native-macos-arm64.zip
  # yuna-release-asset: podlord-native-macos-x64.zip
  arch arm: "arm64", intel: "x64"

  version "2026.12.15"
  sha256 arm:   "2218233e64b78765c05c575b68cad63fb610459537f62ddc126b001bd831ebc5",
         intel: "436e1071d5e25aad2b2d7b2adb4981c1cc265bc5421950d2cd9acc8627b5caf2"

  url "https://github.com/YunaBraska/podlord/releases/download/#{version}/podlord-native-macos-#{arch}.zip"
  name "Podlord"
  desc "Desktop Kubernetes control center"
  homepage "https://github.com/YunaBraska/podlord"

  depends_on macos: :monterey

  app "podlord-native.app", target: "Podlord.app"
end
