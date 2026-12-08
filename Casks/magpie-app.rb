cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5974"
  sha256 arm:   "21076501bc7ee1a98f90e723f206b12c52ca3d80ca7f895d6bf9680d19e81c88",
         intel: "9bd166057765f3fc76f34a88fc5ae0c5acfca88796ca6731503260fd7663c4e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
