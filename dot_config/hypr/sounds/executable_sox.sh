#!/usr/bin/zsh


# sox -n output.wav synth [duration] [type] [frequency]
# high
sox -n h.wav synth 0.075 sin 880 vol 0.15 fade t 0 0.075 0.02
# low
sox -n l.wav synth 0.125 sin 330 vol 0.15 fade t 0 0.125 0.03
# gap
sox -n g.wav trim 0 0.035

sox h.wav g.wav l.wav mic-mute.wav
sox l.wav g.wav h.wav mic-unmute.wav

rm {h,l,g}.wav
