cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6183"
  sha256 arm:   "eff418995c07416a2757e770020c156223d778d9655fa5b1c210f9e4d432b6b7",
         intel: "56416101bd42badb5810eed1ac9f4d03047dccfb15c9cce431e3bb88f7261435"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
