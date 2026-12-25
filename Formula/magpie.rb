class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7556/magpie-cli-darwin-arm64"
      sha256 "14e2f10caaf9882071fc53afe304c191829eb966ab2adfb29a40ec1d01c3b78f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7556/magpie-cli-darwin-amd64"
      sha256 "6afa6d21cddb85266d856bc9fdc78c479a9e5ffd5cadcb8ee87d336d9704ad2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7556/magpie-cli-linux-arm64"
      sha256 "65ab842778666be41d696db18e12099b6bbf347e36850cac48f772cde943a8c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7556/magpie-cli-linux-amd64"
      sha256 "4cbf4c01241552aa95022c562642b931064ee67a557e4f1e4a90c0670458c940"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
