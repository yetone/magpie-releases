cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7921"
  sha256 arm:   "953719a11a1660bab80ad85685b541b79001e447ce8d803870ba5db76e21dda9",
         intel: "d1b66a7ad67c3dd185a81d4982ced881d817baf656f50d07ae14bbe423e1d11d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
