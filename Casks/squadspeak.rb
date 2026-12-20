cask "squadspeak" do
  # yuna-release: YunaBraska/SquadSpeak
  # yuna-release-asset: squadspeak-macos-arm64.zip
  # yuna-release-asset: squadspeak-macos-x86_64.zip
  arch arm: "arm64", intel: "x86_64"

  version "2026.12.20"
  sha256 arm:   "a6d1def06547fbc35bb60d0d9186002c2efddc6dba0735e8c7cbc58079b87fc9",
         intel: "7f628e15df3b5911bd83e4530047a218c151d05d08733ed9c04aaf7f3c004851"

  url "https://github.com/YunaBraska/SquadSpeak/releases/download/#{version}/squadspeak-macos-#{arch}.zip"
  name "SquadSpeak"
  desc "Voice and chat for local networks and private servers"
  homepage "https://github.com/YunaBraska/SquadSpeak"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "squadspeak.app"
  binary "#{appdir}/squadspeak.app/Contents/MacOS/squadspeak"
end
