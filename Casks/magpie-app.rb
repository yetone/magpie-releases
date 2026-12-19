cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6847"
  sha256 arm:   "f4d82c548b7380d0edc35e9bbeeed6d534a8bcd590bdba1618098c5278c2a219",
         intel: "a1670c8ae708bd46815c7043a48e4eac97aef8621503091fa6db7998ac31854c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
