class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8094/magpie-cli-darwin-arm64"
      sha256 "ed2b244a3861dfbd9e049346b3563bf034298bb19b4111f757d39d85d48ba3b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8094/magpie-cli-darwin-amd64"
      sha256 "6977a62e27d5a1b2f823d02d983dbfb11d5871e3471fc9e2bc90ac4d13916392"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8094/magpie-cli-linux-arm64"
      sha256 "0e2185cd49382608787a8c45a58f39ee992c51815d083c70c2056933ee98682f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8094/magpie-cli-linux-amd64"
      sha256 "63b8f002b9123d30164ef54e3da975384b1dc96fc934076e8859c7344021e949"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
