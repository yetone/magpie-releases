cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7928"
  sha256 arm:   "a3a84bc3b6454b8298744578bc8f6fbd8fa30e81f6468f17a644f0dd608325f3",
         intel: "e95e0708cc3192235ce849b855f7bae96ce7f1dae44c3849be6f43029cc83254"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
