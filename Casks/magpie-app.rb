cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7365"
  sha256 arm:   "fc0ae08d21aaf4be7bf28b4fd0173084091df45049a64409b2cd3a4afcc8873d",
         intel: "82445416eaa73f69658fbd6abff4bec049913627b40fc6ce19c4a402c9a50078"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
