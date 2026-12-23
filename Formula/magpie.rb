class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7235/magpie-cli-darwin-arm64"
      sha256 "7630152186a3dcf6ee74283dd4812555fdfd99757f27f24dade735e1093ccd84"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7235/magpie-cli-darwin-amd64"
      sha256 "cde2308ed824590138a381d58574feb3d11e61f74410d14c22f7d3085582c39c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7235/magpie-cli-linux-arm64"
      sha256 "784175397eb5f4247815e2fdbb933d3e6b65eac3bf755fe1001e2375e05b9589"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7235/magpie-cli-linux-amd64"
      sha256 "19070232b5978310738a16f6eb426d1a2f50d5eb21fd57ae22c8bc731cffeece"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
