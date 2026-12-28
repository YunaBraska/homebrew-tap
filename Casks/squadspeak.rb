cask "squadspeak" do
  # yuna-release: YunaBraska/SquadSpeak
  # yuna-release-asset: squadspeak-macos-arm64.zip
  # yuna-release-asset: squadspeak-macos-x86_64.zip
  arch arm: "arm64", intel: "x86_64"

  version "2026.12.28"
  sha256 arm:   "f94207eafef4e93f27c5a6f97d276aed2bd062c038202ba05369a18db2c2daa7",
         intel: "63f05d6d88f8f73cb362d99930ab8bd1b4c8119c0ce5c254f5bff7ee25078975"

  url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-macos-#{arch}.zip"
  name "SquadSpeak"
  desc "Voice and chat for local networks and private servers"
  homepage "https://github.com/YunaBraska/SquadSpeak"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "squadspeak.app"
  binary "#{appdir}/squadspeak.app/Contents/MacOS/squadspeak"

  caveats "SquadSpeak requires macOS 14.4 or newer."
end
