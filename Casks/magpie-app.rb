cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6215"
  sha256 arm:   "472acc09dfb7b0384ca71a15405281fec6de4adf49901b8d133e40e247a94ca5",
         intel: "330019e5b1061674111dc2e2152ac46e8d1483616a2d058c6f96797e7872e828"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
