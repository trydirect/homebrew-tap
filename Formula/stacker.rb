class Stacker < Formula
  desc "Deploy pre-built self-hosted stacks to your own server or to a cloud"
  homepage "https://try.direct"
  # No `version` line: brew audit --strict rejects it as redundant,
  # because Homebrew scans the version out of the release URL.
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.11/stacker-v0.3.11-aarch64-darwin.tar.gz"
      sha256 "b9c4539a3a4d66ed83f3af40345565283755fe445268e3f36c9b309b4f7c0e7f"
    end
    on_intel do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.11/stacker-v0.3.11-x86_64-darwin.tar.gz"
      sha256 "6b6843ba752378e5258c7f43b9179e05865ed40a2d4259c91ad75816197c0638"
    end
  end

  # Linux is served from v0.3.6 onward. The v0.3.5 assets were built on an
  # ubuntu-latest image that had moved to Ubuntu 26.04 and required
  # GLIBC_2.39, which does not exist on Ubuntu 22.04 (2.35) or Debian 12
  # (2.36). trydirect/stacker pins its release runners to ubuntu-22.04 and
  # ubuntu-22.04-arm now; both binaries below need only GLIBC_2.34, read off
  # the published tarballs.
  on_linux do
    on_arm do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.11/stacker-v0.3.11-aarch64-linux.tar.gz"
      sha256 "1ea4154a9c4b44e3d1dda2ff5532c27ff2e50f9143400051b63baac4710cc3e7"
    end
    on_intel do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.11/stacker-v0.3.11-x86_64-linux.tar.gz"
      sha256 "0a1cf0db4b73ae7783f4598fa831b5492de543d4ebeb69b600070f3c162590cc"
    end
  end

  def install
    bin.install "stacker"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/stacker --version"))
  end
end
