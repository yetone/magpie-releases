class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5261/magpie-cli-darwin-arm64"
      sha256 "e98cb58cf2bd0eb8cbe57314bc3d0d72964c11a73a69ba837d8154930408018e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5261/magpie-cli-darwin-amd64"
      sha256 "511836065abaa7d958e42b4d0b330db474c3332592c37643534fe604748fe563"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5261/magpie-cli-linux-arm64"
      sha256 "046075de60531d5e5071e63d14fb0c9148b8e9dcf0960c7c4afc50dd6bcc6c3d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5261/magpie-cli-linux-amd64"
      sha256 "ded07ae41895218369c51580600c1c5144211c92f04454d2da179932e78f77c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
