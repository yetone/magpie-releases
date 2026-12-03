cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5474"
  sha256 arm:   "e5f1fcf5699f2110b8e41eb998b17f892d52a1639f869e38d4b831bf4a46f9fd",
         intel: "2d0d5059d96247f5c1490ebee44e9f4fd282fb2ce4e74fb457c1b580c478e7b0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
