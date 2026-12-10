cask "pearchha" do
  # yuna-release: YunaBraska/pearch_ha
  version "2026.12.8"
  # yuna-release-asset: PearchHA-{version}.zip
  sha256 "3c60b1cb62ce8e24239a418d8d6b31b32b2b7fb8b6469109417e481d0ecef90e"

  url "https://github.com/YunaBraska/pearch_ha/releases/download/#{version}/PearchHA-#{version}.zip",
      verified: "github.com/YunaBraska/pearch_ha/"
  name "PearchHA"
  desc "Menu bar dashboard for Home Assistant"
  homepage "https://github.com/YunaBraska/pearch_ha"

  depends_on macos: :ventura

  app "PearchHA.app"
end
