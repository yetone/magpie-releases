cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6161"
  sha256 arm:   "863376b08d6f91727fd20dcd2b184e3da580b2c2dd96964d124b64ece1ecffef",
         intel: "59a7d065078effa1a8ef534dddd0da8ba5a7a61fe48d33f070191883035070a0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
