Le jeu met en scène deux types d’agents autonomes : les Humains et les Zombies, qui interagissent dans un environnement 3D selon des règles locales simples.
L’objectif est d’observer l’émergence de comportements collectifs à partir de ces interactions individuelles.

--------Principe du jeu---------

Au lancement du jeu, l’utilisateur peut définir :

-le nombre d’humains,

-le nombre de zombies,

puis lancer la simulation à l’aide d’un menu interactif en appuyant sur jouer.

Chaque partie dure 60 secondes, au terme desquelles un message s’affiche :

🎉 Victoire des Humains s’ils sont majoritaires,

💀 Défaite si les zombies dominent,

🤝 Égalité parfaite sinon.

Pendant la partie, un compteur en temps réel affiche le nombre d’humains et de zombies restants, ainsi que le temps restant avant la fin.

 -----------Les agents et leurs comportements----------------------

👨‍🦱Humains 

-Se déplacent librement dans la zone.

-Deviennent infectés (jaunes) s’ils entrent en contact avec un zombie. ->>> Vitesse est reduite pour l'humain infecté

-Peuvent redevenir sains (verts) s’ils touchent un humain non infecté (sauvetage).

-Se déplacent plus lentement pendant une courte période après infection.

-Si l'humain est infecté puis touché par un zombie , il meurt (supprimé)

-Lorsqu’ils sont au moins trois humains proches, ils peuvent tuer un zombie (comportement collectif).

🧟 Zombies

-Se déplacent continuellement dans la zone en direction opposée.

-Peuvent infecter les humains lors d’une collision.

-Sont éliminés s’ils sont entourés par un groupe de trois humains ou plus.

