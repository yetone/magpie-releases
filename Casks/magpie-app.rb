cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6250"
  sha256 arm:   "7a215970f992818c71777aa68b8ec603dfd4ca109932942c6e1d168238ae1187",
         intel: "d8b233e50c453a922d3eb10b19171254ee00d78e089846b76e7aeeee83ec1a71"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
