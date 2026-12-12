class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6276/magpie-cli-darwin-arm64"
      sha256 "55a5514a4faa4e8e5f7379031607535e5167f3dc98702d6edd27d0ffec660dd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6276/magpie-cli-darwin-amd64"
      sha256 "d1226ced2559556f35768b24c5079fb306d90ba8218f173205e218e766b83bf4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6276/magpie-cli-linux-arm64"
      sha256 "b927d2af4bbb4d0f7de281a3ff56432e63b9aace07275995de31610a6b5fd4a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6276/magpie-cli-linux-amd64"
      sha256 "4bce72d391a85c552d0687b0596f6593e4ab2a6685d662cad96420fa903dfbf4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
