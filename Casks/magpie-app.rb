cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5389"
  sha256 arm:   "16a8f48dc19113f7e324ed3e42e3041dc9011d24dcff8c1194d314d212ab6086",
         intel: "f9ba2b9b196b0f9bb630c57ed61653082332a173d43a028bbc8ce232f18a705c"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
