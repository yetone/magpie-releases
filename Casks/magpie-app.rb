cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7283"
  sha256 arm:   "b938dbe82de417375f46edeef8f6ebfcf3dd6e325cb409f658039939bbba8dac",
         intel: "e9772471fa255530f5091a24375c5a1bb2ce738074cdb2aeb2c17305a0663bbc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
