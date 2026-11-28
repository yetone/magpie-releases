cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5058"
  sha256 arm:   "b8a280b88dc1961935ae102ea7d828724af9c0684fa5bfd531a8f5add55a98d4",
         intel: "714aa4165bfeeb69cd1421b483d0506136c7731a576dea53c5bce1b3d53d17b9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
