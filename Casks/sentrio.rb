cask "sentrio" do
  # yuna-release: YunaBraska/Sentrio
  version "2026.12.1"
  # yuna-release-asset: Sentrio-{version}.zip
  sha256 "c73c25fe984b02bad0eb0338903772abb4b6a064b2b79dcf95ad0c1c19057e29"

  url "https://github.com/YunaBraska/Sentrio/releases/download/#{version}/Sentrio-#{version}.zip",
      verified: "github.com/YunaBraska/Sentrio/"
  name "Sentrio"
  desc "Menu bar app that auto-switches audio devices"
  homepage "https://github.com/YunaBraska/Sentrio"

  depends_on macos: :ventura

  app "Sentrio.app"
end
