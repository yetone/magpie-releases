cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8139"
  sha256 arm:   "5230a3cb00d82250786ee228a12e3a401956d035402b1c1b4feff4d4852ad046",
         intel: "5e433ea2713a5e0c46f36a488de10386f8f3290f45032f65b9f1ce27abb658e3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
