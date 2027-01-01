cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8208"
  sha256 arm:   "ab485060c840c38f8ce0a127d9299b8ecaee88b7203530ee0682f29b19dac32a",
         intel: "9d9e89a1908468b4268180775a39b7c68e617d15b81e0df38647ac0e27df5e85"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
