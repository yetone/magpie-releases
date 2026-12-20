class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6947/magpie-cli-darwin-arm64"
      sha256 "e17460d61ddd26c9b03c52840a63f4fd7479993476f3da50ee6ea8a4d4236096"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6947/magpie-cli-darwin-amd64"
      sha256 "b2770857f9b4adbdf3c5fe26a36e183e98e387a823d16efab4bb17a18c965918"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6947/magpie-cli-linux-arm64"
      sha256 "968bd76258eaf7a24daaf58b75be11364c2d39b9ad2801e1d7dbcab566d60f30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6947/magpie-cli-linux-amd64"
      sha256 "b28a9a9124aa12047170c7007e56b3d93bf96a6b9b85ef8e428d8fee0f884c48"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
