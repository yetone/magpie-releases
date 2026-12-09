cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6010"
  sha256 arm:   "3223d34723e1215a776bb3e2d70c78e072a5e179d70ce7ca53c6b0005b8cab92",
         intel: "931c79728e8bbab69f56156f994f71d5c94220e84921dd04198c9f6a58ce407f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
