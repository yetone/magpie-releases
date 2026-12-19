cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6753"
  sha256 arm:   "f73841bc5a370d1e9e4553d13d6b5f47d7fbd7c48fe9feec64f21488f5058bef",
         intel: "722ea8cb0767179cb815943f008a11be0444d1f3431f27faa84a56fbcc070d77"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
