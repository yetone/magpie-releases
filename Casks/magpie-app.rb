cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6668"
  sha256 arm:   "0e90731c241c64fb854f6fecc0d9d2585920baddb470e4f0aa94bbd1bd53f341",
         intel: "4b4ad325b3bd9423662bc7f891e8971706cff5fc0402038322e147f2f75ece18"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
