cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5636"
  sha256 arm:   "9e0140c11525c72846727a3efb6129742d3eafe0d8b959e692161a2515e490cf",
         intel: "cf736747afc5a75ecdf92bd8fb260b7bea73424583748b63bd67f5a428e66159"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
