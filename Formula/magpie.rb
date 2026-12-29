class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8005/magpie-cli-darwin-arm64"
      sha256 "6e0b6d8dc0e166b8d793adf8c8db8e855aeac2a24019d9e25b95703075fc76f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8005/magpie-cli-darwin-amd64"
      sha256 "aaf6439edd4d768c51249b231de91c520177062f3637524212595ee7d73cf61d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8005/magpie-cli-linux-arm64"
      sha256 "0bf6a8f405ea927153a3bf3a19d388f380013505c29a83b0a876f2041e655358"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8005/magpie-cli-linux-amd64"
      sha256 "bbb8da1fed6b6aa307c1d1260388377040d9d92824045e8ad0999e7776def5e0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
