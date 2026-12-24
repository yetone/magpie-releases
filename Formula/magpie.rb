class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7358/magpie-cli-darwin-arm64"
      sha256 "86ebc362e495302415bf75b488916fa53c45a2c9299d1a331cda62414d0cc838"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7358/magpie-cli-darwin-amd64"
      sha256 "04b579f938829d9ccab143ec0d7e6bb8cd72432859bf300d1bfe994e178b89f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7358/magpie-cli-linux-arm64"
      sha256 "e70f1baba436ede69ae6903599f4e2fe36a734e82206725e4e825c3c93927582"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7358/magpie-cli-linux-amd64"
      sha256 "750ad6c2360de9c4dd1e8fe1070363dccd9616c5041d88331a10d9aad0daf553"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
