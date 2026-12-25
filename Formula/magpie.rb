class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7561/magpie-cli-darwin-arm64"
      sha256 "2cacde25c34ac09c8ad8ce98bc7cd74e7c1b5fda2bae97e1fc758295f6ac9097"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7561/magpie-cli-darwin-amd64"
      sha256 "e049589c49365fbb7835aa56d053537676869a0a342e46a06421aa601ecb83e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7561/magpie-cli-linux-arm64"
      sha256 "c613e85abdaaa1785d74582f8ba00f9ba0448ae14cb28f0c9c9848e11c917b1b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7561/magpie-cli-linux-amd64"
      sha256 "311239103155b3655364acf0bcf62174e7c2a2b35145531560552adcbf00a908"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
