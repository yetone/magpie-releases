class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7240/magpie-cli-darwin-arm64"
      sha256 "3971a9f97154eb8eddc70b6d5047e82980f48c87622b7ba912d2f1446a9059d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7240/magpie-cli-darwin-amd64"
      sha256 "a12589f7b043687899217b821258d4524f315c482385effe59108bfe272262cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7240/magpie-cli-linux-arm64"
      sha256 "815da9431303577fa03ecf96728fb5607aed78c101163ee4b3269bf1de80d1ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7240/magpie-cli-linux-amd64"
      sha256 "6e5e16fcfcec011f993796f091783e581d7b185d8a92df349543df63c967d7a3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
