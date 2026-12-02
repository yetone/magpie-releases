cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5347"
  sha256 arm:   "5791233e2e98e80fd2b9fd343499490129cec319a82563aff3276e81293f38ad",
         intel: "b576863a5b1d3439f29999da3376d956c6a3929f3c2c3f44d2892da9b92a5260"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
