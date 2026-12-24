cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7423"
  sha256 arm:   "e6640192e35424a127ef3297201ee042a00b2925308f23cda75a0f7b3e9ff743",
         intel: "0363c92bcded1bb912179f1ca8e9a0781880780d31074d7b7d51f7c89a3ed5a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
