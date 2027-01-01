class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8200/magpie-cli-darwin-arm64"
      sha256 "754179cfa9669375c9bf59f5758d8b120baf08cc5a832fb870f0db6932774b65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8200/magpie-cli-darwin-amd64"
      sha256 "1a4ba63b5e5f7e5e8246316a2b525332da467f9792a726a104267f90a5e7aeb8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8200/magpie-cli-linux-arm64"
      sha256 "0309ae672d90bead91b7f238d9aeb341805654774ce4bb6f0ae3f64225cf7429"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8200/magpie-cli-linux-amd64"
      sha256 "2686ce7a7736be1c2b5fac587a1debe060b21de17eccfb908a3932a69afa73b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
