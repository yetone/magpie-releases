cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6351"
  sha256 arm:   "48742bc84ebcbff195df9c7a0508813efa6c2f154abea29b129d922bdb9d944a",
         intel: "0900f976f2b469634e8b62ef2197920fa8ef2d64d045fbe2f9e01d47a2a8d079"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
