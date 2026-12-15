cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6584"
  sha256 arm:   "595f761d85e20a145b74a19888b4929ae2df56211e04d699585929bcb4348a21",
         intel: "2d8a942445865eadb7f93ec872ba8df8245ea6b3572313c68df0e996abc740af"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
