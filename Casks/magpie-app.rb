cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6702"
  sha256 arm:   "0e69080db0a3e1dfca1ce78c66d0ca740c5d43f03b4e2216b10d6a7356e00405",
         intel: "6c5eb5cf62a9d7c18c0e8535671daeca81b15006a62285c9376af023cdd29f64"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
