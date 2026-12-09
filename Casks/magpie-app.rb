cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6029"
  sha256 arm:   "7119962806e4764db0dcb6d7f7c0937eda8bba640e03539dc2bd728e9e61d730",
         intel: "9d5a0591281aeebe86869acd0c171abece9fe21496d47560146cba2aa047ceb9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
