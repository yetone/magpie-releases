cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6257"
  sha256 arm:   "cbb3174e96cc57baaca01628f054f030daf67c22154c817a668cef9b182d579a",
         intel: "9124f27913f211d79b46da36fd0786ac0eb0a03dfc7800e537e19d09cff7b45a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
