cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7736"
  sha256 arm:   "9d15ecf036322bf5bd4fb825be857685735b95469a70e1d9babe0d206f716045",
         intel: "cd0881e491c10764c9fb7c6cec8bf42d30e139a05d92c5bd9528715f38df04d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
