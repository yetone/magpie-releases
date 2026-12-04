cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5647"
  sha256 arm:   "e81abb8152def8401cdfdc508b1b08bbad5191ac9bbc7a65ec696815f70f3b9c",
         intel: "39f02a6604f738afe09529fc64f11bb343cbe3719a0e82345834049e3ecb0ad8"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
