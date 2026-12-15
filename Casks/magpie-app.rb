cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6588"
  sha256 arm:   "ebb8299e09cb72d3a6c0d99fa74d7f7e83fc215fac7fa38565e793c5aa963860",
         intel: "90a99406e066522b91d9cdfe8accf912eab14f88b01d952c651c5d6f74d1c546"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
