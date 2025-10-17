In this installation guide, we use AWS EFS as the persistent storage for Jenkins because it can get mounted into multiple nodes and also if your Jenkins pod dies and gets recreated on another node, the EFS share will be able to move around to different nodes.

To make k8s be able to interface with EFS, we need to install the EFS CSI driver. 