class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8006/magpie-cli-darwin-arm64"
      sha256 "7c1fa9bb358d0131f7a38b768f4b57029292caa5c14cb6f87a03e8a9417bf982"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8006/magpie-cli-darwin-amd64"
      sha256 "c174eca893572eaeca1ce2506ae4b8d31af5092b97c5afdd3753251fb8fd803c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8006/magpie-cli-linux-arm64"
      sha256 "904aca6ed3f6e9c4149d70cab2d0af6d52563a022f3b97f1e3d18c864874ad51"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8006/magpie-cli-linux-amd64"
      sha256 "d3bbeb4e233720ae207b040ca074365b17a0f14fbd69b8b3d537f1fb32cf178c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
