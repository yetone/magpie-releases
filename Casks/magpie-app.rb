cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5769"
  sha256 arm:   "89d9c8b84683c117ee6d6f3c04084cecdb9883db00697697cc9a0ef7363e381b",
         intel: "7240ad1ca317c9f356212244d0d0088d1c396d517f2b9342fb58fd4ce7842048"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
