cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7667"
  sha256 arm:   "7c3264fd7df001face9a8030976a4f4ac8afbcb6186cee1f3fd065cf3c5df7f2",
         intel: "e0911537423ccde35e0e93299a6567b06257bf26713c6062d5180cad7c9da518"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
