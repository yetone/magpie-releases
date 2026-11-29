cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5075"
  sha256 arm:   "8c7d4a9e1e91f17feaacd7423ba2b6546cf2ed848d4184bf83cae85aa4d46da5",
         intel: "7ebaf98bf16a507a5bc050a0f5c7920f4a47733202d2241ca66a9fab9235955a"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
