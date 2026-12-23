class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7199/magpie-cli-darwin-arm64"
      sha256 "9d952a9d731886c2cbb42c833dbb5200f76fe58c928b96573f7bf95b1cd17ad8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7199/magpie-cli-darwin-amd64"
      sha256 "eb0a1b2a6b67f33118dda2f8e928f4d4a0153f41b51fef0e8ce0264e95c468e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7199/magpie-cli-linux-arm64"
      sha256 "8c92ffc9d986e41e33ae8ec0f9db65cb817713bdbd2ef0c29b945cda182e0fe0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7199/magpie-cli-linux-amd64"
      sha256 "d23b8ca64fbdee20120ec5e89b7853fe59c686c662ab54b51d4b583c608bd68c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
