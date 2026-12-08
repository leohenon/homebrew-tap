class Opengh < Formula
  desc "Familiar terminal interface for GitHub"
  homepage "https://github.com/leohenon/opengh"
  version "0.0.3"
  license "MIT"

  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leohenon/opengh/releases/download/v0.0.3/opengh-darwin-arm64.tar.gz"
      sha256 "89df1c2e8c5ba7322aa718900ae5c363dd4d955b90deb7edfc1f0636fc52bab2"
    else
      url "https://github.com/leohenon/opengh/releases/download/v0.0.3/opengh-darwin-x64.tar.gz"
      sha256 "3cdcecf5b898dff69d5ed01ec3f4671f6c17913edda2b536846572a8652de587"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leohenon/opengh/releases/download/v0.0.3/opengh-linux-arm64.tar.gz"
      sha256 "c271379d22456756cd01f3c8f9a8bc65214060f936693ef8365518070876159b"
    else
      url "https://github.com/leohenon/opengh/releases/download/v0.0.3/opengh-linux-x64.tar.gz"
      sha256 "d0a18d75dc2d187fa326ceebdaa8d880a15852bb9e7e5f7ae52853172ed1c481"
    end
  end

  def install
    bin.install "opengh"
    prefix.install "THIRD-PARTY-NOTICES.md"
  end

  def caveats
    b, o, r = Tty.color? ? ["\e[0m\e[1m", "\e[38;5;208m", "\e[0m"] : ["", "", ""]
    text = <<~EOS
          #{b}▄▄██████▄▄#{r}
        #{b}▄████████████▄#{r}
       #{b}▟██ ▝▀▀▀▀▀▀▘ ██▙                                  █#{r}
      #{b}▟██▛  #{o}▀▄      #{b}▜██▙   █▀▀█  █▀▀█  █▀▀█  █▀▀█  █▀▀█  █▀▀█#{r}
      #{b}███    #{o}▄▀      #{b}███   █  █  █  █  █▀▀▀  █  █  █  █  █  █#{r}
      #{b}▜██▖  #{o}▀  ▀▀▀▘ #{b}▗██▛   █▄▄█  █▄▄█  █▄▄▄  █  █  █▄▄█  █  █#{r}
      #{b}▝██▀▙▄▄    ▄▄▟███▘         █                 ▄▄▄█#{r}
        #{b}▜▙▖▀▀    ▜███▛#{r}
         #{b}▝▀▜▌    ▐▛▀▘#{r}
    EOS
    gh = Formula["gh"].opt_bin/"gh"
    unless gh.executable? && quiet_system(gh, "auth", "token", "--hostname", "github.com")
      text += "\nThe GitHub CLI is not signed in. Sign in with:\n  gh auth login --hostname github.com\n"
    end
    text + "\nGet started:\n  #{b}opengh#{r}\n"
  rescue FormulaUnavailableError
    text
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opengh --version")
  end
end
