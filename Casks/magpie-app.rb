cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7313"
  sha256 arm:   "4af1dd1f68aac7eb527be2304fcbf03451a4d8005a2a181ca81ee6ff5f450e3a",
         intel: "2ab731aa3d74325abb4d19fd40aab6bcd4acc5295c21d9cc464dcb641ee32691"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
