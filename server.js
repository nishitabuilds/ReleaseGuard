
const express = require("express");
const Docker = require("dockerode");

const app = express();
const docker = new Docker({
  host: "socket-proxy",
  port: 2375,
  protocol: "http"
});
const PORT = 3000;

app.get("/api/health", async (req, res) => {
  try {
    const containers = await docker.listContainers({ all: true });

    const releaseguard = containers.find((container) =>
      container.Names.some((name) => name.includes("releaseguard-app"))
    );

    if (!releaseguard) {
      return res.status(404).json({
        status: "not_found",
        message: "ReleaseGuard container not found",
      });
    }

    res.json({
      status: releaseguard.State,
      name: releaseguard.Names[0],
      image: releaseguard.Image,
      containerId: releaseguard.Id,
      health: releaseguard.Status,
    });
  } catch (error) {
    res.status(500).json({
      status: "error",
      message: "Unable to connect to Docker",
    });
  }
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`ReleaseGuard API running on port ${PORT}`);
});
