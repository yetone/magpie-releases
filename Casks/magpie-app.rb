cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7117"
  sha256 arm:   "8413a8b02c95aeca93ff3b93a86abc28bd6e106225c94c4aacb879bd2b348aa0",
         intel: "070651f18162c666a4d9870c6f4868454288d3d87bdfda80ef9dde77710fb9cd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
