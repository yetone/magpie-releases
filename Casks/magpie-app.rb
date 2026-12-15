cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6560"
  sha256 arm:   "b4b3f6323f95e586de494eb1f9738d405f99c462271b04203447442c2b0bb580",
         intel: "8f0e0929dca8215488319b36f9a6f9b2ae69f596d31f1afb978e9c479565f9a9"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
