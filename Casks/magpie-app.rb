cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7801"
  sha256 arm:   "f43abf48ebe2eac0a2368e8b364f3043a289e631646f9e22e35bee1e3b49ebfb",
         intel: "153f97cf83cf326831f0a53137d63545ff1166d3ff3bc0e94d1530fcd9831d10"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
