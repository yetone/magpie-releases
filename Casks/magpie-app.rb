cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8102"
  sha256 arm:   "83e189a4b6503bc95b929e03af3a3858ff100a792dc772944d27b51ee322776a",
         intel: "78757d0b718b047ba69c9c1dfdae6aa083a8a8c9fc38221cb36ac3884350bb92"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
