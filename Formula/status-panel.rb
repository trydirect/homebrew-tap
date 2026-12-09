class StatusPanel < Formula
  desc "Self-hosted status page with uptime monitoring and a probe agent"
  homepage "https://github.com/trydirect/status"
  # No `version` line: brew audit --strict rejects it as redundant,
  # because Homebrew scans the version out of the release URL.
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/trydirect/status/releases/download/v0.2.3/status-panel-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "ac55819ad2e4d329778cc87952c27abda492e7b28ba0a4032cfa34904b7f5e26"
    end
    on_intel do
      url "https://github.com/trydirect/status/releases/download/v0.2.3/status-panel-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "dcd72f0fc658d6f00b8ef1de25f49ba4a755ef7fb0be482d4e5bedf9630c916d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/trydirect/status/releases/download/v0.2.3/status-panel-0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "22885fb57369d23af05d5e66734454d67865d17d2c59de4649ceb4548692f9a9"
    end
    on_intel do
      url "https://github.com/trydirect/status/releases/download/v0.2.3/status-panel-0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7bba9cde60369e19e444cfd78508953f3d55018492591a7b1d478270e4c70469"
    end
  end

  def install
    bin.install "status"
    pkgshare.install "templates", "static"
    pkgshare.install "LICENSE-MIT", "LICENSE-APACHE", "README.md"
  end

  def caveats
    <<~EOS
      The web UI loads templates/ and static/ from the current working directory.
      To serve the UI from another directory, copy them there first:
        cp -r #{pkgshare}/templates #{pkgshare}/static .
    EOS
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/status --version"))
  end
end
