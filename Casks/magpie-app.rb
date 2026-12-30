cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8072"
  sha256 arm:   "787713b4422a944196edf95d7806b7a4dc46d6cdf79c264708792ae219f464d6",
         intel: "c3dd263049684ca9bc09fd0f4ec2c84a92ade1bb5b7df3a1f7b84c52520a69f4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
