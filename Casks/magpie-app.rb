cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7411"
  sha256 arm:   "f01f8ef8cfc18690563ae5b77e1fa8f2f418b14398ce01e48a435b335fae2f3b",
         intel: "ee176256c2f61a788215907209c2db0ab0ad0223c3ddc4ae79462e9cffba468c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
