cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5841"
  sha256 arm:   "c104e95a5a0849f0fb306b320f30312e0c2b374b7b3ff06e5107d40d248fae4a",
         intel: "3a144707f8e99e51ecc2da8186b1aa1eb34e50ff32df6ac81d3b0a800d410362"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
