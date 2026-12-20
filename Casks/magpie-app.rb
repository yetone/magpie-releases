cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6873"
  sha256 arm:   "f6d6247f97a5d20b4e68e1baef011a9d8f2af0e8d13d0b0b7681c385971900d4",
         intel: "fa681fcca8cf7a7957fcadb24d3bf9ed7688e92e750902bd5e0b8c94f12c2115"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
