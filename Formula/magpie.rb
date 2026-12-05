class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5758/magpie-cli-darwin-arm64"
      sha256 "9c8f49ddcab2c3dca5505815648558b6859a2174a14b732a6495052e14700b30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5758/magpie-cli-darwin-amd64"
      sha256 "03c7476abec914e75ff8fff02434e082dfed587124f6cd69274869f953fca673"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5758/magpie-cli-linux-arm64"
      sha256 "31d61ca0a202cae15be525daaa31b94907fa2067e6e28c52b28e49c7165c0e60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5758/magpie-cli-linux-amd64"
      sha256 "270c6d03dbe589700eca46ddccc7a975ee38eaf141d93395f3f7ff3a046923dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
