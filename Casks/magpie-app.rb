cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7082"
  sha256 arm:   "3c135f012a72ce16831766e4591a8bfed8d535758a617c64644fae8299bda811",
         intel: "9a8c578fa8428c512e5fffd260ff372d99c4417991aba7d4930e5f104a982ca7"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
