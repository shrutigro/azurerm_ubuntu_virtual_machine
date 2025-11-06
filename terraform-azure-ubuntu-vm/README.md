# Terraform Azure Ubuntu VM Deployment

This project provides a modular Terraform configuration to deploy an Azure Ubuntu Virtual Machine (VM) along with all necessary resources, including a resource group, virtual network (VNet), subnet, public IP, network interface card (NIC), and OS disk. The structure supports multiple environments such as development (dev), user acceptance testing (UAT), and production (prod).

## Project Structure

The project is organized into the following directories:

```
terraform-azure-ubuntu-vm
├── dev
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── modules
│       ├── resource_group
│       ├── vnet
│       ├── subnet
│       ├── public_ip
│       ├── nic
│       ├── os_disk
│       └── ubuntu_vm
├── uat
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── modules
│       ├── resource_group
│       ├── vnet
│       ├── subnet
│       ├── public_ip
│       ├── nic
│       ├── os_disk
│       └── ubuntu_vm
├── prod
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── modules
│       ├── resource_group
│       ├── vnet
│       ├── subnet
│       ├── public_ip
│       ├── nic
│       ├── os_disk
│       └── ubuntu_vm
└── global
    ├── provider.tf
    ├── variables.tf
    ├── outputs.tf
    └── terraform.tfvars
```

## Environment Configuration

Each environment (dev, uat, prod) has its own set of configuration files:

- **main.tf**: The main entry point that orchestrates resource creation by calling the various modules.
- **variables.tf**: Defines input variables specific to the environment, such as VM size, region, and image version.
- **outputs.tf**: Specifies the outputs for the environment, including the public IP and VM ID.
- **terraform.tfvars**: Contains the values for the variables defined in `variables.tf`, tailored for the specific environment.

## Modules

The modules are reusable components that encapsulate the logic for creating specific resources:

- **resource_group**: Creates an Azure Resource Group.
- **vnet**: Creates a Virtual Network (VNet).
- **subnet**: Creates a subnet within the VNet.
- **public_ip**: Provisions a public IP address for the VM.
- **nic**: Creates a Network Interface Card (NIC) for the VM.
- **os_disk**: Provisions the OS disk for the VM.
- **ubuntu_vm**: Creates the Ubuntu VM using the previously defined resources.

Each module has its own `variables.tf` file to manage inputs, ensuring reusability across environments.

## Global Configuration

The `global` directory contains configuration files that define provider settings and global variables:

- **provider.tf**: Defines the provider configuration for Azure.
- **variables.tf**: Defines global input variables that can be reused across all environments.
- **outputs.tf**: Specifies global outputs that can be referenced in all environments.
- **terraform.tfvars**: Contains the values for the global variables defined in `variables.tf`.

## Usage

To deploy the infrastructure, navigate to the desired environment directory (e.g., `dev`, `uat`, or `prod`) and run the following commands:

1. Initialize Terraform:
   ```
   terraform init
   ```

2. Plan the deployment:
   ```
   terraform plan
   ```

3. Apply the configuration:
   ```
   terraform apply
   ```

Make sure to customize the `terraform.tfvars` file in each environment to suit your needs.

## Conclusion

This modular Terraform configuration provides a flexible and reusable way to deploy Azure Ubuntu VMs across multiple environments. Adjust the variables and configurations as needed to fit your specific requirements.