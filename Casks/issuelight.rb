cask "issuelight" do
  # yuna-release: YunaBraska/issuelight
  version "2026.12.28"
  # yuna-release-asset: IssueLight-{version}-macos-universal.zip
  sha256 "c6d77afa3551efaa0b27beb63aeddef9cb58da4f2aaa95a1e278768a4d7f8fec"

  url "https://github.com/YunaBraska/issuelight/releases/download/#{version}/IssueLight-#{version}-macos-universal.zip"
  name "IssueLight"
  desc "Infrastructure alerts in the menu bar"
  homepage "https://yunabraska.github.io/issuelight/"

  depends_on macos: :sonoma

  app "IssueLight.app"
end
