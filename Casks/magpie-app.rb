cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5534"
  sha256 arm:   "92f6fde6222e230be5b0f1588becda7264e9f228bddfe4a5882ae6c7e51915b5",
         intel: "98f415691210fdfd70ae2aa7c87fad83cf864fb82aa52a20b6888003558df96e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
