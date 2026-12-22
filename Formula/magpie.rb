class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7097/magpie-cli-darwin-arm64"
      sha256 "779f319137b8a3510ed461ffe50e8d0a2e0681215b5ccbc58787f03ac99dea15"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7097/magpie-cli-darwin-amd64"
      sha256 "b1f9e188b4a3a5e01d839c65275990877dc1aa686e76a439098e73d390666dc6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7097/magpie-cli-linux-arm64"
      sha256 "c6e09d9799a299813f025d8e3f727cfd938028a81ff08191f9a95703d4dba19e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7097/magpie-cli-linux-amd64"
      sha256 "09fce03c26ba3485cdde5ea694c404f03663d696667ce916fd27e75571151850"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
