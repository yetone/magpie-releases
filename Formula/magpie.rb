class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7398/magpie-cli-darwin-arm64"
      sha256 "d58fd42536450f24cfcf0ff520a478573d3d67cc2b2cf521989433ffc5b7ee43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7398/magpie-cli-darwin-amd64"
      sha256 "3f44355e2575fe7ea44eedf43f93b4e33f5ecb68c982e6c30a7566d4d0b0a1a2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7398/magpie-cli-linux-arm64"
      sha256 "fd3d38a26ff6c2091b6459721bd2b95498bb893f2a2583132daddf8ceb1d07cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7398/magpie-cli-linux-amd64"
      sha256 "e37c041e2943a001b9709c730a297dda8c62abd30f9d461d47e5589ae4559576"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
