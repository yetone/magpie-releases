class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7147/magpie-cli-darwin-arm64"
      sha256 "f813934b446f7074c34bf03c306add7a0926abe29735e66a23b62c0676fe8fd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7147/magpie-cli-darwin-amd64"
      sha256 "fd952766831540cfb262ca1a52d74acdd6f28b51bc9a1df768d2af0cc21896c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7147/magpie-cli-linux-arm64"
      sha256 "b4d4bf13900d625e03d1111cb38e6630fa83692e847c25cda7a70e5d989be32f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7147/magpie-cli-linux-amd64"
      sha256 "393c88f78771aa4fed5d7678c1804404da117330cb29c763dcdf08f7c4dfdb0c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
