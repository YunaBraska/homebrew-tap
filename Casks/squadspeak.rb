cask "squadspeak" do
  # yuna-release: YunaBraska/SquadSpeak
  # yuna-release-asset: squadspeak-macos-arm64.zip
  # yuna-release-asset: squadspeak-macos-x86_64.zip
  arch arm: "arm64", intel: "x86_64"

  version "2026.12.24"
  sha256 arm:   "793349ea4d3dc204bbea49c57ec8869776412b92ea4a3a68f2d71a868a5c8618",
         intel: "793c27ec58fa7b90079a3a9df3fd5650286329b05aba15fcd1753375514d040e"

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
