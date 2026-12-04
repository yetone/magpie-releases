cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5630"
  sha256 arm:   "87b870befbea66582dc6f8996b2c11c04f440489d48f43cae8fa5eff98173fe2",
         intel: "01a12fdeccd3bb0f06c234f448a166e73a80935c25220984deccf012ff8b2de9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
