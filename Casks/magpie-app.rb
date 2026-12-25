cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7690"
  sha256 arm:   "2f2ebb6c858a63a62436cd38e30cee633860592115aa4c2be5ea96bd3d7fef19",
         intel: "8463e5afd59a1407156137bc29c43c9f4aedc19aabbf04fa3bb05a4404f937fc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
