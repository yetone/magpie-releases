cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7362"
  sha256 arm:   "eea44d58f4a62e31326ced9e218d9d2a73fd7c3633f9d7d5831657381ec7f0a8",
         intel: "bf2df4e9c1cd178d4837327b8cf98f51ed580a55c685e8b523b2f5f977158f24"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
