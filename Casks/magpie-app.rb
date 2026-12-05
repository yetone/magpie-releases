cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5725"
  sha256 arm:   "e3368bf9e8904265cd954437b9c5e985a2c395b73ca330613d711700ce978816",
         intel: "657647242d7c737a68d3a68e23e849c111a5857afe221226f2097dc1e6a325d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
