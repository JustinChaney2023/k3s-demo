sudo tailscale up --ssh --accept-routes || true
sudo swapoff -a || true

MASTER_TS=100.84.100.33                 # <-- server’s Tailscale IP
K3S_TOKEN='K106b0daef8ec4fb17a4f01cef4923b9f5efd565d143b27a3c442ffe2530d42c821::server:084104957ab154d695b8a1d969998d5c
'
TS_IP=$(tailscale ip -4 | head -n1)

curl -sfL https://get.k3s.io | \
  K3S_URL="https://${MASTER_TS}:6443" \
  K3S_TOKEN="${K3S_TOKEN}" \
  INSTALL_K3S_EXEC="agent --node-ip ${TS_IP} --kubelet-arg=node-ip=${TS_IP}" \
  sudo sh -
