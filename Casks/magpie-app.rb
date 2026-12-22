cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7046"
  sha256 arm:   "1231667501a5140809f514e3bf3812676bae06cbaea9ab9ecc4b630e65c27ddc",
         intel: "a2b763c9dc217e8c4fe4c18c20c7bbce709e00045222e6a70cbec88b7aca1dac"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
