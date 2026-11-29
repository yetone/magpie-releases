cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5107"
  sha256 arm:   "e1e7b3a8e199995e30a227f6a00440f685f7e92e19a38630d46a19432fba0bbb",
         intel: "0124d38f71a562d965345387938f51fc44c58bcd6c797c5fd041279bcab04ba9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
