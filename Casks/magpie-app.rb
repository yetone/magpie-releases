cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7484"
  sha256 arm:   "52a519b692e8b094c53108023fe74b4d55ac9d6d90dadd4bdacdfa7331e66f25",
         intel: "76ca8972cc5493f5a1ee0210c7c7ef5ba6f14020138cb30b2b5417d755b2e27d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
