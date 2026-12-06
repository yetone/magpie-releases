cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5797"
  sha256 arm:   "34b629124825368e96786f9356f6726b521265b883e1182cb753a9483f61cb31",
         intel: "d63520a06f4fbe5421c778224a2928490c28a406877339aa9372ef157ec84b5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
