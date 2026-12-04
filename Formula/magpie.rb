class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5642/magpie-cli-darwin-arm64"
      sha256 "aac047ae9e2be3fb48b07f5fb37dc693644085cab1ea157de1964ada3f0bc2ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5642/magpie-cli-darwin-amd64"
      sha256 "ffbe1c7624c2749940501819348b54fc650771616d64494e74e97924fd45a647"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5642/magpie-cli-linux-arm64"
      sha256 "855f7d5721c883975df31c040b4d00d84a45fbe8fa48d59ed6dc85d7e9e05472"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5642/magpie-cli-linux-amd64"
      sha256 "105375bede9ae33041ff0f1bd98da9e66b5480881b3071b445c9cce62b952a08"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
