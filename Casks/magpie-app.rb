cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7160"
  sha256 arm:   "cb2c562f5047ed8d5fdf41d63d94c544533b7fd2197242c36c78a9dee6fe0f2f",
         intel: "ade56211546066fbe01ff2b9572bb164290df7ecd83633ca9738a21c503e66be"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
