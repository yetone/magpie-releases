cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6712"
  sha256 arm:   "a1c5ac9fe61718d59f7a55022a7d26e5d94f63f0cc19572b0c503dd8d9bb35c4",
         intel: "73bbd16294711a02ceee3e97af2a07466d8d742bace1d65eb658e8fe46eb337e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
