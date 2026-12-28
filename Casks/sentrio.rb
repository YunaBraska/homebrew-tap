cask "sentrio" do
  # yuna-release: YunaBraska/Sentrio
  version "2026.12.28"
  # yuna-release-asset: Sentrio-{version}.zip
  sha256 "1819ca51cc5c4e52293ccb63f2f2126e052e7948dd9c1fcd53aa48ece2edb192"

  url "https://github.com/YunaBraska/Sentrio/releases/download/#{version}/Sentrio-#{version}.zip"
  name "Sentrio"
  desc "Menu bar app that auto-switches audio devices"
  homepage "https://github.com/YunaBraska/Sentrio"

  depends_on macos: :ventura

  app "Sentrio.app"
end
