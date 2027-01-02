class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8252/magpie-cli-darwin-arm64"
      sha256 "6e946c1254d5c1ce99d9a30d091343ebe3586f7fa5f2bf23a8f2ee3b671485ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8252/magpie-cli-darwin-amd64"
      sha256 "0be6271784a79baa54ec3a3f23508e7e73551009b33bc0b390d4ea2bb27cefe0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8252/magpie-cli-linux-arm64"
      sha256 "6eba591824b8871fb63e608457b8b423d52fdbbbf0d5a695e72dd5ced24e7d06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8252/magpie-cli-linux-amd64"
      sha256 "8f2dfbb7a1d5cc05d0efe9a68bbf931057fbcf62ebcec871d84d3d1cf44b4c55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
