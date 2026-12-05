class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5722/magpie-cli-darwin-arm64"
      sha256 "51a07ac41f0d313bbe79a8f54f09f3bb6889129d1cc06b2f080b4e36b00f979f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5722/magpie-cli-darwin-amd64"
      sha256 "a71c57153733e30018844fd6853e7d3756396f59eceb5a653dfa94d7ffce1929"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5722/magpie-cli-linux-arm64"
      sha256 "8d0bdafb6e39e2c4822a58205bd5f628cc44b004dec42a2b4936dbc8690d0a6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5722/magpie-cli-linux-amd64"
      sha256 "03ddea041eccccf6696498c78fa05d226cb60a2df93067bf648bdf54bcfdc9e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
