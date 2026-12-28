cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7923"
  sha256 arm:   "1f0df6f1c0d8a859af02ee7cc73fd94935ae398a727a855158eac35304a88764",
         intel: "55b5a8ed3261e7dd655ffc204035ccf01766556c5c04fec56f905236b4763205"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
