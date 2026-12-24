cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7396"
  sha256 arm:   "dd78632031476263c796a18783f7e05732618a7d39e00bc8e7dca0e6593a383c",
         intel: "72e01a4ff258207393efc73accf1dfb96945cdb6d2ff83bd414885517a3c1f42"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
