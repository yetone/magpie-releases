class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7594/magpie-cli-darwin-arm64"
      sha256 "16c8387cf6249bb273cb03d415118a707ccd803c29089866c80b1463be12d029"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7594/magpie-cli-darwin-amd64"
      sha256 "f322bcc6ebdace8328beddf7c4c61294d9f2f21090bc7999979896963595c0c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7594/magpie-cli-linux-arm64"
      sha256 "0d9212011b2207f64ad16ca12cdac3b738c59ba19872852217215122b428036a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7594/magpie-cli-linux-amd64"
      sha256 "6d44af9fe271433a3ecaed3c3ad00c936254175d814c04d0ad0bbdb9ccd55ce9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
