function create() {
    DNS_NAME_LABEL=mycontainer-$(uuidgen)
    az container create --resource-group az-204 \
        --name mycontainer \
        --image mcr.microsoft.com/azuredocs/aci-helloworld \
        --ports 80 \
        --dns-name-label $DNS_NAME_LABEL --location EastUS \
        --os-type Linux \
        --cpu 1 \
        --memory 1.5
}

