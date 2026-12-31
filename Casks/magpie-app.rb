cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8129"
  sha256 arm:   "64f1cf1e68feb68cbd4509e04a3f372d7e37df90724e22ec5aeaadc920b6fb01",
         intel: "5f9e32dac25ede08eafee6c0e816e329d94402bee5961e0e7a5fd6f983de51e6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
