class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6269/magpie-cli-darwin-arm64"
      sha256 "c1846e99fc0460aec822661a215941ee1a0b229b8049a345c42787c2245deb44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6269/magpie-cli-darwin-amd64"
      sha256 "ec35b8dccb8cbf05553f9abd06acbe9c7dfc08dd3a3bcc840b04d213341d2d43"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6269/magpie-cli-linux-arm64"
      sha256 "519cbfba46598f3d305c51a650554d22d2bed4e649f34e1cc801fb3889920bee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6269/magpie-cli-linux-amd64"
      sha256 "05b6b4684df9ce914970cec686adac4c4a0527281aecc56cd93985e38e00ffce"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
