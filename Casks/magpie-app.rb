cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7501"
  sha256 arm:   "6e4ff878cd3425d3f3b034c5b0d1e018612c336e960fd0fc51945eea44bbc92e",
         intel: "bd35df98361441822223161ab8cd35f1d2ce0c29e66fc2373b53299e78d8b942"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
