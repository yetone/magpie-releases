cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5077"
  sha256 arm:   "ccd4900a1be0d70620c1bd9502591e26a3e0744169b83c07e75ca8a42910b99b",
         intel: "c1a83f37bd4789b277ef06c1ca12a2fad404840377232b8ce3816f21d765b400"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
