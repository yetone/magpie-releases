class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6877/magpie-cli-darwin-arm64"
      sha256 "e3dc957e30dc030bbf5db6f97b329a4b6e8889e33d6e61f6cedb7e6e8f731843"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6877/magpie-cli-darwin-amd64"
      sha256 "565e5fef14d7f8663a1c8c6b2718b87214a5f84f983fa598c402a0c9ea642bb3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6877/magpie-cli-linux-arm64"
      sha256 "3b1bf4e1fb35d361b6d448a01ab9281f872ef6b2a143781d300522477b061f8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6877/magpie-cli-linux-amd64"
      sha256 "11ca0b7dd253113dc749594d345b61870d7de567cfe4db2b51a573dbcefd09dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
