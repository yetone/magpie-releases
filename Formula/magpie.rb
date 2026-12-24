class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7315/magpie-cli-darwin-arm64"
      sha256 "fccd1fb666bb320ab4f1fc75dfdb8ea6f4c14e71ca4b2016794fada54e9e8808"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7315/magpie-cli-darwin-amd64"
      sha256 "d9b9f896c0988ad2a8b5b6be8214ff79e8860c8948745f442732fc9aa7bbf5de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7315/magpie-cli-linux-arm64"
      sha256 "eb0bf20d8f0ff6116fc1213de062300df0e30e5bde24579118fbdf226ddebad6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7315/magpie-cli-linux-amd64"
      sha256 "939a75a490d023e3421c8ac60960cb62e8e3c641db6af29e76b790fc1a51a6b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
