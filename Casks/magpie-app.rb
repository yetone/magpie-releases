cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5916"
  sha256 arm:   "9a1e1ff1d6578c6e8fb0e5b8b18cc108c7bf9003be2cbd606e135a0484f24cf5",
         intel: "405a16f2ce26bfb00179a3fdfdb144e7471a80ed47c72c09e9ee4e4316f9c062"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
