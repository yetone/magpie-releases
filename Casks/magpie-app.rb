cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5873"
  sha256 arm:   "8d8f09b1394f5e64c98c7602329feaa430fd3c3f4f3aaf54e8cefcfb489a37e1",
         intel: "fc1e040a2378f9708c6180057f7b7be65701fad255b33b653178644afe31a78e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
