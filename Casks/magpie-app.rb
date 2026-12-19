cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6734"
  sha256 arm:   "f673e8fefc684437ceadbed7e4311d8d6aa7c06aa0e371edd7ded5983465f228",
         intel: "fdecddbd75f5e065291be972a2d154e5910d7e979809b34a1b6bae0f450b83d9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
