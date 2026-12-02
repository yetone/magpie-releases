cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5411"
  sha256 arm:   "bcaeeb651892e3f77b5eeafa5349b132bb7a80f0b8d356df78963b65e73324f2",
         intel: "298bd465d80feaa75ada6c09f6a5e20bcc56c6e865fc3c3c11550f39080585ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
