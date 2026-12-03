cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5472"
  sha256 arm:   "6384eeea491f289da42baaf9c32ca5fc1f708adbcc7484f4a51b2f65384c419e",
         intel: "a2346cf2319efec4c1c69b2b34d2dda39be8b4ecb8d22c27e9ad0dce13c17f5a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
