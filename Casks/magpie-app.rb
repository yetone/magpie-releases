cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6333"
  sha256 arm:   "72e2e0fb7fa77e3f21a6217321db889fbf642734cdced5c36af06ca412181e5e",
         intel: "75ff5325781cacf8a13a348f33d7531d395aec264a36e219623325de0ca34a29"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
