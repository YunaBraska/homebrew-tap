cask "squadspeak" do
  # yuna-release: YunaBraska/SquadSpeak
  # yuna-release-asset: squadspeak-macos-arm64.zip
  # yuna-release-asset: squadspeak-macos-x86_64.zip
  arch arm: "arm64", intel: "x86_64"

  version "2026.12.22"
  sha256 arm:   "8a8fe43f4f16d392daf23d41b36cf8db2583f078624bd5ed6181c8dae78c30f2",
         intel: "99c445b12c69f01c8d67646d0f7a8d5dc3db7c8e76827e57f8d25de9c7f8c092"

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
