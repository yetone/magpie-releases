cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7894"
  sha256 arm:   "dda09cff396a8cd8e5e4ab31fae10db38e69084c6a5d3304f963b8824dce481c",
         intel: "99e682519d4e818032ebfbcafbabdc75dbb29fbffdfab6ea5f10408858e2bd2a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
