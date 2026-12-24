class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7373/magpie-cli-darwin-arm64"
      sha256 "955562a52d502e747f6ee72634b67924494e9fde537a346d7da974e5473c6d28"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7373/magpie-cli-darwin-amd64"
      sha256 "4e3f4955db6e9bf18da55eff9f47502c517add05d928b63927f22afcc0eaa76a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7373/magpie-cli-linux-arm64"
      sha256 "e84cd2d90ee25afa7447381a5d292870a2db56fb23943a9b84b431acc5fca498"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7373/magpie-cli-linux-amd64"
      sha256 "0bd53815ab74c45335ef9909ae20d7e390a67785774d12be2520984eef9ecdd4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
