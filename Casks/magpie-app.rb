cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7471"
  sha256 arm:   "b19d05e96b67ee3cd38558d66d1ed841f478b69f08df9f55d3906128ac32c4f7",
         intel: "232ca90b1e01af3b3767397c55f296b51eb0fd03b041dd1af3ef670a55b2014a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
