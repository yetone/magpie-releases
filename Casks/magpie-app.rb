cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7157"
  sha256 arm:   "a560cabf9cb68678fd54797beb964e2387aea8d026285117299346ad696f7897",
         intel: "0a40097bc68052b82bd3180c76fa635eab4d42677c7e53b2564aa8615038b62c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
