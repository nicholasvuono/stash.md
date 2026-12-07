///|
/// Entry point for the CLI or runnable program in this template.
/// Keep main focused; move logic into the library package.
/// Run with `moon run cmd/main` from the project root.
using @app { leaf, type App, ctrl_c, esc, q }
using @native { type NativeTty, run }
using @widget { type Static }

fn main raise {
  let quit_cmds = [ctrl_c, esc, q]
  let ui_tree = leaf(1, Static::new("Hello, world"))

  // tty stands for Unix terminal device — /dev/tty
  let tty = NativeTty::new()
  let ui = App::new(tty, ui_tree, quit=quit_cmds)
  ui.start()
  run(() => ui.step())
  ui.stop()
}
