cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6297"
  sha256 arm:   "5a5adc0d741f5a6d5a3f93aaa81c106a4ccfff61926726a9aee960eec520da3f",
         intel: "24deb5148a339f5e5fcb93a9e72d492c404b4d3132ca4934f7bb5594e136a3de"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
