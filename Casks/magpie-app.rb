cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7039"
  sha256 arm:   "fcc329ae90b1d8c364c93574828456580f33328970fcd7ae26a40f08bcf16f30",
         intel: "db362936d2e017957d00e7723d3490ddd8926f2684d59040b715da3f53862755"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
