cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5445"
  sha256 arm:   "bd42e708752ddd22df6130616ec90368168a2d62bc7eb2947ed4d82da3ff5cd6",
         intel: "ea00b1ddb58f7574202eb01fbc7db62f4201f32563f044fdc26a8bb9f56a0714"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
