cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5317"
  sha256 arm:   "38c7223294e8c08f34e8e00da342d159ca96dd9354d9e7b1b87c7bb62709ce9e",
         intel: "9936ca567c3b22274046ce68e5669f89c9e40ff71a726b40f0a3aa3a4f6cd3eb"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
