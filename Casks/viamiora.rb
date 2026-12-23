cask "viamiora" do
  # yuna-release: YunaBraska/Viamiora
  version "2026.12.23"
  # yuna-release-asset: Viamiora-{version}-macos-universal.zip
  sha256 "e9079c26ef62ed0de986dc7a0394e7b6501d97dc3883c227276f73b8997ee193"

  url "https://github.com/YunaBraska/Viamiora/releases/download/#{version}/Viamiora-#{version}-macos-universal.zip"
  name "Viamiora"
  desc "Schedule and join Mividas meetings"
  homepage "https://yunabraska.github.io/Viamiora/"

  depends_on macos: :sonoma

  app "Viamiora.app"

  caveats <<~EOS
    Viamiora requires macOS 14.4 or later.
  EOS
end
