cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.5806"
  sha256 arm:   "27debcbf863c643df4e4577fe326ba8676ed65ee73b456a0134bba1ea77b6112",
         intel: "cd3c45093c1ff0a42927cd281184ee6388ef5518707078d03b6e56da0d7fa77d"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
