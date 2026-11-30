class Opengh < Formula
  desc "Familiar terminal interface for GitHub"
  homepage "https://github.com/leohenon/opengh"
  version "0.0.2"
  license "MIT"

  depends_on "gh"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leohenon/opengh/releases/download/v0.0.2/opengh-darwin-arm64.tar.gz"
      sha256 "b0fad40fcee2c108a3578a2571aa9b5f281a20b95ef0fc7fd450b3f415149e2e"
    else
      url "https://github.com/leohenon/opengh/releases/download/v0.0.2/opengh-darwin-x64.tar.gz"
      sha256 "bbf413cbc3068701b5c7cfdfdae691deaef78d5b6961690c2b879ff75bcb9e8d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leohenon/opengh/releases/download/v0.0.2/opengh-linux-arm64.tar.gz"
      sha256 "65564ea18d93ee1c421a10045903f8a1ab1b0cf7e8dde0638dfadab591048845"
    else
      url "https://github.com/leohenon/opengh/releases/download/v0.0.2/opengh-linux-x64.tar.gz"
      sha256 "9515a11885fde2a4af4aa37db3e1915d4be400a7e6f3937fcdd8343d5c1def20"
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
