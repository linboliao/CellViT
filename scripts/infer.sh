cd ../
export PYTHONPATH=.:$PYTHONPATH

python preprocessing/patch_extraction/main_extraction.py --config work/cfg/patch_extraction.yaml

model=work/ckpt/ckpt/CellViT-256-x20.pth
wsi_paths=/NAS145/liaolinbo/Data/JF-cells/slides
patch_dataset_path=/NAS145/liaolinbo/Data/JF-cells/cellvit
python cell_segmentation/inference/cell_detection.py --model $model --magnification 20 --batch_size 2 --gpu 7 --geojson process_dataset --wsi_paths $wsi_paths --patch_dataset_path $patch_dataset_path --wsi_extension svs