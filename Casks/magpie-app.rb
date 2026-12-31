cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8130"
  sha256 arm:   "dc9b8780d21300462faaa51b9897a19fa6842875c0a1ed9b2594b60df57c9d7a",
         intel: "cb66b6daeddf4b849e6c9526b3b09eecfc8ee563b63c533c98ea3b5645ebca33"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
