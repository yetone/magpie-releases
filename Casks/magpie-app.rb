cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5849"
  sha256 arm:   "e554ee609817a9906678772226e9c36a3b5a50dd32c176d7545fb9db1fb83860",
         intel: "05d8994b4e5cf2f1d585a54a591b7eff341801911039a740d32abc4627771354"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
