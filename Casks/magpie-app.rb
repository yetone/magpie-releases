cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7808"
  sha256 arm:   "80ddf40a98a1b9420c7e5847d1e8cfbb33430e32f5f6695392a641cbdaa9040d",
         intel: "c946de52b02458c0d75c3b2eede6f466824abdb5da0a74b8f1fa138f1ec105f2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
