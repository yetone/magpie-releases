cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6366"
  sha256 arm:   "1c64939a4c1e6131766bf7f2d7aae4045b53fbef94a17854f875ce7114eaf5fb",
         intel: "8cae393e85e0f5ec096059f8429c85459545d584ebfa6658d60edc3d41eb51e6"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
