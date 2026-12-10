class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6076/magpie-cli-darwin-arm64"
      sha256 "105bbfb0f9ef33c683a14a1052f2f8c865766ea243e9d1bb610ef3f066830910"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6076/magpie-cli-darwin-amd64"
      sha256 "ef39aa5733df94f583808c650caf07257a2013e6cf470c5887c8c9e686ff944e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6076/magpie-cli-linux-arm64"
      sha256 "18e4d742af337cbc45bd66c74b9b9076b093fd0efdabd576c4e793041359bc9a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6076/magpie-cli-linux-amd64"
      sha256 "6f4b570b41fc5c69e03aed37a6ab2fd7736355670d255463b23c8bba2e7bf87a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
