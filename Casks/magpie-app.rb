cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6856"
  sha256 arm:   "ecc1fcf3d152eaf229e4ab9b408fc7ceb7dd81fa3af82f0ea4323add5f938708",
         intel: "5ebe5fd1e9369fc8b7bb6019d59d4e0532f198d7d5167b92923c7ef7dfbdd129"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
