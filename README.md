# dao_deploy

[English](#english) | [中文](#中文)

---

## 中文

### 项目简介

`dao_deploy` 是一个基于 Kubernetes 的 DAO（去中心化自治组织）部署项目，集成了 PDS（个人数据服务器）、多个区块链索引器以及 DAO 核心应用服务。项目基于 CKB (Nervos) 区块链和 AT Protocol 构建。

### 项目结构

```
dao_deploy/
├── dao/                  # DAO 核心应用服务
│   ├── admin.sql         # DAO 管理员 SQL
│   ├── cert.yaml         # TLS 证书配置
│   ├── clean.sql         # 清理 SQL
│   ├── ingress.yaml      # Ingress 配置
│   ├── sts.yaml          # Deployment 配置
│   ├── svc.yaml          # Service 配置
│   └── svc_node_port.yaml # NodePort 服务配置
│
├── pds/                  # PDS (Personal Data Server) 个人数据服务器
│   ├── account_deactivation_up.sql
│   ├── cert.yaml
│   ├── ckb.sql
│   ├── ingress.yaml
│   ├── init_up.sql
│   ├── statistics.sql
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── indexer-dao/          # DAO 索引器
│   ├── cert.yaml
│   ├── ingress.yaml
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── indexer-vote/         # 投票索引器
│   ├── cert.yaml
│   ├── ingress.yaml
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── indexer-bind/         # 地址绑定索引器
│   ├── cert.yaml
│   ├── ingress.yaml
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── apply_*.sh            # 部署脚本
├── sql_*.sh              # 数据库初始化脚本
└── env_testnet.sh        # 测试网环境变量配置
```

### 核心组件

#### 1. DAO 应用服务 (`dao/`)
- **功能**: DAO 核心应用，提供 API 接口
- **镜像**: `ghcr.io/ccf-dao1-1/app_view`
- **依赖**: PostgreSQL、PDS、CKB 节点、多个索引器
- **端口**: 32504

#### 2. PDS 个人数据服务器 (`pds/`)
- **功能**: 基于 AT Protocol (Bluesky) 的个人数据服务器
- **镜像**: `rsky`
- **存储**: 支持阿里云 OSS 作为 blob 存储
- **端口**: 32503

#### 3. 索引器服务

##### DAO 索引器 (`indexer-dao/`)
- **功能**: 索引 CKB 区块链上的 DAO 相关数据
- **镜像**: `indexer`
- **模式**: `dao`
- **端口**: 32600

##### 投票索引器 (`indexer-vote/`)
- **功能**: 索引 CKB 区块链上的投票相关数据
- **镜像**: `indexer`
- **模式**: `vote`
- **端口**: 32599

##### 地址绑定索引器 (`indexer-bind/`)
- **功能**: 索引 CKB 地址绑定关系
- **镜像**: `ghcr.io/ccf-dao1-1/address-bind-indexer`
- **端口**: 32596

### 部署要求

- **Kubernetes 集群** (1.20+)
- **kubectl** 命令行工具
- **envsubst** (gettext 包的一部分)
- **PostgreSQL** 数据库
- **cert-manager** (用于自动 TLS 证书管理)
- **Nginx Ingress Controller**

### 快速开始

#### 1. 配置环境变量

```bash
# 编辑环境变量文件
vim env_testnet.sh

# 加载环境变量
source env_testnet.sh
```

#### 2. 初始化数据库

```bash
# 初始化 PDS 数据库
./sql_pds.sh

# 初始化 DAO 数据库
./sql_dao.sh

# 初始化投票索引器数据库
./sql_vote.sh

# 初始化 DAO 索引器数据库
./sql_index_dao.sh
```

#### 3. 部署服务

```bash
# 部署 PDS
./apply_pds.sh

# 部署 DAO 应用
./apply_dao.sh

# 部署索引器（在 common namespace 中）
./apply_bind.sh
./apply_vote.sh
./apply_index_dao.sh
```

### 环境变量说明

| 变量名 | 说明 | 示例值 |
|--------|------|--------|
| `HOSTNAME` | 主域名 | `ccfdao.dev` |
| `NAMESPACE` | DAO 服务命名空间 | `dao-testnet` |
| `COMMON_NAMESPACE` | 索引器命名空间 | `common-testnet` |
| `CKB_URL` | CKB 节点 RPC 地址 | `https://testnet.ckb.dev/` |
| `DAO_VERSION` | DAO 应用版本 | `v0.3.0` |
| `PDS_VERSION` | PDS 版本 | `v0.2.9` |
| `INDEXER_BIND_VERSION` | 绑定索引器版本 | `v0.3.1` |
| `VOTE_VERSION` | 投票索引器版本 | `v0.1.17` |
| `INDEXER_DAO_VERSION` | DAO 索引器版本 | `v0.1.17` |
| `START_HEIGHT` | 索引器起始同步高度 | `20554000` |

### 技术栈

- **区块链**: CKB (Nervos)
- **协议**: AT Protocol (Bluesky)
- **容器编排**: Kubernetes
- **数据库**: PostgreSQL
- **Ingress**: Nginx + cert-manager (Let's Encrypt)
- **对象存储**: 阿里云 OSS

### 注意事项

1. **密钥安全**: `env_testnet.sh` 包含敏感信息（密码、私钥、AccessKey），请勿提交到代码仓库
2. **数据库连接**: 默认使用阿里云 RDS PostgreSQL，请根据实际情况修改连接字符串
3. **镜像仓库**: 默认使用私有镜像仓库，请确保 Kubernetes 集群有拉取权限
4. **网络配置**: 确保域名解析正确指向 Ingress 控制器

---

## English

### Overview

`dao_deploy` is a Kubernetes-based DAO (Decentralized Autonomous Organization) deployment project, integrating PDS (Personal Data Server), multiple blockchain indexers, and DAO core application services. Built on CKB (Nervos) blockchain and AT Protocol.

### Project Structure

```
dao_deploy/
├── dao/                  # DAO core application service
│   ├── admin.sql         # DAO admin SQL
│   ├── cert.yaml         # TLS certificate config
│   ├── clean.sql         # Cleanup SQL
│   ├── ingress.yaml      # Ingress configuration
│   ├── sts.yaml          # Deployment configuration
│   ├── svc.yaml          # Service configuration
│   └── svc_node_port.yaml # NodePort service config
│
├── pds/                  # PDS (Personal Data Server)
│   ├── account_deactivation_up.sql
│   ├── cert.yaml
│   ├── ckb.sql
│   ├── ingress.yaml
│   ├── init_up.sql
│   ├── statistics.sql
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── indexer-dao/          # DAO indexer
│   ├── cert.yaml
│   ├── ingress.yaml
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── indexer-vote/         # Vote indexer
│   ├── cert.yaml
│   ├── ingress.yaml
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── indexer-bind/         # Address binding indexer
│   ├── cert.yaml
│   ├── ingress.yaml
│   ├── sts.yaml
│   ├── svc.yaml
│   └── svc_node_port.yaml
│
├── apply_*.sh            # Deployment scripts
├── sql_*.sh              # Database initialization scripts
└── env_testnet.sh        # Testnet environment variables
```

### Core Components

#### 1. DAO Application Service (`dao/`)
- **Purpose**: Core DAO application providing API endpoints
- **Image**: `ghcr.io/ccf-dao1-1/app_view`
- **Dependencies**: PostgreSQL, PDS, CKB node, multiple indexers
- **Port**: 32504

#### 2. PDS Personal Data Server (`pds/`)
- **Purpose**: AT Protocol (Bluesky) based personal data server
- **Image**: `rsky`
- **Storage**: Alibaba Cloud OSS for blob storage
- **Port**: 32503

#### 3. Indexer Services

##### DAO Indexer (`indexer-dao/`)
- **Purpose**: Index DAO-related data on CKB blockchain
- **Image**: `indexer`
- **Mode**: `dao`
- **Port**: 32600

##### Vote Indexer (`indexer-vote/`)
- **Purpose**: Index voting-related data on CKB blockchain
- **Image**: `indexer`
- **Mode**: `vote`
- **Port**: 32599

##### Address Binding Indexer (`indexer-bind/`)
- **Purpose**: Index CKB address binding relationships
- **Image**: `ghcr.io/ccf-dao1-1/address-bind-indexer`
- **Port**: 32596

### Prerequisites

- **Kubernetes Cluster** (1.20+)
- **kubectl** CLI tool
- **envsubst** (part of gettext package)
- **PostgreSQL** database
- **cert-manager** (for automatic TLS certificate management)
- **Nginx Ingress Controller**

### Quick Start

#### 1. Configure Environment Variables

```bash
# Edit environment file
vim env_testnet.sh

# Load environment variables
source env_testnet.sh
```

#### 2. Initialize Databases

```bash
# Initialize PDS database
./sql_pds.sh

# Initialize DAO database
./sql_dao.sh

# Initialize vote indexer database
./sql_vote.sh

# Initialize DAO indexer database
./sql_index_dao.sh
```

#### 3. Deploy Services

```bash
# Deploy PDS
./apply_pds.sh

# Deploy DAO application
./apply_dao.sh

# Deploy indexers (in common namespace)
./apply_bind.sh
./apply_vote.sh
./apply_index_dao.sh
```

### Environment Variables

| Variable | Description | Example Value |
|----------|-------------|---------------|
| `HOSTNAME` | Primary domain | `ccfdao.dev` |
| `NAMESPACE` | DAO service namespace | `dao-testnet` |
| `COMMON_NAMESPACE` | Indexer namespace | `common-testnet` |
| `CKB_URL` | CKB node RPC URL | `https://testnet.ckb.dev/` |
| `DAO_VERSION` | DAO application version | `v0.3.0` |
| `PDS_VERSION` | PDS version | `v0.2.9` |
| `INDEXER_BIND_VERSION` | Binding indexer version | `v0.3.1` |
| `VOTE_VERSION` | Vote indexer version | `v0.1.17` |
| `INDEXER_DAO_VERSION` | DAO indexer version | `v0.1.17` |
| `START_HEIGHT` | Indexer start sync height | `20554000` |

### Tech Stack

- **Blockchain**: CKB (Nervos)
- **Protocol**: AT Protocol (Bluesky)
- **Container Orchestration**: Kubernetes
- **Database**: PostgreSQL
- **Ingress**: Nginx + cert-manager (Let's Encrypt)
- **Object Storage**: Alibaba Cloud OSS

### Notes

1. **Secret Security**: `env_testnet.sh` contains sensitive information (passwords, private keys, AccessKeys). Do NOT commit to the repository.
2. **Database Connection**: Default uses Alibaba Cloud RDS PostgreSQL. Modify connection strings according to your environment.
3. **Image Registry**: Default uses private registry. Ensure your Kubernetes cluster has pull permissions.
4. **Network Configuration**: Ensure domain DNS correctly points to the Ingress controller.
