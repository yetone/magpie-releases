cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5245"
  sha256 arm:   "27ba75f72cabc79263ef2c59e0eafa191f1648b78e595f01ebdc6d81539c22f9",
         intel: "0503d18e5be250a4ade7e8ecb245e48d3519e90442cb1a47cd1d6f1ea7fc0095"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
