cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6887"
  sha256 arm:   "ea0cf7a350b3121288a3bc6034e6b55c542c08c54dc6978271079c3606c01445",
         intel: "774ae42d55862af68a0ec244e0cbecc851b2220966466388e06d0b0c78971e7d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
