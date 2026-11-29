cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5095"
  sha256 arm:   "7abd9a08ea3b08d025144dd90f13fc98757d2b80469193afae23d5a3b93c74cf",
         intel: "0fab701beb7b8393bdd6febd94ed32ebffbac323ccf5900d24c667e2df7ea91d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
