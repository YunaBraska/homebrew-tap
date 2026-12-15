cask "issuelight" do
  # yuna-release: YunaBraska/issuelight
  version "2026.12.15"
  # yuna-release-asset: IssueLight-{version}-macos-universal.zip
  sha256 "81c87b3585ff44d6be662aa30080c53e808618967d82d9f383424814002332aa"

  url "https://github.com/YunaBraska/issuelight/releases/download/#{version}/IssueLight-#{version}-macos-universal.zip"
  name "IssueLight"
  desc "Infrastructure alerts in the menu bar"
  homepage "https://yunabraska.github.io/issuelight/"

  depends_on macos: :sonoma

  app "IssueLight.app"
end
