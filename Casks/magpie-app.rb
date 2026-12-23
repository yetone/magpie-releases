cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7214"
  sha256 arm:   "e27dfa05882c64b738cfb34f1e18d244bdb0764fecc260bed34a222d6bee183d",
         intel: "d33c5aaad3cbaa1cf0c6f81c91dec79a1675b15dbdd5fff32a38c4385c477c0f"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
