class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5905/magpie-cli-darwin-arm64"
      sha256 "0ce92c04349247a81af058b7c322651a6c264cf5ac994ac415e27afc6963bcb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5905/magpie-cli-darwin-amd64"
      sha256 "d427311fbed5eaab91c1f5221540bd5146bf681eb66f3763cf7f4d7fc6c15915"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5905/magpie-cli-linux-arm64"
      sha256 "57a73cca46b9e8a0bc90c1a007410b8cb21452979a997d504c9d2625defeae8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5905/magpie-cli-linux-amd64"
      sha256 "ec37b385e2018aa284a013ef4881f209da83622f50828c7c6fdfbe7dc5683667"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
