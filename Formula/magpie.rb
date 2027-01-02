class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8254/magpie-cli-darwin-arm64"
      sha256 "105948ace53bc8e8992c6b25c86d3c1ce5fecb8785237b399cc278daa6b7beb4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8254/magpie-cli-darwin-amd64"
      sha256 "02f145a058f92a7c7c84ab06279d650cd5088cc359a3a2393f031dd40b9e56d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8254/magpie-cli-linux-arm64"
      sha256 "35db2012f82bb3dc07a7cf2a37be354a6461616b9e6a6e28117e47390eb686ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8254/magpie-cli-linux-amd64"
      sha256 "2d967f795b7b6b9b2800ed98898919312d7ee02381d666a32d2cc6e0ba74d5a6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
