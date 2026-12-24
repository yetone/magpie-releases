class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7516/magpie-cli-darwin-arm64"
      sha256 "3ff3a101cd2f49b0179f555a69cc19fd60bcaca37910ade44926c20b08022213"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7516/magpie-cli-darwin-amd64"
      sha256 "c2c82e6e76636b0cd82ee595ec9790407b70da4418f347a824003a1f68f36964"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7516/magpie-cli-linux-arm64"
      sha256 "94c799f0170dffc0fd7217caba61ba90e394fc812fd27629deddc41ad37e7519"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7516/magpie-cli-linux-amd64"
      sha256 "084f1c737d630ae01ded168546af94faca041d14769ce858e7708a1d55a56edc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
