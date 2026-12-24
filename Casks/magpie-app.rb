cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7331"
  sha256 arm:   "a09e64e82ca5d3fadad75a94ceb8252e6b1bb4dff4005f0ebd5c8736b0eb893b",
         intel: "de9a04a31f9833ab063dcde220c46402b941410299eab6f91a76949d987e6c9f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
