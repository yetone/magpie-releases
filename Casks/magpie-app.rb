cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7452"
  sha256 arm:   "59e4115da66447e460a3860fccb897c7bc5d5067f2ab5b8fb3bb1ade55064c61",
         intel: "44b22d139cfbaa061d7237c75c7ffbb6d731bb37cfcf8e7d3108c863486bd312"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
