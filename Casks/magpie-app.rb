cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7350"
  sha256 arm:   "ac34c3b4bd97f20b77b28e17dee95287099c6521f24c43c2e22827cc5e550624",
         intel: "fbd88d73c7b2cb9f7bdc5c9e16998c6f1779875a4d378a32057480dbd17a1808"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
