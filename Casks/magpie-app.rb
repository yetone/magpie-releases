cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6061"
  sha256 arm:   "8922a26b358a2be5a123238531bf9a142ad5e40f8b9edbac30c16339df6661f6",
         intel: "7230003bea2e4c561fc89d4061cd5fe72f5b40fe93d7e15586972b31342d25db"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
