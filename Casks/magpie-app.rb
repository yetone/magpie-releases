cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6659"
  sha256 arm:   "7e99b6d5f935c83bfebf54b90e94973b60230ac1c9cabc932edb6405cad435c1",
         intel: "977a997fd97a0345c474db2920903b1d325595989f7e606bca7fcd7a012db894"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
