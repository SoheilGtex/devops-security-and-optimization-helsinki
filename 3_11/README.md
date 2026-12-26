# Exercise 3.11 — Kubernetes

A Kubernetes cluster running two applications: a blog and a game server.

## Architecture

```mermaid
flowchart TD
    PC["My Computer — kubectl"]
    Internet["Internet — HTTP Client"]

    subgraph Cluster["Kubernetes Cluster"]
        subgraph CP["Host 1 — Control Plane"]
            API["API Server"]
            Scheduler["Scheduler"]
            CM["Controller Manager"]
            ETCD[("etcd")]
            API <--> ETCD
            Scheduler <--> API
            CM <--> API
        end

        BS["Blog Service — NodePort"]
        GS["Game Service — ClusterIP"]

        subgraph W1["Host 2 — Worker Node"]
            K1["Kubelet"]
            subgraph P1["Blog Pod"]
                C1["Blog Container"]
                V1[("Volume")]
                C1 --- V1
            end
        end

        subgraph W2["Host 3 — Worker Node"]
            K2["Kubelet"]
            subgraph P2["Game Server Pod"]
                C2["Game Server Container"]
                V2[("Volume")]
                C2 --- V2
            end
        end

        API <--> K1
        API <--> K2
        K1 -. Manages .-> P1
        K2 -. Manages .-> P2
        BS --> P1
        GS --> P2
    end

    PC -->|kubectl apply| API
    Internet -->|HTTP via Worker Node IP and NodePort| BS
```

## Description

The control plane manages the cluster and schedules Pods
on the worker nodes.

The blog is accessible externally through a NodePort Service,
while the game server uses an internal ClusterIP Service.

Each Pod contains a container and a mounted volume.

This is a conceptual Kubernetes architecture.

AI assistance was used to prepare the diagram.
