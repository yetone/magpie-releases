cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6717"
  sha256 arm:   "fde01de0220c2ba19fe44c4c7cc93b33e4b3f02a00afd4147ddb21afdf6bc07f",
         intel: "2956a7fa9d62af8f57ed27cfc8e7efec0eeb24400937e57a1d1d46803ed14853"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
