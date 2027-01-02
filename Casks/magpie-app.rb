cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8273"
  sha256 arm:   "99eb8f7d8ac0d1911138655fe54d460a6ee19cb80140a4609fc41b6af0a7f51e",
         intel: "f6bd833db5ee20f71fe21f45295e51bff2741627134e4e8462150b35778c8433"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
