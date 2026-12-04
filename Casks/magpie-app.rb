cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5565"
  sha256 arm:   "015b91f32e5443d22c94a13f738a94e397d0a4e87ba71b747eeab61e2878635a",
         intel: "fdabcd5635281e9dd9a0997722425882bd29e141f805e4149bd95aa207796b6b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
