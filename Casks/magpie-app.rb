cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6459"
  sha256 arm:   "bb752f86e6a9ffca71c8aa3d0c7c79eca232971132344793a572db6bb5b1baa4",
         intel: "1d0d08846157b3540bedbd05f9b3cbb6b2756513d489737f07188d7726acbd85"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
