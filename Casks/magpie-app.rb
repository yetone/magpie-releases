cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7063"
  sha256 arm:   "5eaf1b5e2a3c17ebf244264eefa9a862a23c6a72b289f9d09e079ab5a4c7fc65",
         intel: "7b47286e1cb4d2207805c9bc64f321826897bf6242e0384e92712f295c6d7a67"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
