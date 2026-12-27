cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7809"
  sha256 arm:   "04cc492e0f1d12462a7f0c340b456d67703359c371b40949658dfe60539b00cd",
         intel: "6099462c85d44ea1e2165817a17f16b4728086a89a2b4699e0f9aeae6f01c51e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
