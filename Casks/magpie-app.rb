cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7372"
  sha256 arm:   "145fd7d81de9679e094be5e80c5668a749f812f6f4a404795c43d04d462dc178",
         intel: "8e37f5328e42ed31f6464c9d0d8f56702246552ecf3a54a624da192fff8baf79"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
