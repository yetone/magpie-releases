cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5898"
  sha256 arm:   "ee40c00f8210dbaaded0186ef3b520d6b195513608973220e9e9b757f4f6e4a7",
         intel: "c22291c803172c9f46a0cfdda7b4aac979bfe6b799769e40522acd2a189943e4"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
