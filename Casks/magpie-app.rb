cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5692"
  sha256 arm:   "5329f7d0dafce1bfd332134b72dd163713ee35608fa9c8acad9c2b4f684f9c0f",
         intel: "203dcc13720e416bca9e659e411f5749b282663dbc4c0d203db0286428bf80b2"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
