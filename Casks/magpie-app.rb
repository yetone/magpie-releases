cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5596"
  sha256 arm:   "c64cea29ab4768872559c16af635d748042f7dcf4fd08f497d7f4fa5b7431e82",
         intel: "dc68694ae23b527a8eaace572776c69874589050eb72e102116a267b3ce2cca7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
