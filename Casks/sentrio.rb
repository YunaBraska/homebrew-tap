cask "sentrio" do
  # yuna-release: YunaBraska/Sentrio
  version "2026.12.8"
  # yuna-release-asset: Sentrio-{version}.zip
  sha256 "c46c2f442680cb9fc6e82461766f20c78edad7bbd16c4230ef621c5692c9cdeb"

  url "https://github.com/YunaBraska/Sentrio/releases/download/#{version}/Sentrio-#{version}.zip",
      verified: "github.com/YunaBraska/Sentrio/"
  name "Sentrio"
  desc "Menu bar app that auto-switches audio devices"
  homepage "https://github.com/YunaBraska/Sentrio"

  depends_on macos: :ventura

  app "Sentrio.app"
end
