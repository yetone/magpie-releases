cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5361"
  sha256 arm:   "9a9a868ed324b34e1a19962d00536dab92f1dac15d3e97c4d3fd4f777146df04",
         intel: "3909f23730f9bec509a89c21ca37f8b737ceb8512b8e8e3e993a1293fedae511"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
