cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5967"
  sha256 arm:   "502ae7d46797983b966585557f56f3983efcb5a313382f5ba9e23d38cd6c55f1",
         intel: "ca82be165c340239c3abcacdc1f16e5c779c3e5fa50a9b584465ab8118eae715"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
