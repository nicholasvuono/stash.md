using @app { type App, ctrl_c, esc, leaf, q }
using @native { type NativeTty, run }
using @widget { type Static }

fn main raise {
  let quit_cmds = [ctrl_c, esc, q]
  let ui_tree = leaf(1, Static::new("Hello, world"))

  let tty = NativeTty::new()
  let ui = App::new(tty, ui_tree, quit=quit_cmds)

  ui.start()
  run(() => ui.step())
  ui.stop()
}
