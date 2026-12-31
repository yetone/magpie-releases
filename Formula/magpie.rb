class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8156/magpie-cli-darwin-arm64"
      sha256 "48c4e73561aff56527de2a243e1ccc8848e3daec4a41e42c2f940bde7ee4a7dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8156/magpie-cli-darwin-amd64"
      sha256 "8594409071a285b2690ad4baf51bd0140bb08754966d488d1e363db3d0d7c70c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8156/magpie-cli-linux-arm64"
      sha256 "318eb853775472b0b7fb1e8aff694f0ab1186fe1dc35b0a388f0179d0358ffa6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8156/magpie-cli-linux-amd64"
      sha256 "c034ec5896ef02713aebd7e34ee87b205f39b69b072c8f6892c86470d7a09268"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
