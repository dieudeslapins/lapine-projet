Pour pouvoir accéder à l'ensemble du contenu du ressources pack veuillez installer ces modes suivant.

	- Fabric API (pas sur) 		https://modrinth.com/mod/P7dR8mSH
	- Skyboxify			https://modrinth.com/mod/DWuwk8aA
	- EMF				https://modrinth.com/mod/4I1XuqiY
	- ETF				https://modrinth.com/mod/BVzZfTc1
	- Continuity			https://modrinth.com/mod/1IjD5062
	- Punchy! (karambit en netherite)	https://modrinth.com/mod/punchy-fpa

L'épée en netherite utilise le modèle 3D détaillé du karambit CS2 "Blue Gem" (voir CREDITS-karambit.txt).

Les armes à feu (arc = Desert Eagle, arbalète = AWP) sont des modèles 3D prévus pour le rendu
de Minecraft vanilla. Avec Punchy!, ajouter "minecraft:bow" et "minecraft:crossbow" dans
"itemBlacklist" de config/punchy/punchy_config.json (déjà fait dans l'instance 26.3) pour
qu'elles gardent leur position et leur rendu d'origine en vue première personne.

Vision nocturne (fullbright) : shader maison assets/minecraft/shaders/core/lightmap.fsh
pour la 26.3 (meme interface que le shader vanilla, lumiere blanche forcee).
Le mod Punchy remplace les shaders des packs qui contiennent des fichiers
assets/minecraft/punchy/... par ceux de vanilla, sauf si un fichier compat contient
"keepShaders": true (c'est fait dans assets/minecraft/punchy/compat/karambit.json).
Gama Vision de kotoritos (tous droits reserves) n'est plus necessaire : il fait la meme
chose en surchargeant lightmap.fsh et peut rester desactive/supprime de la liste des packs.
Aucun fichier de ce pack n'est copie.

Numero de niveau d'XP en rose : shader text.vsh (#80FF20 et #FF55FF -> #EAB5F8) et
couleur de secours dans les fichiers de langue (gui.experience.level = �d%s).

Indicateurs de croissance des cultures (ble, carottes, pommes de terre, betteraves,
cacao, nether wart, baies sucrees, fleur torche, amethyste...) : textures 16x16 importees
de HyperGrowth v1.4.0 de HyperProjects (https://modrinth.com/project/hypergrowth),
sous licence MIT (texte complet dans CREDITS-hypergrowth.txt). Cultures supplementaires
et corrections : HyperProjects ; textures de base : Baruch (Crop Growth Indicator).
