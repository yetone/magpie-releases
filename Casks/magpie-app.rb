cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7575"
  sha256 arm:   "e4925b865e8511cc788acc4d9d9acb593db0911ee965b9714f9bd34eb03bd251",
         intel: "8b085d67fbe3e9c25d514fb7207f222bd84fc6b7fecca178d1101127ff1d950b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
