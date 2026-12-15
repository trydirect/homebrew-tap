class Stacker < Formula
  desc "Deploy pre-built self-hosted stacks to your own server or to a cloud"
  homepage "https://try.direct"
  # No `version` line: brew audit --strict rejects it as redundant,
  # because Homebrew scans the version out of the release URL.
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.12/stacker-v0.3.12-aarch64-darwin.tar.gz"
      sha256 "8ea6a4ca03986e9d44c1e9f08aa4abc8d258850610224ca10034b080959aea8d"
    end
    on_intel do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.12/stacker-v0.3.12-x86_64-darwin.tar.gz"
      sha256 "0fdb994427469a1822a9a5dc6619d9cc93ce5189eb3c6c786069f27829109e04"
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
      url "https://github.com/trydirect/stacker/releases/download/v0.3.12/stacker-v0.3.12-aarch64-linux.tar.gz"
      sha256 "d56eeb9e4c00cc34b985793f9c35c2d6eb443d724b5e5de62be7564fe0f201c0"
    end
    on_intel do
      url "https://github.com/trydirect/stacker/releases/download/v0.3.12/stacker-v0.3.12-x86_64-linux.tar.gz"
      sha256 "b6696dc95f91a5d1c01cb87837c1a04b48947840830fb38aa7bb9bc0d042d12e"
    end
  end

  def install
    bin.install "stacker"
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/stacker --version"))
  end
end
