cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6574"
  sha256 arm:   "06bd84f3f0379fc3f7af1518f8702ebfbeca3df9b7611cd0789a2e324222d677",
         intel: "5c3665534c5295dab9b5ae4d28a688f2b555266a66e0708b032224a1b9947076"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
