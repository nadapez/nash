import click
import libtmux
from libtmux.exc import NotInsideTmux


class Nash:
    def __init__(self):
        self.window = libtmux.Window.from_env()
        self.server = self.window.server

    def pane(self, name: str):
        pane_id = self.window.show_option(f"@{name}_pane")
        assert pane_id is not None
        return libtmux.Pane.from_pane_id(pane_id=pane_id, server=self.server)

    def set_layout(self, main: str, side: str, second: str):
        current_pane = libtmux.Pane.from_env()

        if not second:
            second = "fish" if main != "fish" else "yazi"

        panes = self.window.panes
        main_pane = self.pane(main)
        second_pane = self.pane(second)
        panes.remove(main_pane)
        panes.remove(second_pane)
        third_pane = panes[0]

        second_pane.break_pane()
        third_pane.break_pane()

        second_pane.join(
            main_pane,
            vertical=side in ("top", "bottom"),
            before=side in ("bottom, right"),
        )

        third_pane.join(
            second_pane,
            vertical=side in ("left", "right"),
            before=False,
        )
        current_pane.select()


@click.command()
@click.argument("main", help="Name of the main pane")
@click.argument("side", help="Side position for the main pane ('top', 'bottom', 'left', 'right')")
@click.argument("second", default="", help="Name of the second pane, which will be at the top or left side in the secondary split (optional)")
def cli(main, side, second):
    """Set tmux pane layout."""
    nash = Nash()
    nash.set_layout(main, side, second)


if __name__ == "__main__":
    cli()
