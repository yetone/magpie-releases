cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5954"
  sha256 arm:   "80b8e623c8148cc32f136a12337c4260d7ba210ddaa551ad1798bd0f109e9925",
         intel: "80fccb9293d17e2ca379d981b73683d67451631e23520aede1289b52e367ca81"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
