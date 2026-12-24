cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7347"
  sha256 arm:   "95021e2de8a1353f591f984f0d6cf34d4c4d8d8c1134747204d9ae5b5af7e7ca",
         intel: "72fa248e1ae9a1100e3496313b2886470846ce18d815a124b959272facad266e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
