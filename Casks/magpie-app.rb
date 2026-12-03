cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5498"
  sha256 arm:   "92e28fb636d5234d706a1719d85fd6bf4b7dc426139a5f0ff9d8374966f4ac26",
         intel: "09f5573b7ea7d8cc129db20fa730d13e12cab7967fcee7449525469a63ca0e22"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
