cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7430"
  sha256 arm:   "29c895ccf3417103f64c4d2563930e072169cee397a507c34d6ef598c737ca2b",
         intel: "26475016152f3053e7b8067adbf817132b441a56a910909b49bf129945ff2961"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
