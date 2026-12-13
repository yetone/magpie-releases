class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6417/magpie-cli-darwin-arm64"
      sha256 "4e8cf18c10ffa2b65961d088b1cad377e1a57b43aba38e790c61e3bb7fdcfc82"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6417/magpie-cli-darwin-amd64"
      sha256 "9bb38d2e6edffef1d2c7669dd48b15905cf33e3ab6c3adcc607038285743b00f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6417/magpie-cli-linux-arm64"
      sha256 "e46c824ea441579a08c71c16876c928ece12fd5b7cfebf86d747644f67dd1e2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6417/magpie-cli-linux-amd64"
      sha256 "868f68ed99263060e5b44308fdbca9b7f604f3720d5607d48484245ef4e7565d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
