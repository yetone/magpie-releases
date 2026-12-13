cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6413"
  sha256 arm:   "e24e1f45e0a08194567f8b66ed3d46170adc04bf66911d54b0a5a0f336d6bb9b",
         intel: "7d836442715abdc7a819f0c6f5d85a36a829025337919c7088d830d03394cb32"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
