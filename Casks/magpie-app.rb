cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7800"
  sha256 arm:   "51b35b17f1fbb2c78d0050a2e071f845ad6b64cc021a165b938595fa5c407674",
         intel: "5773503143eba6f6ed92c9b3488f3c6f2e16085f42190350642f5e39b01a5215"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
