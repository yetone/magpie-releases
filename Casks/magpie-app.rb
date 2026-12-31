cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8157"
  sha256 arm:   "d45059b869e19d4c565aa43d5d992d6e5efaa373b871ae41ca18638fa170682f",
         intel: "4b672b8ecb8e4bb7d68c9b967be387a732f31c5bc73ec9e583cf260262600b1f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
