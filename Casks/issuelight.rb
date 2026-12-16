cask "issuelight" do
  # yuna-release: YunaBraska/issuelight
  version "2026.12.16"
  # yuna-release-asset: IssueLight-{version}-macos-universal.zip
  sha256 "1e5270a77635c27e6b4df545e99e1a15ba53cd83e93f5cfa38860349403e331b"

  url "https://github.com/YunaBraska/issuelight/releases/download/#{version}/IssueLight-#{version}-macos-universal.zip"
  name "IssueLight"
  desc "Infrastructure alerts in the menu bar"
  homepage "https://yunabraska.github.io/issuelight/"

  depends_on macos: :sonoma

  app "IssueLight.app"
end
