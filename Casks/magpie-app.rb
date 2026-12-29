cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8025"
  sha256 arm:   "77e621387bafdf052f60cbcec3ee5bced57cba5ca2c6c79ca3df9c38aa1cd3c1",
         intel: "f6fdc63b363aa85bfa57d9a15bbf5599706d7f42e062ef6660b60ba3cc9c2238"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
