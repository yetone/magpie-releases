cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7957"
  sha256 arm:   "7fc1a71cd6c8d936d1a5d566d404114503398e1c59b87d6596b3ce71cab099f5",
         intel: "9609552d4891e410666308ba0e60c58ab4140da384fa3744bb34455882d62574"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
