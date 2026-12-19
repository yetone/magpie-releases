cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6834"
  sha256 arm:   "78e391ee31a3aeb8077f78cb4c3a711fd6c974ec5dd9bcd88bbef3058ee63c34",
         intel: "154e8c611839abeea2e90827e2327499bb54c2080ec306a911b245309b3b40a3"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
