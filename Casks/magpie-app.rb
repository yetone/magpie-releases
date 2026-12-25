cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7642"
  sha256 arm:   "0877e91e2884109453d8c63d5753e9cb9e1cbd56fb0f54baf6132a547c1e12e5",
         intel: "56ca665f8ab4ddcd6c0fe7645726c802cb82d908e3f7865f4cb0f5ada0f96df4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
