cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8207"
  sha256 arm:   "6586730f809e0adbcf15450cd57650b6048ef1020a5740769937da1963314539",
         intel: "30f1ec0ddcd326d66aedfaf2de5791760f9b7930ac62cc76383e2d93bf4f3131"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
