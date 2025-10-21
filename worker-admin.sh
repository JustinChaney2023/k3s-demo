# install kubectl if needed
sudo snap install kubectl --classic 2>/dev/null || true

export KUBECONFIG=~/cluster-admin.kubeconfig
kubectl get nodes -o wide   # should work as cluster-admin
