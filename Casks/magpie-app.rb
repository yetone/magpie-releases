cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6637"
  sha256 arm:   "0863cbae355e5f4e6e8b53809a3d066f8b6b81566f949988d79c70ebf0a20ee0",
         intel: "80509740e0278d2e7e3064c35be71f5fe3304ac1e97a74ba4e23190e76560ae9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
