cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5564"
  sha256 arm:   "f48d2b9229a0a5a2843ff2e02b9efce4963795983112617dd2bfce970f741bf8",
         intel: "8078b3b49340835891cf1726c85fb594035939779eb41dd7e2f6f408447b7ef4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
