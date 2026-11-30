cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5216"
  sha256 arm:   "964e09c0689a2be90f9558832518fc96094138333518f319b423e92b8532e6bf",
         intel: "5a41cf15b0fcfdfcd273faec28f38d39a6154714621a9064c2ad0b3c30b5c6a8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
