function stg-rh01 --wraps='export KUBECONFIG=$HOME/.kube/config-stg-rh01 && oc project' --description 'alias stg-rh01 export KUBECONFIG=$HOME/.kube/config-stg-rh01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-stg-rh01 && oc project $argv
end
