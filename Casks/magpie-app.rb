cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5193"
  sha256 arm:   "04a22ca89c18517bd4513905e713c7ac291ba1914936d977eaf767cd19d86764",
         intel: "8864816531850db074ade6d977dcdbc2e49ccffc56a98dcc2bf4f820ba51f486"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
