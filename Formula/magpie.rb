class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7613/magpie-cli-darwin-arm64"
      sha256 "a4f443d32c4963343f03ce015f96e10c22115afb18e5f1e57be2e8a49d42cfee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7613/magpie-cli-darwin-amd64"
      sha256 "190cf64133980dedc3999e8f7bad98de7370c961b8e3da44e61a799b92e7aba5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7613/magpie-cli-linux-arm64"
      sha256 "3cc856a8b26bcf226e28bf0662261522be306571b978211c8adc229284d31ad1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7613/magpie-cli-linux-amd64"
      sha256 "2c6dc571c9b235b17286a31436fe46fdb3004c0615712d3465acff4976130f78"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
