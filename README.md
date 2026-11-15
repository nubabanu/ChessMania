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

## Credits

Built with Mustafa Kemal Öz and Yücel Numan Karadavut. The piece values and piece-square tables of the computer opponent come from the [Sunfish](https://github.com/thomasahle/sunfish) engine.
