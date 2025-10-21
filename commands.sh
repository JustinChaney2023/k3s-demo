# prevent auto-start on boot
    # server
sudo systemctl disable k3s
    # worker
sudo systemctl disable k3s-agent

# stop service
    # worker
sudo systemctl stop k3s-agent
    # server
sudo systemctl stop k3s

# Verify from the server
kubectl get nodes -o wide
kubectl get pods -o wide

# full uninstall
sudo /usr/local/bin/k3s-uninstall.sh
sudo /usr/local/bin/k3s-agent-uninstall.sh
