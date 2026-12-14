# Homebrew formula for OpSentry
# To use: brew tap opsight-intelligence/opsentry && brew install opsentry
#
# This formula installs a thin opsentry wrapper and the hooks, rules and scripts
# of the public opsentry repository (github.com/opsight-intelligence/opsentry).
# After install, run: opsentry install

class Opsentry < Formula
  desc "AI agent security guardrails for engineering teams"
  homepage "https://github.com/opsight-intelligence/opsentry"
  url "https://github.com/opsight-intelligence/opsentry/archive/refs/tags/v1.8.9.tar.gz"
  sha256 "a24f151113727a9c5b8c3a7659df6a5afe614d8e3c61dc41d0b11db26e482736"
  license "Apache-2.0"

  depends_on "jq"
  depends_on "python@3.11"

  def install
    # Install the entire opsentry repository tree into libexec. Scripts inside
    # resolve their own SCRIPT_DIR relative to their own location, so
    # nothing needs to be rewritten after install.
    libexec.install Dir["*"]

    # Create a thin CLI wrapper that dispatches to the appropriate script
    # inside libexec/opsentry/. Subcommands: install, verify, update,
    # patrol, test, --version, --help.
    (bin/"opsentry").write <<~EOS
      #!/bin/bash
      set -euo pipefail
      OPSENTRY_LIBEXEC="#{libexec}"
      cmd="${1:-}"
      if [ "$#" -gt 0 ]; then shift; fi

      case "$cmd" in
        install)
          exec bash "$OPSENTRY_LIBEXEC/opsentry/install.sh" "$@"
          ;;
        verify)
          exec bash "$OPSENTRY_LIBEXEC/opsentry/verify.sh" "$@"
          ;;
        update)
          # libexec is not a git checkout, so the repository's update.sh
          # (git pull) cannot work here. Upgrade through Homebrew instead,
          # then re-install the guardrails from the new version.
          echo "Updating through Homebrew: brew upgrade opsentry && opsentry install"
          brew upgrade opsentry
          exec "#{HOMEBREW_PREFIX}/bin/opsentry" install "$@"
          ;;
        patrol)
          exec bash "$OPSENTRY_LIBEXEC/opsentry/patrol.sh" "$@"
          ;;
        test)
          exec bash "$OPSENTRY_LIBEXEC/opsentry/test.sh" "$@"
          ;;
        --version|-v|version)
          cat "$OPSENTRY_LIBEXEC/VERSION"
          ;;
        ""|--help|-h|help)
          printf '%s\\n' \\
            "opsentry -- AI agent security guardrails for Claude Code" \\
            "" \\
            "Usage: opsentry <command> [args]" \\
            "" \\
            "Commands:" \\
            "  install    Install guardrails to ~/.claude/" \\
            "  verify     Verify installation integrity" \\
            "  update     brew upgrade opsentry, then re-install" \\
            "  patrol     Run the compliance patrol audit" \\
            "  test       Run the hook test suite" \\
            "  --version  Show installed version" \\
            "  --help     Show this help"
          exit 0
          ;;
        *)
          echo "opsentry: unknown command '$cmd'" >&2
          echo "Run 'opsentry --help' for usage." >&2
          exit 1
          ;;
      esac
    EOS
  end

  test do
    # Verify the wrapper is wired up and VERSION is readable.
    assert_match(/^\d+\.\d+\.\d+$/, shell_output("#{bin}/opsentry --version").strip)
    # Verify the help text mentions the install subcommand.
    assert_match "install", shell_output("#{bin}/opsentry --help")
    # `update` goes through Homebrew, not git.
    assert_match "brew upgrade opsentry", shell_output("#{bin}/opsentry --help")
  end
end
