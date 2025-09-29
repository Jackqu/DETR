import os
from subprocess import call

os.environ["CUDA_VISIBLE_DEVICES"] = "2,3"
#root_dir = '/root/cloud/cephfs-group-EnhancingHair/qxc/projects/2024/08/mmpose_mt/mmpose-main/demo/train_demo'
#os.chdir(root_dir)

os.chdir(os.path.dirname(os.path.abspath(__file__)))



def train_paralle():
    cmd = []
    cmd.append('python')
    cmd.append('-m')
    cmd.append('torch.distributed.launch')
    cmd.append('--nproc_per_node')
    cmd.append('2')
    cmd.append('--use_env')
    cmd.append('../main.py')
    cmd.append('--coco_path')
    cmd.append('/root/Desktop/data/coco')
    cmd.append('--output_dir')
    cmd.append('/root/cloud/cephfs-group-EnhancingHair/qxc/projects/2025/09/DETR_exp')
    cmd.append('--batch_size')
    cmd.append('16')
    call(cmd)

if __name__ == '__main__':
    train_paralle()