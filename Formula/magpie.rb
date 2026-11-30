class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5136/magpie-cli-darwin-arm64"
      sha256 "b85726a514fc99527d6c2a8aaf00d027dc5a702b52713e915d1619c821ec5c25"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5136/magpie-cli-darwin-amd64"
      sha256 "13267671e9ebd349bf0b7ac130dd6ef1787d45be99df9481dd7a0507384844bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5136/magpie-cli-linux-arm64"
      sha256 "071ffddba6ee065f1b8732010e7177af307cb0cd755892ad6a5f821736d1b8d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5136/magpie-cli-linux-amd64"
      sha256 "69ab18417ffccf2c8b4e05b340c3ad655fddef18d26e52e49f8497d31be273b0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
