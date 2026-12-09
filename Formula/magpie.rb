class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6052/magpie-cli-darwin-arm64"
      sha256 "18589b3ccbeb82c7c2bd398d0b2f0a286b3dc7f34af760e479518d812bf07bf5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6052/magpie-cli-darwin-amd64"
      sha256 "a3669ee84d2b615fa6071182ef3d745ee4bbab78bd53b0772daf8a35cbb39260"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6052/magpie-cli-linux-arm64"
      sha256 "e10799d865b7bfd32ce496b66b15046a4324a30c30e477e4d817000fc35d644b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6052/magpie-cli-linux-amd64"
      sha256 "b17b59b5a3d3cfb8970a3994064fd0f9068c57fea19e857cc880e86901fcae61"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
