cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7692"
  sha256 arm:   "6178938c54dde88b30aa9072a3fbfb85178ea64119e01472421e0a79c2c79d2e",
         intel: "b93d6265626fe3db71a1ba29a984704400bab083efb73993d0fc7284cc72fef5"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
