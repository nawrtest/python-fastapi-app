import tiktoken
enc = tiktoken.get_encoding("cl100k_base")

paragraphe = "Lors de notre conversation de mardi, Karim a expliqué qu'il habite à Casablanca depuis plusieurs années et qu'il est végétarien, donc il faut éviter de lui proposer de la viande."
triplets = "(Karim, habite_à, Casablanca)\n(Karim, régime, végétarien)"

print(len(enc.encode(paragraphe)))
print(len(enc.encode(triplets)))
