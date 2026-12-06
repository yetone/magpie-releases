class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5855/magpie-cli-darwin-arm64"
      sha256 "e563c63b4038316a96ce66e38bbc075e36a20dfb2efa924dbb04e5ae76f36bde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5855/magpie-cli-darwin-amd64"
      sha256 "7574ab74eb96b887c162f43420a94da784d880eabbb4a403da95ccd87a7f86ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5855/magpie-cli-linux-arm64"
      sha256 "c60d989dea6d3a1f748a59b0d67d0cdaf97b5fa87a1f722c3b32ca82aa103001"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5855/magpie-cli-linux-amd64"
      sha256 "28c96799f701e633b4498b359877d131bbfa5dedcb9f93041dc374b350bcf6d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
