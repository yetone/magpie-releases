cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5170"
  sha256 arm:   "0deab7805764e8859d7c2170e8582129a9591be3ed5b08488c2f7da0b66155c7",
         intel: "9f8b9e741df2a3c3d7619827b809410741b66b7c873fc437c5c97ae22905120b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
