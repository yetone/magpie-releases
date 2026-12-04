class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5625/magpie-cli-darwin-arm64"
      sha256 "4f3348f675b4dbe8b7f201ccd15416a719bf267b9b47fed20f3a4e5329a08480"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5625/magpie-cli-darwin-amd64"
      sha256 "297ff7d4ea26b3ffc679eaefc7b937342bace72157fffb0d4ea7eb1afab966bf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5625/magpie-cli-linux-arm64"
      sha256 "2d59e67d84f80e85b8908bda78ae3c4d5cd7328540056d032e1cb85de6fafb81"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5625/magpie-cli-linux-amd64"
      sha256 "e9b93b2590ac455d6b5dec68554e2cee2d91d4c8e302bcff88cebacdfaa79132"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
