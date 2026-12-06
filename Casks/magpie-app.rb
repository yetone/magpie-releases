cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5816"
  sha256 arm:   "ca7931b42ea9b73c8df7e1844dba7a6de7e20562028c61d93c27a3046495fc95",
         intel: "5e92df8e4a67c1c363c0db2459bb98eeeeaccf914d95ae1390a430677aa39394"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
