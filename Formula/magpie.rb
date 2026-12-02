class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5339/magpie-cli-darwin-arm64"
      sha256 "38dbf56de08f7067d9450751c4cc3e9ba3608245b519bb450aa6746cc752efff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5339/magpie-cli-darwin-amd64"
      sha256 "2082a5a73f83593729a19c7af5d16d2d17b0313e9f8b059dced6cdd697149eeb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5339/magpie-cli-linux-arm64"
      sha256 "431fd39c8ae5af428c6b99cf826b767cad64d20893ce3c01d3ff3dd067800d0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5339/magpie-cli-linux-amd64"
      sha256 "c45db090a8dc7a7a24ccfca98d981daabad7bd057f4ad4517dec329c8e860aa0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
