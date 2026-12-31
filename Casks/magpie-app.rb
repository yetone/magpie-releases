cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8117"
  sha256 arm:   "4f28d18caa0965e2517da931aaa5c94c88d5d0ae8cc782c7e9f58a38e31b9346",
         intel: "144e7f2454ef86d19ea03da5b166bce1da82f6deb553a3ddff1259ecc3f17590"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
