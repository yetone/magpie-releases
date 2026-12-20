cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6967"
  sha256 arm:   "a8473ea4bda857e19e3ac6a783ab8d0f14ed677d6a53569be314ce50462f9dfd",
         intel: "30b244455aa7441afb7f210ad3e6adee1ce8e4ceeac550ad5e8061fecfc4a1cf"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
