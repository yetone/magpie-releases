cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6113"
  sha256 arm:   "4c78b4ba94df8952406392c45f36a778e2cb34cc3323e6126f0b178466b9ed5f",
         intel: "6dd764fc62e09223184f47659822aeb6c743f76d76aff5a9bbc92564d20e2499"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
