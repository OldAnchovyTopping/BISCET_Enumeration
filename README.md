# BISCET_Enumeration
Codes and outputs of BISCET graphs.

# biscet_enumeration.g
This file is a GAP program that can be run with the input **k** and it will produce all the BISCET graphs of typ **(k, l)** that are twin-free and where **k <= l**.

# twinfree_biscets_up_to_k_9.zip
Additionally, the zip archive stores within two files, both of which contain all the twin-free BISCET graphs for *k <= 9*, encoded in the graph6 string format. Both files contain "*" characters as a separator between different **k**.

***twinfree_biscets_up_to_k=9_fewer_lines.txt***
The file *"fewer_lines"* has only one line per generated graph (though some of the lines are huge and this may cause opening to be slow).

***twinfree_biscets_up_to_k=9_raw.txt***
Alternatively, there is the *"raw"* file too, which is essentially a copy of the terminal output; every line is short and some use the backslash character to indicate that the graph6 string is not finished yet, that the following line should also be used as a part of it.
