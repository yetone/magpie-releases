cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6222"
  sha256 arm:   "0dcee9f26c4921321b7be1ae82543028648af40c31e9e1b27e4f683135ae8664",
         intel: "93f29d29138cb295b68f896f349946ee951e80538d7234109e5aa18dc29cfc99"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
