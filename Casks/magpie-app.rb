cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6748"
  sha256 arm:   "c7e7bf26f6db47324976d00448d8307f241bbba2fb5d42a43ad660bfcf4edeff",
         intel: "17e5ef3fcb2a7e27bf84830913f1b4e609167998a19816a57a7ec88f967ed4e5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
