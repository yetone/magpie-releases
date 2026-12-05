cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5720"
  sha256 arm:   "c2182fb4fd8f8c0c9a3969b8a5cd24c55c48beeeb90c44ee621386366748d720",
         intel: "3f4ba50eb15a948faa608ca6b8ac27be61c3cc2220b50030064f4276a1e9c347"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
