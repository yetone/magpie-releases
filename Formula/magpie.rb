class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6914/magpie-cli-darwin-arm64"
      sha256 "2334b14a955fec07574651add92e2719eb7b439e9caf4f726a9b16cc39842481"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6914/magpie-cli-darwin-amd64"
      sha256 "d77a141582f5aadb4613c42dd1d8fe40bf307ffa16042dc9e29bad7ff205f90f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6914/magpie-cli-linux-arm64"
      sha256 "5a34676dd6391466eef11b86b6a6fd15841e07dee4a85341dcb263174d9cfc8e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6914/magpie-cli-linux-amd64"
      sha256 "c73f32f7c4841b4f13ebdb7314777853b81e5197d1364b17afa32394bf2f3c8e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
