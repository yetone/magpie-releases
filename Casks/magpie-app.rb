cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7414"
  sha256 arm:   "7ab8c1d828fe1e227b359ec546abaf84ae227994474d995f5c570efded0664f7",
         intel: "d24a8dbfa348474c377e2a33effb4ee8c76be6249162c72b9e538f1ac8664083"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
