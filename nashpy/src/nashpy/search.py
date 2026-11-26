import curses


class TextInput:
    def __init__(self, stdscr, on_change=None, initial=""):
        self.stdscr = stdscr
        self.on_change = on_change or (lambda text: None)

        self.text = initial
        self.cursor = len(initial)

    def draw(self):
        """Clear screen and render text input with cursor."""
        self.stdscr.clear()

        height, width = self.stdscr.getmaxyx()

        # Display text
        visible = self.text[-(width - 1) :]

        self.stdscr.addstr(0, 0, visible)

        # Position cursor
        cursor_x = min(self.cursor, width - 1)
        self.stdscr.move(0, cursor_x)

        self.stdscr.refresh()

    def changed(self):
        self.on_change(self.text)

    def run(self):
        curses.curs_set(1)

        while True:
            self.draw()

            key = self.stdscr.getch()

            # Enter: submit
            if key in (10, 13, curses.KEY_ENTER):
                return self.text

            # Escape: cancel
            elif key == 27:
                return None

            # Left arrow
            elif key == curses.KEY_LEFT:
                self.cursor = max(0, self.cursor - 1)

            # Right arrow
            elif key == curses.KEY_RIGHT:
                self.cursor = min(len(self.text), self.cursor + 1)

            # Home
            elif key == curses.KEY_HOME:
                self.cursor = 0

            # End
            elif key == curses.KEY_END:
                self.cursor = len(self.text)

            # Backspace
            elif key in (curses.KEY_BACKSPACE, 127, 8):
                if self.cursor > 0:
                    self.text = self.text[: self.cursor - 1] + self.text[self.cursor :]
                    self.cursor -= 1
                    self.changed()

            # Delete
            elif key == curses.KEY_DC:
                if self.cursor < len(self.text):
                    self.text = self.text[: self.cursor] + self.text[self.cursor + 1 :]
                    self.changed()

            # Printable characters
            elif 32 <= key <= 126:
                char = chr(key)

                self.text = self.text[: self.cursor] + char + self.text[self.cursor :]

                self.cursor += 1
                self.changed()


def on_text_change(text):
    print(f"Changed: {text}")


def main(stdscr):
    curses.echo(False)

    editor = TextInput(stdscr, on_change=on_text_change, initial="Hello")

    result = editor.run()

    return result


if __name__ == "__main__":
    result = curses.wrapper(main)
    print("Final:", result)
