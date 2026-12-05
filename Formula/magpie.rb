class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5721/magpie-cli-darwin-arm64"
      sha256 "fa4885bb0441889af37e27781d2b9916609115fd4bfbb974069b0731c4d1f9d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5721/magpie-cli-darwin-amd64"
      sha256 "337fd6850100e75de290a17cd76189a083c506823eefb66bcb5c23fae1236fb9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5721/magpie-cli-linux-arm64"
      sha256 "f4cc3b140ea6a34d87ed1b7dc2002d464aa97a7abb518263cef1ff1f150ddc3d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5721/magpie-cli-linux-amd64"
      sha256 "35b9ad1a73890fa5069422b377b3f8953f1b408d2834a354d1bb5bb55c258bca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
