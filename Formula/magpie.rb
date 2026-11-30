class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5177/magpie-cli-darwin-arm64"
      sha256 "40e41ee4b76a87d329bdc982c6e85884b49ce8c10cf5e9644e7fc7f90c89f991"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5177/magpie-cli-darwin-amd64"
      sha256 "3e3d6b4a4491a868bba1fbb437d5f4a24bb32f31805cf78761cef824d1cd5eee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5177/magpie-cli-linux-arm64"
      sha256 "33d43ea93f942538a228ea7bf9d4710e14ce3a63d254d0b8879a15fe0f334094"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5177/magpie-cli-linux-amd64"
      sha256 "1d071c8a2e0801c616d7b69e3f570c6ad356c1a28ae5fe63229ffa894fa17eb2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
