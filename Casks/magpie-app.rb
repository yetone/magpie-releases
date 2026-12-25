cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7571"
  sha256 arm:   "090b7759fdd5a9a5e74e17914bc9a4578717cab788a2364202b30015f028f30a",
         intel: "c101556747a133432659286f1b11c2c2685ceb6b6e6076852329cade1d389bab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
