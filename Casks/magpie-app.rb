cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6802"
  sha256 arm:   "61d3f1189bb60e9d13d95f1b97e167d42883131584061a261b696abbd3e9f473",
         intel: "a8028ea4949e07b312d45ecd085bd899995e4f98c9e358713e20cd20370bbd09"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
