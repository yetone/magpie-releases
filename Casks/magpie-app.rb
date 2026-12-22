cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7116"
  sha256 arm:   "2ef8d723f61bbe3551fbc6a188b7b22712b595911d736c213b0fd49bb31c8305",
         intel: "0cf916e2e91357d6ae09dff4632c0c08fc7b7f2d10379c01f43b8453386562a7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
