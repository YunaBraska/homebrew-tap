cask "issuelight" do
  # yuna-release: YunaBraska/issuelight
  version "2026.12.8"
  # yuna-release-asset: IssueLight-{version}-macos-universal.zip
  sha256 "8427bce530c5217f663afdf6568abaeff2035bf72dfa5d830e4f00959557d0ee"

  url "https://github.com/YunaBraska/issuelight/releases/download/#{version}/IssueLight-#{version}-macos-universal.zip"
  name "IssueLight"
  desc "Infrastructure alerts in the menu bar"
  homepage "https://yunabraska.github.io/issuelight/"

  depends_on macos: :sonoma

  app "IssueLight.app"
end
