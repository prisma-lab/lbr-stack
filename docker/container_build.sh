# dont forget to chmod +x container_build.sh 
xhost + 

docker stop lbr_stack_container
docker rm lbr_stack_container

docker build -t lbr_stack_container --build-arg USER_ID=$(id -u) --build-arg GROUP_ID=$(id -g) -f docker/Dockerfile .

docker run -it \
	--network host \
	--ipc host \
	--volume ./src:/home/user/ros2_ws/src \
	--volume /tmp/.X11-unix:/tmp/.X11-unix \
	--volume /dev/shm:/dev/shm \
	--volume /dev:/dev --privileged \
	--env DISPLAY \
	--env QT_X11_NO_MITSHM=1 \
	--name lbr_stack_container \
	lbr_stack_container
