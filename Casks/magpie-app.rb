cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5375"
  sha256 arm:   "34fe724a0030bb6e1d58dd380a856c890e58a429dcc6fad61434646fa4a385d5",
         intel: "130977e96be7246fa236775b1aabe56aa5254dbb1d114220e5fd13bed75cb6b6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
