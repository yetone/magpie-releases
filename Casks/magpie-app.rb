cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7697"
  sha256 arm:   "871282f9a32363c4fec45166e6ae56426cd08fc9dfa36cf6157e56471387b178",
         intel: "f4c0a759d66e1f61271783f99a1ed2f2ecc19456e8e3a78db4e107e19c1597e6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
