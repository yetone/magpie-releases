cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5350"
  sha256 arm:   "a95559f1f5fd96d0297df1e66c67155739f344424e47bc86854f7ce1d8cdd59e",
         intel: "51dc8d3228d32ff6c88cb4351d1ddeb18aa49e8599d38b91e2b213a30565902d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
