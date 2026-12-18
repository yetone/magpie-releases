cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6697"
  sha256 arm:   "5c802d10d523a5feb0754bc6c1661a06763f022a4bf4fbdf8b58c8952d392086",
         intel: "8fcf57d1c4f864b798ffffa793533edc5099b36fb9211900f794939dd6685ced"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
