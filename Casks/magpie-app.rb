cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5272"
  sha256 arm:   "8ecd826835248acc3937eef11b10128d6381c8bbb7496ac014dd65b6c830a328",
         intel: "a84f22a4ce2cdfe575c1e0b6747265a658ff4e46f30f10ae77f98597f4a374ad"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
