class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5577/magpie-cli-darwin-arm64"
      sha256 "7e9ad13b97ace8d971e48bc87b8a3b4db9002ea112e1402c9fa51fc6b2dbeac8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5577/magpie-cli-darwin-amd64"
      sha256 "025ebc17394c90ec6fa19cce7f1dc39775aed9a0b7b757328d670a8f21ad5488"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5577/magpie-cli-linux-arm64"
      sha256 "982b52f4dd3ce8f9a0c53b5670029e648da6c4219bb2cbdc7b2e455335437c14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5577/magpie-cli-linux-amd64"
      sha256 "6f34dac3df242b1e0599a864c45a244f92e2d467cd00dcb2c1d7844d1fb04792"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
