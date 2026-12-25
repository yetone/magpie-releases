cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7563"
  sha256 arm:   "53e1761126e8a410c3933fa82f8de59b8fbe047fad6a42bd51643d0da201a11d",
         intel: "900d0d4bca77cb0ecb4f0a2f2467938261f7e9d9faaedab2eda084fab99b6cf3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
