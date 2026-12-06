cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5844"
  sha256 arm:   "2398f3eebac8cd8f354f4f5181c8d910c477736862cb42e9bc575b27390e1f7d",
         intel: "7fa6e94702245715fa2dc78958a48b8d2f849c510eb55334f6e244710d020493"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
