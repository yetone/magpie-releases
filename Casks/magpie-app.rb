cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5828"
  sha256 arm:   "024e65becf250f6f93a8522ee7f292e07ce73baaffff92d80b7dbcfcec00f019",
         intel: "1872e562222bfeaf6c77b217c81ecf139aac8618c80a1791d1ed3bbbc9851ec5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
