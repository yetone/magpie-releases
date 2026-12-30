class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8076/magpie-cli-darwin-arm64"
      sha256 "56e759e83d3b05f9f78a0f83401637f81602bd0706924e00fa4908533bac23b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8076/magpie-cli-darwin-amd64"
      sha256 "e9ed446171ecc544fa5ce308a0ba956b9f4f5b4bfad640b9fda32a9f617b079c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8076/magpie-cli-linux-arm64"
      sha256 "e5b503faf2966cf09801a9917f8d7d0bd3bbec6fe90243d53787c184f0467a4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8076/magpie-cli-linux-amd64"
      sha256 "40165e78c7bd661580fca2db0c12a1bf86a8fca5a439b64003787fb88200663c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
