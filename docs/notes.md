# Step 1: Create a resource group
```sh
$ az group create --name az-204 --location eastus
```

## Search the resource group

```sh
$ az group show --name az-204
```

# Step 2: Create a container instance

```sh
$ DNS_NAME_LABEL=az204-container-instances-$RANDOM
$ az container create --resource-group az-204 \
--name az204-container-instances \
--image mcr.microsoft.com/azuredocs/aci-helloworld \
--ports 80 \
--dns-name-label $DNS_NAME_LABEL --location EastUS \
--location EastUS \
--os-type Linux \
--cpu 1 \
--memory 1.5
```

## Showing the container

```sh
$ az container show --resource-group az-204 \
--name az204-container-instance \
--query "{FQDN:ipAddress.fqdn,PrivisioningState:provisioningState}" \
--out table
```

# Step 3: Delete containers from resource group
```sh
$ az group delete --name az-204 --no-wait
```