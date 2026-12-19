cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6830"
  sha256 arm:   "e5821d223f06dfbd4a18a6735088e1079885d5386c17c8691e45a48a63f931a2",
         intel: "24c45b1383cc85db418abf18e4c415e232dfed3cb0772c3c36f718c342830bbd"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
