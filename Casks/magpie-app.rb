cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5885"
  sha256 arm:   "4bb76e277e4173f95632b2a1a4acc02b8546f2634fc70d085366a764153e069b",
         intel: "ff5fbe3f8add98788a777336fb11b1b1f9036ff97a0df1565cbd58a6e5dc54fa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
