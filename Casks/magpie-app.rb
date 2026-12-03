cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5504"
  sha256 arm:   "8d92db54ef543a88e74c41265925635b8df87621c5c0df218441ac55793d7084",
         intel: "97f51762f8637e83e4db3fc357599fdd7f2465d9c3474299f42a3160070f54b6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
