cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5285"
  sha256 arm:   "46305d2a81cfd2c64ca9387915c24bb9f0dacb3f08df26347a76d464606a5d19",
         intel: "fadb7124fd0aa25343ff21b7b3e212b042cfd0a3a762343ff42447c81911e869"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
