cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5761"
  sha256 arm:   "dcf0723eff9f9b2a4d085728c1a28115abaa31a0446825ba684d58b12557c0eb",
         intel: "ba4c80ad81c4fbdc8515b160d6a801bcf8c47c565d9a9400546dbe63897e0387"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
