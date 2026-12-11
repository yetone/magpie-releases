cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6258"
  sha256 arm:   "f3f89b77d0bac915510a497cd6057994ce4a38e24a5e1453866b2d7852995f2b",
         intel: "2edfe9ac4bd7c761a0f18a28a29c1dc3aad72ba0c5a429b743ee2e3f58066c6e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
