cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5845"
  sha256 arm:   "214fa173f54ccadcca5dc4f0aafa82f7cff27be175e89681c62bf5287c6a4cdd",
         intel: "03230696004837c4982c731ba432442005e6e0186dc9ae651c1a80c923b4a303"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
