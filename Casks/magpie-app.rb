cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8082"
  sha256 arm:   "9b601850da8b590e67f4e5a1415e055e8e309433a86e2d87cfef0b29568e3a34",
         intel: "f9920f9bb9cd3eb12a204c7005cf6cf50892cb5949af1dbe4efa1e0860096996"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
