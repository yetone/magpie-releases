class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5120/magpie-cli-darwin-arm64"
      sha256 "0e5ee3c8529a81f1ee512567ad39834fa84e58ca4b9b305856cdb7cd32c42541"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5120/magpie-cli-darwin-amd64"
      sha256 "ccca7f9e2ace330d6ca1f9783753cc761db4360ed5bbe19c0800ddbfe88dcff9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5120/magpie-cli-linux-arm64"
      sha256 "c601e4552efbff525d276e7d51ae6c68263c10a104fa588168b2305925339686"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5120/magpie-cli-linux-amd64"
      sha256 "ad169d00a6922fd347fd578a41b2f833018c15e35453208a23ae302205a453e7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
