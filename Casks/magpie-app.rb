cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5991"
  sha256 arm:   "f3647e764927ad6a5228dbe90c597a6275228866342fd8594552fef171276f4d",
         intel: "d2a90fd571c570ff1ef4fbd6b2f054e161dc3dc17a836c0096c19aee6e078b63"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
