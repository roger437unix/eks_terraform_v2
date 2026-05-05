resource "aws_eks_cluster" "k8s" {
  name      = var.cluster_name
  role_arn  = var.cluster_role_arn  
  version = "1.35"

  vpc_config {
    subnet_ids              = var.subnet_ids    
    endpoint_public_access  = true
    endpoint_private_access = true   
  }

  tags = {
    Environment = "lab"
    Project     = "eks"
  }
}

resource "aws_eks_node_group" "default" {
    cluster_name    = aws_eks_cluster.k8s.name
    node_group_name = "node_group_${var.cluster_name}"
    node_role_arn   = var.node_role_arn
    subnet_ids      = var.subnet_ids
    
    scaling_config {
        desired_size = var.qtde_nodes
        max_size     = 3
        min_size     = 1                
    }

    instance_types = var.instance_types
    disk_size      = 20

    update_config {
      max_unavailable = 1
    }

    tags = {
      Environment = "lab"
    }

    depends_on = [
        aws_eks_cluster.k8s
    ]
}

# role_arn = "arn:aws:iam::154460745750:role/c211679a5363312l14817217t1w154460-LabEksClusterRole-whnznS6BP4G2"

# subnet_ids = ["subnet-0c095739d856c01d7","subnet-0fcfb9cc6cc1020a0", "subnet-0ba532108b49ca776"]   

# node_role_arn = "arn:aws:iam::154460745750:role/c211679a5363312l14817217t1w154460745-LabEksNodeRole-PP4fUuQbYxon"
# subnet_ids = ["subnet-0c095739d856c01d7","subnet-0fcfb9cc6cc1020a0", "subnet-0ba532108b49ca776"]   
