cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7475"
  sha256 arm:   "7db8af0c5e0cdafe1640e1bff51271b384dd711f23e7c8c2a510c716afd21388",
         intel: "70c10c84f92732e786f5a4123d5fc458dc76b34d9f642fc7003e050527b6d25f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
