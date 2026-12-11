extends Node

#builtin random functions dont randomise the seed so we have to this now

func init():
    #seed(int(Files.read("res://gamedata/random.txt")));
    randomize();

func roll(min, max):
    return randi_range(min, max);