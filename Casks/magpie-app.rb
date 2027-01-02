cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8281"
  sha256 arm:   "48101201aec91afb2e222fe693169d19d6a7175d2fe938387d1ea640cb562de0",
         intel: "67b5b08766f6c1667e75181d8da41c44870a758cf664132b05571757fb211f19"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
