class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7197/magpie-cli-darwin-arm64"
      sha256 "5ee5736fbc62cac6fc4a59c11408746d0944eda12c7c2dbf731ddd3ce4fe0573"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7197/magpie-cli-darwin-amd64"
      sha256 "95bf52dcf42e845a54d2ce13bc0d144312993b3da52b93cea70844df1aba1277"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7197/magpie-cli-linux-arm64"
      sha256 "13cefb73a8a7992dcd16f7842523ad389d69144dd6538993ab7436dc044779bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7197/magpie-cli-linux-amd64"
      sha256 "54ff7e88412ea67a40c8a2a040e77345faa6eb789dcf0d1f41ce96ad1ad2769f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
