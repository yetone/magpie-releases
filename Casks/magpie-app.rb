cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5387"
  sha256 arm:   "8b39926bde3426545c515ee3eb437dc47a6064902145fb97577c70a4629ddbcf",
         intel: "46fc6c95b12ac4e5ae12ba816be8729bbbbb1ff67f6f04838ea20bb68037295c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
