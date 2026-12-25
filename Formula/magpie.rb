class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7588/magpie-cli-darwin-arm64"
      sha256 "4fdb7bc314a33507538f0b344ad3d1e8fd2a284f901b5fdc6b175dfb535e0106"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7588/magpie-cli-darwin-amd64"
      sha256 "c6d19cd622a821e9aae0ee786a72dc5bbe95b4a8c03c97e5c7743fc1ed2c3605"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7588/magpie-cli-linux-arm64"
      sha256 "99d0d632b11d006e7b249b0f41bd27ecf2973643a87177b9e5b634565fb2583c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7588/magpie-cli-linux-amd64"
      sha256 "5660cf9b659b43907967594eadb05313fcf621f0715bc381588a3493bfe1d6c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
