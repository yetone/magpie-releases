cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6267"
  sha256 arm:   "6a052ade7af6e90cd91a149964791791f8ed35835be6dfe63348b350cc721257",
         intel: "dd699382246e5a19328f06a82e2a43db150886ea3dc66a4721a74f8d45b0dd76"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
