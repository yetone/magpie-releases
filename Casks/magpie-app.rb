cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8223"
  sha256 arm:   "222cb943ca705e75cd65d384c6b91f511e2173fe17d6bb3404d9552cf8d34693",
         intel: "78c78074ed6e4d40784a92ee5adea31beeecba560cdf086f1e2841758ca98f52"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
