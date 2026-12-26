cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7795"
  sha256 arm:   "c06ac7d08017394b11aead4fa2688d5f26ef84a0f47b686b9a3cc01b68de667c",
         intel: "6eb869da6b9015fbbad8525ea0944c03f755298b71e392bfd5a399c29b8ee0af"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
