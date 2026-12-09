cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5986"
  sha256 arm:   "bdeb7d448870556d28eb335b6172801b28311f4857b17030ab3e99df8d8829c5",
         intel: "5fc6661f9012cf0777370195cc17090525381bd6e6012e524628d901338d5c28"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
