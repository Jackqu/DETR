echo "Copy Data Start!"
mkdir /root/Desktop/data
#cp /root/cloud/cephfs-group-mthuman3d/personal/qxc/data/mmpose_top_down_data/aic.tar.gz /root/Desktop/data
cp /root/cloud/cephfs-group-EnhancingHair/qxc/projects/11/yolo_nas_pose/super-gradients-master/data/coco.tar.gz /root/Desktop/data
#cp -r /root/cloud/cephfs-group-EnhancingHair/qxc/globle_project/data/1280/  /root/Desktop/data
#cp /root/cloud/cephfs-group-EnhancingHair/qxc/data/pose/contour/contour2024/picasso.tar.gz /root/Desktop/data
#cp -r /root/cloud/cephfs-group-EnhancingHair/qxc/globle_project/data/HumanArt/ /root/Desktop/data
cd /root/Desktop/data/
#tar -xvzf aic.tar.gz
tar -xvzf coco.tar.gz
#tar -xvzf picasso.tar.gz

cd coco
cp -r  ./images/train2017 ./
cp -r  ./images/val2017 ./
