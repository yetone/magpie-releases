cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5826"
  sha256 arm:   "f71e273090660ea2ab359656e033e7e235e37556a3ac9fe8921045df874bb6ba",
         intel: "be4901fe7cb862be99d32ade4b797f25dc28eee24e2f3ee7579f72a7abb8cde8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
