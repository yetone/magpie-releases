cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7819"
  sha256 arm:   "6eef14cd1cfaccbf9650073173af15bbe0cde41db275af3d4f3b31e71be85ada",
         intel: "0b11381ec2610a5792154deb98d393dc555b9174cf29884b9317c82273ac0301"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
