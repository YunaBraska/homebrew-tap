cask "pearchha" do
  # yuna-release: YunaBraska/pearch_ha
  version "2026.12.21"
  # yuna-release-asset: PearchHA-{version}.zip
  sha256 "6c00e8e5d49194ad0d5182fd834d28739e511eb7f4dcd5f38110017182342e9b"

  url "https://github.com/YunaBraska/pearch_ha/releases/download/#{version}/PearchHA-#{version}.zip",
      verified: "github.com/YunaBraska/pearch_ha/"
  name "PearchHA"
  desc "Menu bar dashboard for Home Assistant"
  homepage "https://github.com/YunaBraska/pearch_ha"

  depends_on macos: :ventura

  app "PearchHA.app"
end
