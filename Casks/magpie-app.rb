cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6426"
  sha256 arm:   "d629422e675dda967b9bca775646f5cb088c7f3f22481eb279afb33787771f61",
         intel: "602960a8542a937db9ee6d25cc02a489dea4c151fbc0ba30d78c04c80797a48a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
