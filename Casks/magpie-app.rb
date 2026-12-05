cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5757"
  sha256 arm:   "16ce1bad4d13238eb4a062bd5711706dd964c1dc644efe0547327100c1d2eed8",
         intel: "8459742a2f704ae0178ef14a77674a04cca9c0ebfd2d0abc3c2537fe6833826b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
