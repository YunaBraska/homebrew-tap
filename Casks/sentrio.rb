cask "sentrio" do
  # yuna-release: YunaBraska/Sentrio
  version "2026.12.21"
  # yuna-release-asset: Sentrio-{version}.zip
  sha256 "ee899fd0ca91f7eabc14cfbfefddc0e0f4a6477086976fdf1d917039dbfc3a81"

  url "https://github.com/YunaBraska/Sentrio/releases/download/#{version}/Sentrio-#{version}.zip",
      verified: "github.com/YunaBraska/Sentrio/"
  name "Sentrio"
  desc "Menu bar app that auto-switches audio devices"
  homepage "https://github.com/YunaBraska/Sentrio"

  depends_on macos: :ventura

  app "Sentrio.app"
end
