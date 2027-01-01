cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8194"
  sha256 arm:   "09f638ed0d5bac38d7340a48518621cff93fa6121995047d5ec5cd614905475a",
         intel: "8bf963f9053df452e3edb6b29670a69aa990de12e08fab935567bd0ca043d963"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
