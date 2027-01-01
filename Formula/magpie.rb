class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8222/magpie-cli-darwin-arm64"
      sha256 "ebfece855cc5dabbc3d03c0811ebbd205b5f9dc4160bb9fc7256167851ffefae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8222/magpie-cli-darwin-amd64"
      sha256 "0ede7f3a2ebe8d055c757c31a20c5905ff6edf49c11798bea71487ca0945778a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8222/magpie-cli-linux-arm64"
      sha256 "f1f152cc7c9ee815c489c62a80f4f08721be91ba701c25e56501df4b82286d7d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8222/magpie-cli-linux-amd64"
      sha256 "7fb56a9f6790d8e3a7b0c121bbb510e19896f557b35eeb30c7c79650fd8ef16b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
