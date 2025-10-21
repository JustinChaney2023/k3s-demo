# 0) making sure u listened
sudo tailscale up --ssh --accept-routes || true
sudo swapoff -a || true

# 1) Set values for installer script
export MASTER_TS=100.84.100.33                    # my laptop as host ip
export TS_IP=$(tailscale ip -4 | head -n1)        # this pulls ur tailscale ip automatically <3
export K3S_TOKEN='K10c5e7e05ce060aab40777a7ed4999d3b44ab918f9f64fccd33ab851ac2847a815::server:c308556d9bf85283b45c9b7441cc34b4'

# 2) Installs the agent n registers it n shit or smthing i hope
curl -sfL https://get.k3s.io | \
  K3S_URL="https://${MASTER_TS}:6443" \
  K3S_TOKEN="${K3S_TOKEN}" \
  INSTALL_K3S_EXEC="agent --node-ip ${TS_IP} --kubelet-arg=node-ip=${TS_IP}" \
  sh -
