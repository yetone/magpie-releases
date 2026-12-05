cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5718"
  sha256 arm:   "4a22e78342be790cb1d535a4d13e784afab5e700d84fc86d94826f9c4818cd2f",
         intel: "d3701e9b24e24ddfd233f792249e484ad047e4f30d358e437074f036419bcc2f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
