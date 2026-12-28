class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7938/magpie-cli-darwin-arm64"
      sha256 "ee7b3e52b56752d44381a5589cfde3a6442b86d38243ff67f856f70cfbcaef73"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7938/magpie-cli-darwin-amd64"
      sha256 "f657c341fd2c8d82aa716dd7029bef822a2954b1258d5235226dd5c730041b75"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7938/magpie-cli-linux-arm64"
      sha256 "1e8181a33dbc8981328f81c66b1cdcbfdebd96bd0889a731386c48606ca7c403"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7938/magpie-cli-linux-amd64"
      sha256 "e41c6c0fac7a44fbcdbafaadeee87a6007c93747e2f4de028f69dffd41b78602"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
