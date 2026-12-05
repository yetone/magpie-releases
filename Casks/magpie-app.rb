cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5752"
  sha256 arm:   "164b281ab1fb893e74e11179c57fb1d0b672167ede13ca9835abad7deee986ff",
         intel: "90d8985e6e971f62aa7056b129f74d85b1bee80455539a3c0699e0981891b101"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
