class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6592/magpie-cli-darwin-arm64"
      sha256 "7a9d70c1d5a1fa43da8eb7394e0c9fbaf13f5c9dd6ddf03a270269417208d071"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6592/magpie-cli-darwin-amd64"
      sha256 "45525bd1f51f660f0c10ac5014ceb48f8ba78d17be2a97cb079cda361758cc85"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6592/magpie-cli-linux-arm64"
      sha256 "76e2f1ab0f951b607f9a67170fd5680fb2592c4f712b95a3d329789c7851a5e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6592/magpie-cli-linux-amd64"
      sha256 "1e8b94a25ec3071518b8ab5a658f2bea258d5a599620307db89f20238a99863f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
