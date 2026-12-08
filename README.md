# ChessMania

A chess game with four ways to play, built by three people in Godot 4.4 for a game jam.

| Mode | What it is |
|---|---|
| Standard | The full rules, with castling, en passant, promotion, the fifty-move rule and threefold repetition. Against a friend or against the computer. |
| Fischer | Chess960: a random back rank with the bishops on opposite colours and the king between the rooks. |
| Tamerlane | The medieval variant on a larger board, with citadels and seven extra kinds of pieces. |
| Total War | Each side buys an army from a budget, places it, then plays. The computer opponent has three levels. |

## My part

The rules of the Standard mode, the computer opponent (minimax with alpha-beta pruning, also on its own in [ChessBot](https://github.com/zuhalsicim/ChessBot)), the generator for the Fischer start positions, and the menu.

## Run it

Open `project.godot` in Godot 4.4 and press play.

## Tests

The `.godot` import cache is not in git. Import once, or the piece images fail to preload and the scripts never start. Godot 4.4.1 is the version these commands were run with. Point `GODOT` at the console executable (`Godot_v4.4.1-stable_win64_console.exe` on Windows) so the result is printed.

```sh
godot --headless --import --path . --quit
godot --headless --path . -s res://tests/test_standard_castling.gd
godot --headless --path . -s res://tests/test_tamerlane_check.gd
```

A passing run prints `standard castling tests passed` and `tamerlane check tests passed`, then exits 0. `run-tests.ps1` and `run-tests.sh` do the same three steps when `GODOT` is set.

Import warns that `tamerlane_main.tscn` shares a UID with `standard_main.tscn`, and `texture_holder.tscn` shares one with `standard_texture_holder.tscn`. The two test scripts still pass.

## Credits

Built with Mustafa Kemal Öz and Yücel Numan Karadavut. The piece values and piece-square tables of the computer opponent come from the [Sunfish](https://github.com/thomasahle/sunfish) engine.
