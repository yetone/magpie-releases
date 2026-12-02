cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5428"
  sha256 arm:   "dba36cf9e3d205c179817355cff897206c2bce066ac6e0deda3eefa436b6803b",
         intel: "42e52ba1f4c6aa759094c3986d8b1bb8b4ac7795115a51cd9b9cb735f42b5c72"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
