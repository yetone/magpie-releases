cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6417"
  sha256 arm:   "5f34da2ced573717b6322c35ab4bcee4b10b2b794235c4c8e16ef5069523778f",
         intel: "269926fb3bbf513f3af2b86288a17f09d3b0faf49c9aec457cd3eecf09728169"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
