class Rdc < Formula
  desc "Rossum Deployment as Code -- CLI for snapshotting and deploying Rossum.ai configurations"
  homepage "https://github.com/mrtnzlml/rdc"
  version "0.16.0"
  license "WTFPL"

  on_macos do
    on_arm do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.16.0/rdc-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "c9324b62eb5395d0196720111839fd7f25440fcd22b10f9e4bdd689d178536b3"
    end
    on_intel do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.16.0/rdc-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "0fab65d05cf1baff48c613c3882874a20159bd342219254a80bac77c35cafaab"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.16.0/rdc-0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc9f53a0d6cd319a200f215e58eddf595fe3e4a833bb4a15bfdabae41e3a83b0"
    end
  end

  def install
    bin.install "rdc"
    # rdc uses clap_complete's dynamic completions: COMPLETE=<shell> rdc
    # emits the registration script. :clap is Homebrew's predefined
    # format for exactly that protocol (bash/zsh/fish by default).
    generate_completions_from_executable(bin/"rdc", shell_parameter_format: :clap)
    # clap's zsh script only registers the completer (it is written for
    # `source <(COMPLETE=zsh rdc)`); autoloaded from fpath as _rdc, the
    # first TAB of a session would no-op. Invoke the completer too.
    (zsh_completion/"_rdc").append_lines "_clap_dynamic_completer_rdc"
  end

  test do
    assert_match "rdc", shell_output("#{bin}/rdc --version")
  end
end
