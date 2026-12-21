cask "issuelight" do
  # yuna-release: YunaBraska/issuelight
  version "2026.12.21"
  # yuna-release-asset: IssueLight-{version}-macos-universal.zip
  sha256 "ec6393abc9d6e2325c38060a3742362ba35087a3f412295f34587abf90b70c9a"

  url "https://github.com/YunaBraska/issuelight/releases/download/#{version}/IssueLight-#{version}-macos-universal.zip"
  name "IssueLight"
  desc "Infrastructure alerts in the menu bar"
  homepage "https://yunabraska.github.io/issuelight/"

  depends_on macos: :sonoma

  app "IssueLight.app"
end
