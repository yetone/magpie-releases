cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6773"
  sha256 arm:   "1298d00651241c0418a9188daef02d9d6338fcf92eea7f61b5bb36d7a2005106",
         intel: "a6d9726765efb1b304f10bdb74ca6b3eb82d00140d398bf85469c0b181539a1b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
