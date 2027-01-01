class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8189/magpie-cli-darwin-arm64"
      sha256 "df579fae0f2f97e1bcbd9a04d9d6209d66f9b85196767b5ece7b8e844bae139b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8189/magpie-cli-darwin-amd64"
      sha256 "04cea3227bfe6ec0f3edd9e003661db7a2d592e1968aa605cd4abed8ce66ca96"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8189/magpie-cli-linux-arm64"
      sha256 "dc8f073196761f9cff3a75fd14da42d1501a324828957d84c5a1b8a01242d422"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8189/magpie-cli-linux-amd64"
      sha256 "aa1ce61264565e4bb2a837587b44fc199a8e724b0af07f20dc86622a5204465b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
