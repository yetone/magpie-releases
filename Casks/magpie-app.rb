cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5868"
  sha256 arm:   "197431c2cf9375e0bd5146268addb098545946e0b0948af788c77176b4d4dd6b",
         intel: "e50d9f60eb2acaf4e265295c1676c8a7abda680dbc5496227ac5522362217218"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
