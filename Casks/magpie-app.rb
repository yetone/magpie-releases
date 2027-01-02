cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8249"
  sha256 arm:   "b64b7be2392dc874ddac942b2849fdd99781009a82096f429920f0ff7cc38835",
         intel: "5c6e6f57db3813ee9106147b9e937939baf6ac131d7f6ceeb0d83ff7640e470e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
