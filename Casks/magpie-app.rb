cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5374"
  sha256 arm:   "f057a1d275e67bf0c1748275771a11aa347b5b454b81f0ed88b8e62a5548a79b",
         intel: "54c8647871d552231ab1a50f59c7294c30e882dcb5612c04a2f3d8a065ae77d5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
