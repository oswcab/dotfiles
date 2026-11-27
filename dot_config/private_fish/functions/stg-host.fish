function stg-host --wraps='export KUBECONFIG=$HOME/.kube/config-stg-host && oc project' --description 'alias stg-host=export KUBECONFIG=$HOME/.kube/config-stg-host && oc project'
  export KUBECONFIG=$HOME/.kube/config-stg-host && oc project $argv
        
end
