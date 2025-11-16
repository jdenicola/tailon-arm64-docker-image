echo "[INFO] Patching tailon"

awk '
{
    # Reemplaza "import yaml" con "from yaml import load, Loader"
    if ($0 ~ /import yaml/) {
        sub(/import yaml/, "from yaml import load, Loader")
    }
    # Reemplaza "raw_config = yaml.load(cfg)" con "raw_config = yaml.load(cfg, Loader=Loader)"
    if ($0 ~ /raw_config = yaml\.load\(cfg\)/) {
        sub(/raw_config = yaml\.load\(cfg\)/, "raw_config = load(cfg, Loader=Loader)")
    }
    print
}' /usr/local/lib/python3.9/site-packages/tailon/main.py > tmp_main.py

mv tmp_main.py /usr/local/lib/python3.9/site-packages/tailon/main.py
