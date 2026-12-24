class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7407/magpie-cli-darwin-arm64"
      sha256 "7366b1a440ea079de2e3fed5dee6d3a68076a12043c84fd1070a0537c34154c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7407/magpie-cli-darwin-amd64"
      sha256 "c0a2beaea6d77e50507319ba669184eaa85751a9aa5b1956cd3456ac7ba400f0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7407/magpie-cli-linux-arm64"
      sha256 "59e48a7e29b624e9769159c64a788c920c0b28a42193ecbbf7b9faa552aebc5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7407/magpie-cli-linux-amd64"
      sha256 "82ce0f62e9f472ca29bbaa3d336574fdc6bad223a9a6da5e219c224a5c720e9a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
