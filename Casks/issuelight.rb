cask "issuelight" do
  # yuna-release: YunaBraska/issuelight
  version "2026.12.12"
  # yuna-release-asset: IssueLight-{version}-macos-universal.zip
  sha256 "47bf8b4097b6fed1b6fc7ae64bce0d85cbc3c4ac9bc8e823516d0f1c7bc859fd"

  url "https://github.com/YunaBraska/issuelight/releases/download/#{version}/IssueLight-#{version}-macos-universal.zip"
  name "IssueLight"
  desc "Infrastructure alerts in the menu bar"
  homepage "https://yunabraska.github.io/issuelight/"

  depends_on macos: :sonoma

  app "IssueLight.app"
end
