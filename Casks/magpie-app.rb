cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6793"
  sha256 arm:   "f443cf4e19ab34a85b65bb3197ca9c90ea9693ba05eb30f9145bc730d8ae4444",
         intel: "ef3419e3c8d9546465a807814ae4ef2a766d5a2c3de17af1c3292700f4cf9caf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
