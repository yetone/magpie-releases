cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6125"
  sha256 arm:   "adf131399f9bb0dc8d1f6e6a6369ed49d69ee2d42dadf3b217f62866c0d052b0",
         intel: "407969112c9a373978f5435ba393b4719ff434dd9599c5ac131641872f65671b"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
