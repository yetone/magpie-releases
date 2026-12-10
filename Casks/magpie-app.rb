cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6067"
  sha256 arm:   "15dd670ba46593f792a684b093e12da73fb15b617ef180127fc90b6967dc055b",
         intel: "21350f59aaa697bd52712939531e05458e6374c77b1a5187218221b48dca0c79"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
