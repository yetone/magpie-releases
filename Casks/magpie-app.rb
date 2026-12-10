cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6099"
  sha256 arm:   "15f703bd060373cef18c6fd9daa06ef402dabb2e180d6337e94f4863ded2a7f7",
         intel: "df2ac5e592d2f713449eaedbdf6f1361f8f1ec8e9252befa3442c1ed0675c6dd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
