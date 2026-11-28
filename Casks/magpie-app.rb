cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5059"
  sha256 arm:   "c63bc29ed54286cc955df3987f28b0b75baec0c39113c9a8f6cba0c5160d29a1",
         intel: "3335222a16ec72c0aa5e163623d2233832db3247f7ad799d1a4901f7eb98fd72"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
