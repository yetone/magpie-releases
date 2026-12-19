cask "magpie-app" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.6813"
  sha256 arm:   "a304fece8efa432f4219ede40f005ca98bb6d120500e59897536e4948c48b9f4",
         intel: "19b293f6ac75292ef593a2894cb39eb116f9d8d7108701aac804209dd597c102"

  url "https://github.com/yetone/magpie-releases/releases/download/v#{version}/magpie-darwin-#{arch}.zip"
  name "magpie"
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"

  auto_updates true
  depends_on :macos

  app "magpie.app"
end
