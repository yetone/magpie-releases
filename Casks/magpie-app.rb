cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5125"
  sha256 arm:   "20bc56f79ab055365c37fa4171dbeeb5ab8e35a6cefca5457e494bbb2622fcf8",
         intel: "59455994a09b84dd02321d5ae4ebf4761ba39821016439167aec24cd69b517a4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
