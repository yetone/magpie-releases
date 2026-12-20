cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6913"
  sha256 arm:   "fb180462e10620182c19779b9a6fe006a14b6376a623e7306bba47fbdec661ba",
         intel: "b7dfe1232a1c43db6e1c6fe3946abd1611d8b35c071b5df0bc4845bd37743b0f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
