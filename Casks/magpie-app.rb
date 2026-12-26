cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7786"
  sha256 arm:   "a48bcf0947ca679ab74c0c977b80293cf479e7ca614cd2fe034b278cc5013b3c",
         intel: "4e46e53a56a99693193e6c8c9b6d7b3ce172761e66b15cba4e22db3ad23d8def"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
