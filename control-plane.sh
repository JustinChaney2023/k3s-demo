# prerequisites
sudo tailscale up --ssh --accept-routes || true
sudo swapoff -a || true
sudo modprobe br_netfilter overlay || true
sudo tee /etc/sysctl.d/99-k8s.conf >/dev/null <<'EOF'
net.bridge.bridge-nf-call-iptables=1
net.bridge.bridge-nf-call-ip6tables=1
net.ipv4.ip_forward=1
EOF
sudo sysctl --system

# k3s config bound to your Tailscale IP + no Traefik
TS_IP=$(tailscale ip -4 | head -n1)
sudo mkdir -p /etc/rancher/k3s
sudo tee /etc/rancher/k3s/config.yaml >/dev/null <<EOF
node-ip: ${TS_IP}
advertise-address: ${TS_IP}
tls-san: [${TS_IP}]
flannel-iface: tailscale0
flannel-backend: host-gw
flannel-mtu: 1280
disable: [traefik]
EOF

# install (reads config.yaml)
curl -sfL https://get.k3s.io | sudo sh -

# kubeconfig for your user, pointed at the TS IP
mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown "$USER:$USER" ~/.kube/config
sed -i "s#server: https://.*:6443#server: https://${TS_IP}:6443#g" ~/.kube/config

# verify
kubectl get nodes -o wide
kubectl get pods -A
# get worker join token (save this)
sudo cat /var/lib/rancher/k3s/server/node-token
