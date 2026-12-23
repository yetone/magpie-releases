cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7198"
  sha256 arm:   "d86412e4544458dc08d712160e97f1cae730ffc86ea72ad2fa7b133b1a219043",
         intel: "2430b1788ab5407d930da04e489dfb6ef4215b06d521888615bffc6354eb5751"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
