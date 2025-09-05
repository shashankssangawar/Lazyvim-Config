# Steps For Installation

1. Move all Current configs to backup

```sh
# required
mv ~/.config/nvim{,.bak}

# optional but recommended
mv ~/.local/share/nvim{,.bak}
mv ~/.local/state/nvim{,.bak}
mv ~/.cache/nvim{,.bak}
```

2. Clone the Config

```sh 
git clone https://github.com/shashankssangawar/Lazyvim-Config ~/.config/nvim
```

3. Remove the .git folder, so you can tweak your own configs

```sh 
rm -rf ~/.config/nvim/.git
```

4. Enjoy the Neovim Experience

[<img 
   src="https://raw.githubusercontent.com/shashankssangawar/shashankssangawar/master/2.gif" 
   alt="Check Other Stuff" 
   title="Enjoyed Experience? go look for more repos"/>
](https://shashank-s-sangawar-portfolio.vercel.app/)
