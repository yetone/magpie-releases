cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5553"
  sha256 arm:   "8750b44223dc390b2db7a3f985e54224890ab89f40eec1de357ded9ef806be0c",
         intel: "42b4a97689fb70d2d56e693553a4a8a1f60b6af022c4b871efe2f693df1bed35"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
