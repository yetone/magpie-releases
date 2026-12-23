cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7195"
  sha256 arm:   "382dd6cc4cebffdc46cf499ba5f7019712ceb6544f710dde1f996284deff70e4",
         intel: "bcca9bf1c7f8b884d2ed9197193946248674127f810935c7a251f7b6eba50cd7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
