class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7513/magpie-cli-darwin-arm64"
      sha256 "c4235c433ca8a5fd94a48a69adf5a3c4eee66178203aa32c11f339684f691ba2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7513/magpie-cli-darwin-amd64"
      sha256 "025210314d6d9306435a84a1ca60ee578554bdd10a8efeadc66c6cb965451fd7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7513/magpie-cli-linux-arm64"
      sha256 "f8d9232554f6599c6b5edd91797a186fb61de420ac624eaf68cc2884347b1134"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7513/magpie-cli-linux-amd64"
      sha256 "4e19c3e794190d3b4cbd956cfa58b559553764bf9e36f5e6fbfc057417892ce6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
