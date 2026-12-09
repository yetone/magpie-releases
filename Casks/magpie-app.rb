cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6051"
  sha256 arm:   "01943c2f31712aa8b1e70a949d5d41b4d1d12b192f195a2e571d975d870fe59a",
         intel: "900243c051d36bbf0022f70b310fc9ba2a2d5c3840fa030380ec0e69d95e5f39"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
