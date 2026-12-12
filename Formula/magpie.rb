class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6282/magpie-cli-darwin-arm64"
      sha256 "d92bfb48a73e29cec67b1eef4b45ef097c583b63576710720999e12683318b60"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6282/magpie-cli-darwin-amd64"
      sha256 "190a44538d006a9097a1a5a5aae42e6bd564f225cab464b9d8c5a167a5dbcad0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6282/magpie-cli-linux-arm64"
      sha256 "5703a68aa483c17fb77173244bb4ba6c53bf1e78c270ebd235ec1ad3f17e2b5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6282/magpie-cli-linux-amd64"
      sha256 "a4b0198385adbd0a0d72a7f6a0eee832f0ac8b8250ad3c6abb7235dafa294a76"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
