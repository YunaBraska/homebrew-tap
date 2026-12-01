cask "pearchha" do
  # yuna-release: YunaBraska/pearch_ha
  version "2026.12.1"
  # yuna-release-asset: PearchHA-{version}.zip
  sha256 "a377f2352e9b8e29f4c836d51a92de2d3e82d6c69ea60a0751b9e6e93b99e7a8"

  url "https://github.com/YunaBraska/pearch_ha/releases/download/#{version}/PearchHA-#{version}.zip",
      verified: "github.com/YunaBraska/pearch_ha/"
  name "PearchHA"
  desc "Menu bar dashboard for Home Assistant"
  homepage "https://github.com/YunaBraska/pearch_ha"

  depends_on macos: :ventura

  app "PearchHA.app"
end
