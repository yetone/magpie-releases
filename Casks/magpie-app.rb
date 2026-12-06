cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5796"
  sha256 arm:   "77a1006e43fa4e2572d1726f241138e672b234e3c95204a30a7c412076ea4553",
         intel: "19e7eed3c9215b9c653213f8d5cd1180de2a353d3cb35e0b80d775cb6c5cf26c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
