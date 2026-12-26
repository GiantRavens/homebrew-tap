class Punchlist < Formula
  desc "Markdown-native task and ticket system for humans and AI agents"
  homepage "https://github.com/GiantRavens/punchlist"
  url "https://github.com/GiantRavens/punchlist/archive/refs/tags/v1.6.0.tar.gz"
  sha256 "70903a9833433b9390cf55461cc91d11063e9c1935a2fab1e3855eaaa1856dce"
  license "MIT"
  head "https://github.com/GiantRavens/punchlist.git", branch: "main"

  depends_on "go" => :build

  def install
    # the project is punchlist; the CLI it ships is `pin`
    system "go", "build", *std_go_args(output: bin/"pin", ldflags: "-s -w -X punchlist/cmd.Version=#{version}")
    generate_completions_from_executable(bin/"pin", "completion")
  end

  test do
    assert_match "pin #{version}", shell_output("#{bin}/pin version")
    system bin/"pin", "init"
    system bin/"pin", "todo", "brew test task"
    assert_match "brew test task", shell_output("#{bin}/pin ls")
  end
end
