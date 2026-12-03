cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5477"
  sha256 arm:   "53decf88d558a045a8aff3cd8de345ff962cc306b21f76bf10ea2d4205ab61da",
         intel: "f903e3009b3696591aa98dfd68bf2b33a23b87b3c29a065888a063256d1cc012"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
