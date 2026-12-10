cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6080"
  sha256 arm:   "f430b5af2fbd156675af06f82d70fa8673b7e9f6c9d1500eb51d3a349a111478",
         intel: "c12e10e345b885d1bd54bf5a3647776e8993831b68734e5f5f68112d30919bf0"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
