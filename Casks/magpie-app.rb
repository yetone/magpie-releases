cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7776"
  sha256 arm:   "604494abee2fac32a43837085f7ae227883f51cede1d3a9eae9ce348ff272353",
         intel: "4adadd92d0ddf82d08a43a14580943f3ca97012fcafad397392615318a1d12bb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
