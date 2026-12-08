cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5951"
  sha256 arm:   "f5e872da2cc087ac20c0d3838b25f6d99e4af1d884df23ca69f3dead85d0b44d",
         intel: "27621bb344bdf0e5a5ba56249714075a90fecd2eb9d4baa68a0678c1fded5efe"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
