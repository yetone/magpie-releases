cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7683"
  sha256 arm:   "bc2559102cb9d50088420253b4a9a9682dfef56952f1c07bc56f3220bc9ebcc2",
         intel: "e7b8b25b40a499b2192ad647fc0dd7acd01525afd1d4b347cb675126df2933fc"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
