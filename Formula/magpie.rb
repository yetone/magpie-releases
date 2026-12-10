class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6136/magpie-cli-darwin-arm64"
      sha256 "a02d0fbd70959adf5d6aefe2f880bfccff56d685c358fe97a6a7b83709dbcc31"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6136/magpie-cli-darwin-amd64"
      sha256 "a46ebd9f94d12e2ccb3b93343a891f23a4a468455f19b60b0e363abee38e7a68"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6136/magpie-cli-linux-arm64"
      sha256 "3c3c9f60eebc71da645afbc0817e281254802dbcf8d7083b9a41be7528c50130"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6136/magpie-cli-linux-amd64"
      sha256 "258a5d78ff3c23896edf456a83f8c88c62874eea28dfd5762427d27353f812fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
