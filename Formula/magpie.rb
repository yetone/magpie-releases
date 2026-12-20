class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6961/magpie-cli-darwin-arm64"
      sha256 "c42bcf0e1117bf8fbe5f8515ee014b66333faab9e149eebc02ba10a837872877"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6961/magpie-cli-darwin-amd64"
      sha256 "659b38101128c6bf013bfd0c464dfea72dea8dcf38c09fdbdbec58d38e93873a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6961/magpie-cli-linux-arm64"
      sha256 "eb266136b23d338a5728e9cfab8e14221578ed7364c3e8eda2f19169aa1b5c63"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6961/magpie-cli-linux-amd64"
      sha256 "58bda25be3ec6955b69dcebaf5478ec8ac1fa5cea7936e995d83cec6ce900a36"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
