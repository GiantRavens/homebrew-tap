class RetroTerminals < Formula
  desc "Retro terminal recreations for iTerm2 and Ghostty, with boot banners"
  homepage "https://github.com/GiantRavens/retro-terminals"
  url "https://github.com/GiantRavens/retro-terminals/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "b3ba153a63c66c147d8afd8b5ed389eb3555065502f3ecc6fb7cde5c39cf9ad2"
  license "MIT"
  head "https://github.com/GiantRavens/retro-terminals.git", branch: "main"

  # The iTerm2 profiles and font checks are macOS-only. Linux users install
  # from git, which sets up Ghostty and the shell prompts.
  depends_on :macos

  def install
    libexec.install Dir["*"]
    # The stable path survives upgrades; the Cellar version folder does not.
    # Generated profiles, the ~/.zshrc block and the shell's `retro update`
    # all find the install through this marker or RETRO_HOME.
    (libexec/".brew-home").write "#{opt_libexec}\n"
    (bin/"retro-terminals").write_env_script libexec/"tools/retro-terminals",
                                             RETRO_HOME:    opt_libexec,
                                             RETRO_INSTALL: "brew"
  end

  def caveats
    <<~EOS
      To finish installing, set up your terminals (fonts, profiles, shell):
        retro-terminals setup

      Update later with:
        retro update

      Before uninstalling, remove the shell wiring with:
        #{opt_libexec}/tools/retro-shell-setup --remove
    EOS
  end

  test do
    assert_match "#{version} (brew install at #{opt_libexec})",
                 shell_output("#{bin}/retro-terminals version")
    assert_match "hal", shell_output("#{libexec}/tools/retro-banner --list")
  end
end
