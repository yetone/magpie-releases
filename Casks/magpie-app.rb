cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8076"
  sha256 arm:   "084b456f89d182076011ea3bdae15da335e01d6e8949d26fef8ecbdd4e7c0bae",
         intel: "9a6514f54f7100fe37fe3a12e3adc02bd195809ed0a7e62fcaae1c3e86194ac9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
