class ClaudeAccounts < Formula
  desc "Multiple Claude Code accounts from one terminal, with a usage-aware picker"
  homepage "https://github.com/edunascimentt/claude-accounts"
  url "https://github.com/edunascimentt/claude-accounts/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "b1983ec287e144fda0dd3f5473c0ffd390c92672d1f9ba4dc21d00f56557a9e3"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "acctinfo.js", "setup.js", "switcher.sh", "switcher.ps1", "package.json"
    (bin/"claude-accounts").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/setup.js" "$@"
    SH
  end

  def caveats
    <<~EOS
      One-time setup — install the engine and wire your shell:
        claude-accounts

      Then open a NEW terminal and run:
        claude              # the account picker

      Manage later:
        claude-accounts config      settings menu
        claude-accounts uninstall   remove the switcher
    EOS
  end

  test do
    assert_match "usage:", shell_output("#{bin}/claude-accounts nope 2>&1", 1)
  end
end
