class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8273/magpie-cli-darwin-arm64"
      sha256 "a1f1d13f588164afe37a0d0d2781b0adcf15a05cf9f96098bc12a61c833818c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8273/magpie-cli-darwin-amd64"
      sha256 "4db1fa4d0cde6168152275cd03b08025661b04d0846334c35e3ccf766d122277"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8273/magpie-cli-linux-arm64"
      sha256 "eebff93c5e42e8907faa6ebf505fd61a0fd5e3e857d4eda725118ebb66407275"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8273/magpie-cli-linux-amd64"
      sha256 "e6d3be284fcd6e3983f0dccce28fb255a13ad0c859b96b45f9903107fb6f7630"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
