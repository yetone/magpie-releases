cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7119"
  sha256 arm:   "d7b6684af876f36c166100fad3d1e67522af9d0dc2b4a78d069958934f23b3f9",
         intel: "77b2ee4a535b5088130eecc6728e477c33d11cd6840ba42a31e51872c01c1b7d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
