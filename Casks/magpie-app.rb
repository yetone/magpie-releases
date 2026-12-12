cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6291"
  sha256 arm:   "5b68ea7a4b27e9901b43a395e14e4eb710382d4be2a58b7ffe057cf82f885f78",
         intel: "b874d605fcb596e069782d6e1b1ef7cde5b7c8fdf00c337f67c06fbb2d73346c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
