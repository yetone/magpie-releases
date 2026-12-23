class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7161/magpie-cli-darwin-arm64"
      sha256 "6a58840317fb9b7c2f7e64317b2c77b55ea1812d74fbd520e6c988a8c7d3287b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7161/magpie-cli-darwin-amd64"
      sha256 "8bea16f1074ea3480de06e5c871decfa54c5f928a5b94fe6e03582ab94973160"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7161/magpie-cli-linux-arm64"
      sha256 "c3b5050aa90f0bd8a0d84dc95532ddac714bafa28c2bb2f5dbfaf608a051b765"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7161/magpie-cli-linux-amd64"
      sha256 "a6e4d3871476e58722afed15b3ceba075adf191970ad73d44e7ecd00dbcc0cf0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
