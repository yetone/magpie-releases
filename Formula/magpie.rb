class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6884/magpie-cli-darwin-arm64"
      sha256 "cdcbf90a36073bcc748711aa0355f2cbaf9ddd563bf97e67874094d66be32909"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6884/magpie-cli-darwin-amd64"
      sha256 "4e65b0e4619fdd7cde263786cac13f2e07fa505f348a3050e9ea7e8b06e2d976"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6884/magpie-cli-linux-arm64"
      sha256 "e9b10d069a569d8a4e24eb15788a68cd75635208c74632e5d775672abbcf1fe1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6884/magpie-cli-linux-amd64"
      sha256 "59abb8f268ca5efdb83e9ed878cfa1ad396af72e038fa193c50e1f2099f2983a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
