cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7376"
  sha256 arm:   "21eea806ee055e23713d86de3396dd89784c0b7fd6f8f378685f308f28c2e94a",
         intel: "6d746e0b6d5e918d2e2decdc8f1f6104dac1eb82eaccb9c391146824894d2b9e"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
