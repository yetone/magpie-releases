cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6254"
  sha256 arm:   "79758086b27193b73d8af3550511f68039058fd99358deb61561293eb65c8b1b",
         intel: "17cd1dcf09d4b589032fff9d4a053dca934974885f0bd146d74ead983fced4fa"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
