class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7260/magpie-cli-darwin-arm64"
      sha256 "ae7aab3c3a1f6b95887c99a6c4bff905f05fc0e1e69f3dd5a5edebfc7207091f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7260/magpie-cli-darwin-amd64"
      sha256 "9cdffa1ebbd21918b6474d3c11eeea267c7cd20bd5da85667db66354a9831cd9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7260/magpie-cli-linux-arm64"
      sha256 "cf9bf563dcd9191114927985cc2b83285aaff2a1223794638f584a6b396d37f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7260/magpie-cli-linux-amd64"
      sha256 "6b9dd2d2c0be5d1fcd1ba6a2a1ef44cfec7c772a4ac60ec382c84de36b6b1ab3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
