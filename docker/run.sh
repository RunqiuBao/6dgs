xhost +local:docker

docker run -it \
    --privileged \
    --env="DISPLAY=$DISPLAY" \
    --env="QT_X11_NO_MITSHM=1" \
    -v /usr/local/cuda:/usr/local/cuda:ro \
    --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
    --volume="/home/runqiu/code:/root/code:rw" \
    --volume="/home/runqiu/datasets:/root/data:rw" \
    --gpus all \
    --net=host \
    --name=env_6dgs \
    img_6dgs:latest \
    bash
echo "done"
