cask "issuelight" do
  # yuna-release: YunaBraska/issuelight
  version "2026.11.19"
  # yuna-release-asset: IssueLight-{version}-macos-universal.zip
  sha256 "13a25fcfef593a432da5ab529cff506582dbae0c120c841774eb22c4488b4ed7"

  url "https://github.com/YunaBraska/issuelight/releases/download/#{version}/IssueLight-#{version}-macos-universal.zip"
  name "IssueLight"
  desc "Infrastructure alerts in the menu bar"
  homepage "https://yunabraska.github.io/issuelight/"

  depends_on macos: :sonoma

  app "IssueLight.app"
end
