class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5826/magpie-cli-darwin-arm64"
      sha256 "1e4593d6bf22239c2cc3211e232ef58236468b28960f0bcd6d6bbd94e5aba19d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5826/magpie-cli-darwin-amd64"
      sha256 "97fb1d8d50a5e2886bcf866a44b8e1ea160d559d0f9c21dacef7cacb6fa09755"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5826/magpie-cli-linux-arm64"
      sha256 "fe15713b2bbb59ee966cdb722dec989dc4ea4faf3ffd672ccc9f5b706ea3cc07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5826/magpie-cli-linux-amd64"
      sha256 "2ca62baf49478b838be67a3de62e083e8c6db3d693740bf74a5de5045bbe64c2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
