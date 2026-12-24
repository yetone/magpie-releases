cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7450"
  sha256 arm:   "9cc7c8e2475ad5b8f2ca4e9b9125382dccfa3e1f2950e40589667edb3e7c5361",
         intel: "532dde2972cc53f62d16dfd22d24b2f916d355aa3224fa00dfa4beff5bc223f3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
