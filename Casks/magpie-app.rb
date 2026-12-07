cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5910"
  sha256 arm:   "8951b2c5dcbaf4f867613788fb8e5f6981b7ef6ac8051f267df1f817ff253cc8",
         intel: "db6535ed3dbc8086eead66f9b74f3f0d9a4793b6ebf106d37ca4a3c28dd92b28"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
