function stg-es01 --wraps='export KUBECONFIG=$HOME/.kube/config-stg-es01 && oc project' --description 'alias stg-es01 export KUBECONFIG=$HOME/.kube/config-stg-es01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-stg-es01 && oc project $argv
end
