class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7566/magpie-cli-darwin-arm64"
      sha256 "fc036ea859351f02492c82de2e20ea4572018fca45c21d9e86484dfd53bb2088"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7566/magpie-cli-darwin-amd64"
      sha256 "f4801e89fa959a00204b4054809260b16b83f549f1eb7d8a00af449c345f63f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7566/magpie-cli-linux-arm64"
      sha256 "ffe8a85bc80edfbe122d92a07e394ff932e338c15d2ffe0458b8ee57506a4446"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7566/magpie-cli-linux-amd64"
      sha256 "cc15718c449d687e9707cc0efddf556f850794eed9e94aeabc42bedf2ff75ffc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
