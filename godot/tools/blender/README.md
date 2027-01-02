# Assets Blender do CapiRun

Os modelos novos (arara-juba, quati, ema, quero-quero, sucuri, pistas e decoração das fases Cerrado, Chapada Diamantina e Jalapão) são gerados em modo headless:

```bash
blender --background --python godot/tools/blender/build_assets.py
```

Os `.glb` vão para `godot/assets/`. Os arquivos-fonte `.blend` ficam em `godot/tools/blender/blend/`.
