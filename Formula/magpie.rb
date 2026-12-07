class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5889/magpie-cli-darwin-arm64"
      sha256 "4e69a70047f319e96e035e00d2548be57c17e4ccd33771c72bc1bd979175c312"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5889/magpie-cli-darwin-amd64"
      sha256 "469b601e1f4be242da8b444a736be2149a52079eeec34da805c542cf3c3ed1d3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5889/magpie-cli-linux-arm64"
      sha256 "9a035a41b065b9acfe6b9724ff15a99cd513c3ce9c293af28d8545bef9c7eda4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5889/magpie-cli-linux-amd64"
      sha256 "382569f7bb74f1a509eef858b7bd06cb6bdc97041c5b6698c412f4369237a1d1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
