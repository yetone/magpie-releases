cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5809"
  sha256 arm:   "ed850a69c278ce2199d96a084d5456ee82b787fc09dd736561c8919fcc620aaa",
         intel: "6e2b8a51ffc04b9e3e25b358490dd0686ad36f6446f2d12898552f0d045f96ab"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
