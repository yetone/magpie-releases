cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7480"
  sha256 arm:   "45627674d1094f424efd944c87d51e67f486563aa33184b110ea7ac0cae80381",
         intel: "a4b848adc49199436453c1ddea17fd6c5cc601f2b2eca6214cc6a2fac0ac448c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
