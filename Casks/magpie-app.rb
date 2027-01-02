cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8262"
  sha256 arm:   "d50249ccc36ac52476133b403027a5aa48098b899f06554e0dc15641682fd95a",
         intel: "f4f8b46bfc8097ea589081f1b864d7578d7726672278223870a15ce957ee5538"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
