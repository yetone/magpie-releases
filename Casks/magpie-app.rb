cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5171"
  sha256 arm:   "be20044fa8e823eff44556c638f2135000deb070bc2f004bc3fa2ae7a601f260",
         intel: "9f324c36229cdb92b468dee0f3c954e45c4097229968f92e7cc4cedadf7ebe03"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
