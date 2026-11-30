class Rdc < Formula
  desc "Rossum Deployment as Code -- CLI for snapshotting and deploying Rossum.ai configurations"
  homepage "https://github.com/mrtnzlml/rdc"
  version "0.18.0"
  license "WTFPL"

  on_macos do
    on_arm do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.18.0/rdc-0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "f50bb14b08b060fb46aecb2e088706e528064f32ba833aafbb1a710a14321acc"
    end
    on_intel do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.18.0/rdc-0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "19b03bfd4516aa7874d353e913d486787bb1ecfc172dbf05f15d229c1a604b67"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mrtnzlml/rdc/releases/download/v0.18.0/rdc-0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7baaf5a4dd9a8c10c8953726d29df68211e6f5ca8251e9d7ebea7e1e93609512"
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
