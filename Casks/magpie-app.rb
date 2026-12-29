cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8036"
  sha256 arm:   "3c38542fd6f210d1715064865efd42f8d0faa939fd21f2f9d7b621daf952d686",
         intel: "91e7bc4397e9303dac82fd5b3629fc57da475ae58d60c580541e4f3a80b27353"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
