cask "pearchha" do
  # yuna-release: YunaBraska/pearch_ha
  version "2026.12.28"
  # yuna-release-asset: PearchHA-{version}.zip
  sha256 "2eea5e08a4367917d5b6a7523c12fc948fb8bea02129668da2858d4204a79c09"

  url "https://github.com/YunaBraska/pearch_ha/releases/download/#{version}/PearchHA-#{version}.zip"
  name "PearchHA"
  desc "Menu bar dashboard for Home Assistant"
  homepage "https://github.com/YunaBraska/pearch_ha"

  depends_on macos: :ventura

  app "PearchHA.app"
end
