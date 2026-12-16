# The formula for the tap coderhelm/tap (the GitHub repository
# CoderHelm/homebrew-tap, file Formula/coderhelm.rb):
#
#   brew install coderhelm/tap/coderhelm && coderhelm setup
#
# Written from this template by scripts/runner/homebrew_formula.sh, which
# takes each sha256 from a runner release's SHA256SUMS after checking its
# signature. Do not edit the generated file by hand.
class Coderhelm < Formula # brand-spelling: allow (Homebrew names the class from the file)
  desc "Runs your CoderHelm tickets on this machine with your own Claude Code"
  homepage "https://coderhelm.com"
  version "0.1.1"
  license "FSL-1.1-ALv2"

  on_macos do
    on_arm do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.1/coderhelm-macos-arm64.tar.gz"
      sha256 "5a0c524ae33d09ddf08d099d260aa42b77f538669376da5c4244c5650fe9b597"
    end
    on_intel do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.1/coderhelm-macos-x86_64.tar.gz"
      sha256 "0b874ec3822283ecf3b7a6851032014b98c412664e9b0b31f1faad205ba930bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.1/coderhelm-linux-aarch64.tar.gz"
      sha256 "11f5b975bd33e16d1fa40584b530b1991d6e240381a2ef81e583807267e831fa"
    end
    on_intel do
      url "https://github.com/CoderHelm/coderhelm-platform/releases/download/runner-v0.1.1/coderhelm-linux-x86_64.tar.gz"
      sha256 "2cdd8f75e6164885a1c6cf59c7e3c08d18fb95dcc516ce777dd7245d7b24e0d6"
    end
  end

  def install
    bin.install "coderhelm"
  end

  def caveats
    <<~TEXT
      Connect this machine to CoderHelm:
        coderhelm setup
      For a self-hosted CoderHelm:
        coderhelm setup --server https://<your CoderHelm address>
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coderhelm --version")
  end
end
